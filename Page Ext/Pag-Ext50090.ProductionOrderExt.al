namespace TNL_Repo.TNL_Repo;

using Microsoft.Manufacturing.Document;
using System.Email;
using System.Security.User;

pageextension 50090 "Production Order Ext" extends "Released Production Order"
{
    layout
    {
        addafter(Blocked)
        {
            field("Workflow Stage"; Rec."Workflow Stage")
            {
                ApplicationArea = All;
                Caption = 'Workflow Stage';
                editable = true;
                trigger OnValidate()
                begin
                    UpdateCommentVisibility();

                    CurrPage.Update(false);
                end;

            }


            group("Comments")
            {
                field("Marketing Comment"; Rec."Marketing Comment")
                {
                    ApplicationArea = All;

                    MultiLine = true;
                    Visible = ShowMarketingComment;

                }
                field("Logistics Comment"; Rec."Logistics Comment")
                {
                    ApplicationArea = All;
                    Caption = 'Logistics Comment';
                    MultiLine = true;
                    Visible = ShowLogisticsComment;
                }
                field("FAD Comment"; Rec."FAD Comment")
                {
                    ApplicationArea = All;
                    Caption = 'FAD Comment';
                    MultiLine = true;
                    Visible = ShowFADComment;
                }
                field("Warehouse Comment"; Rec."Warehouse Comment")
                {
                    ApplicationArea = All;
                    Caption = 'Warehouse Comment';
                    MultiLine = true;
                    Visible = ShowWarehouseComment;
                }
                field("Service VRI Comment"; Rec."Service Comment")
                {
                    ApplicationArea = All;
                    Caption = 'Service VRI Comment';
                    MultiLine = true;
                    Visible = ShowServiceVRIComment;
                }
                field("Parts Comment"; Rec."Parts Comment")
                {
                    ApplicationArea = All;
                    Caption = 'Parts Comment';
                    MultiLine = true;
                    Visible = ShowPartsComment;
                }
                field("Service SA Comment"; Rec."Service SA Comment")
                {
                    ApplicationArea = All;
                    Caption = 'Service SA Comment';
                    MultiLine = true;
                    Visible = ShowServiceSAComment;
                }
            }
            /* field("Total Cost Amount"; Rec."Total Cost Amount")
            {
                ApplicationArea = All;
                Caption = 'Total Cost Amount';
                Visible = ShowmarketingComment;
            }
            field("Calculated Unit Cost"; Rec."Calculated Unit Cost")
            {
                ApplicationArea = All;
                Caption = 'Unit Cost';
                Visible = ShowmarketingComment;
            } */

        }
        /* modify("Quantity to Assemble")
        {
            Visible = ShowServiceSAComment;
        }
        modify("Remaining Quantity")
        {
            Visible = ShowServiceSAComment;
        }
        modify("Starting Date")
        {
            Visible = ShowServiceSAComment;
        }
        modify("Ending Date")
        {
            Visible = ShowServiceSAComment;
        } */
        modify("Due Date")
        {
            Visible = ShowMarketingComment;
        }
        /* modify("assembled Quantity")
        {
            Visible = ShowServiceSAComment;
        }
        modify("assemble to order")
        {
            Visible = false;
        } */
        modify("location code")
        {
            Visible = ShowlogisticsComment;
        }
        /* modify("Unit Cost")
        {
            Visible = ShowFADComment;
        }
        modify("cost amount")
        {
            Visible = ShowFADComment;
        } */


    }

    actions
    {
        addlast("F&unctions")
        {
            action("Next Stage")
            {
                ApplicationArea = All;
                Caption = 'Next Stage';
                Image = NextRecord;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    AdvanceWorkflowStage();
                end;
            }

            /* action(Refresh)
            {
                ApplicationArea = All;
                Caption = 'Refresh';
                Image = Refresh;
                Promoted = true;

                trigger OnAction()
                var
                    Assemblyline: Record "Assembly Line";
                begin

                    Assemblyline.SetRange("Document No.", Rec."No.");
                    if Assemblyline.FindSet() then
                        repeat
                            if AssemblyLine.GetUnitPrice() <> 0 then begin
                                Assemblyline.Validate("Unit Price", Assemblyline.GetUnitPrice());
                                Assemblyline.Modify();
                            end;
                        until Assemblyline.Next() = 0;
                    UpdateCalculatedUnitPrice();
                    UpdateCalculatedUnitCost();
                    UpdateNetUnitCost()

                    //Rec.Modify(true);
                end;
            } */
        }

    }

    trigger OnAfterGetRecord()
    begin
        UpdateCommentVisibility();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        UpdateCommentVisibility();
    end;



    trigger OnOpenPage()
    begin
        //UpdateCalculatedUnitCost();
        UpdateCommentVisibility();
        //UpdateCalculatedUnitPrice();
        //UpdateNetUnitCost()
    end;

    var
        DocumentLink: text;
        RecordUrl: text;

        ToAddresses: Text;
        CcAddresses: Text;
        BccAddresses: Text;
        Subject: Text;
        SenderEmail: Text[50];
        ToName: Text[80];
        CCName: Text[80];
        Body: Text[500];
        attachement: Text[260];
        Opendialog: Boolean;
        Bcc: Text[80];
        CRLF: Text;
        SendersName: Text;
        Addressee: Text;
        UserSetup2: Record "User Setup";
        UserSetup: Record "User Setup";
        UserSetup3: Record "User Setup";
        BodyTxt: Text;
        BodyStream: OutStream;
        SenderInitial: Text;
        TempEmailItem: Record "Email Item";
        EmailBody: Text[1024];
        Salutation: Label 'Dear team,';
        Text005: Label 'Assembly Order %1 with Description %2 has been moved to the next stage %3.';
        Text008: Label 'Description %1';
        Text009: Label 'Workflow Stage %1';
        Text007: Label 'Assembly Order %1 has been moved to the next stage. Please take the necessary action.';
        Qty: Decimal;
        Description: Text[100];
        ItemNo: Code[20];
        CommentWhse: Text[100];
        commentLogistics: Text[100];
        commentMarketing: Text[100];
        commentFAD: Text[100];
        commentServiceVRI: Text[100];
        commentServiceSA: Text[100];
        commentParts: Text[100];
        commentserviceSAReturn: Text[100];
        commentMarketingReturn: Text[100];
        commentLogisticsReturn: Text[100];
        commentWarehouseReturn: Text[100];
        commentServiceVRIReturn: Text[100];

        Text014: Label 'Description: ';
        text015: Label 'Quantity: ';
        text300: Label 'The Vehicle have been completed and ready for system movement to sellable location. Please take the necessary action.';
        text301: Label 'Kindly provide the VIN and Location for the vehicles in the document. Please take the necessary action.';
        text302: Label 'Kindly identify the vehicle and handover to Service VRI.';
        text303: Label 'Kindly come to receive the listed vehicles.';
        text304: Label 'Kindly place order for the parts to carryout the installation.';
        text305: Label 'Kindly confirm the parts have been issued to Workshop Teachnician for the installation.';
        Comments: Text[100];

        ShowMarketingComment: Boolean;
        ShowLogisticsComment: Boolean;
        ShowFADComment: Boolean;
        ShowWarehouseComment: Boolean;
        ShowServiceVRIComment: Boolean;
        ShowPartsComment: Boolean;
        ShowServiceSAComment: Boolean;

    local procedure CreateEmailBody(DocNo: Code[20]; BodyMsg: Text; Description: Text);

    begin

        UserSetup.Get(UserId);

        EmailBody := Salutation;
        EmailBody += '<br><br>';
        EmailBody += Text014 + FORMAT(Description);
        EmailBody += '<br><br>';
        //EmailBody += STRSUBSTNO(BodyMsg, DocNo);
        //EmailBody += '<br><br>';
        EmailBody :=
                                        '<p>Dear ' + Rec.Initials + ',' + '</p>' + '<p>An Assembly Order requires your attention.</p>' + Rec."Stage Description" + '<p>Click here to open Assembly Order ' +
                                        Rec."No." + '<p>' + STRSUBSTNO(BodyMsg, DocNo) + RecordUrl + '<p>' + '<p>';


        EmailBody += '<br>';
        EmailBody += Text015 + FORMAT(Qty);
        EmailBody += '<br>';
        EmailBody += 'Regards,';
        EmailBody += '<br>';
        emailBody += SenderInitial;


    end;

    local procedure SendEmail(ReceiverEmail: Text; Subject: Text; Body: Text; CCRecipients: Text; BCCRecipients: Text)
    var
        Email: Codeunit Email;
        EmailMessage: Codeunit "Email Message";

    begin

        EmailMessage.Create(ReceiverEmail, Subject, EmailBody, true);
        EmailMessage.AddRecipient(enum::"Email Recipient Type"::Cc, CCRecipients);
        EmailMessage.AddRecipient(Enum::"Email Recipient Type"::Bcc, BCCRecipients);
        Email.OpenInEditorModally(EmailMessage, Enum::"Email Scenario"::Default)

    end;

    /* local procedure UpdateCalculatedUnitCost()
    begin
        if Rec.Quantity <> 0 then
            Rec."Calculated Unit Cost" := Rec."Total Cost Amount" / Rec.Quantity
        else
            rec."Calculated Unit Cost" := 0;
    end; */

    /*  local procedure UpdateCalculatedUnitPrice()
     begin
         if Rec.Quantity <> 0 then
             Rec."Unit Price" := Rec."Total Sales Amount" / Rec.Quantity
         else
             rec."Unit Price" := 0;
     end; */

    /* local procedure UpdateNetUnitCost()
    begin
        if Rec.Quantity <> 0 then
            Rec."Net Unit Cost" := Rec."Total Net Cost Amount" / Rec.Quantity
        else
            rec."Net Unit Cost" := 0;
    end; */

    local procedure AdvanceWorkflowStage()
    var
        NextStage: Enum "Your Workflow Stage Enum";
    begin
        case Rec."Workflow Stage" of

            Rec."Workflow Stage"::Marketing:
                NextStage := NextStage::Logistics;

            Rec."Workflow Stage"::Logistics:
                NextStage := NextStage::Warehouse;

            Rec."Workflow Stage"::Warehouse:
                NextStage := NextStage::"Service VRI";

            Rec."Workflow Stage"::"Service VRI":
                NextStage := NextStage::"Service SA";

            Rec."Workflow Stage"::"Service SA":
                NextStage := NextStage::Parts;

            Rec."Workflow Stage"::Parts:
                NextStage := NextStage::"Service SA Return";

            Rec."Workflow Stage"::"Service SA Return":
                NextStage := NextStage::"Service VRI Return";
            rec."Workflow Stage"::"Service VRI Return":
                NextStage := NextStage::"Warehouse return";

            Rec."Workflow Stage"::"Warehouse Return":
                NextStage := NextStage::"Logistics Return";

            Rec."Workflow Stage"::"logistics return":
                NextStage := NextStage::finance;

            Rec."Workflow Stage"::finance:
                NextStage := NextStage::"marketing return";


            Rec."Workflow Stage"::"marketing return":
                Error('This Assembly Order has completed the workflow.');

            else
                Error('Invalid workflow stage.');
        end;

        if not Confirm(
            'Move Assembly Order %1 to the next stage?',
            false,
            Rec."No.")
        then
            exit;

        Rec.Validate("Workflow Stage", NextStage);
        Rec.Modify(true);

        UpdateCommentVisibility();


        SendWorkflowStageEmail();

        CurrPage.Update(false);

        Message(
            'Assembly Order %1 has moved to %2.',
            Rec."No.",
            Format(Rec."Workflow Stage"));
    end;

    local procedure SendWorkflowStageEmail()
    begin
        Qty := Rec.Quantity;
        Description := Rec.Description;
        ItemNo := Rec."Source No.";
        Comments := Rec."Stage Description";

        RecordUrl :=
            GetUrl(
                ClientType::Web,
                CompanyName,
                ObjectType::Page,
                Page::"Released Production Order",
                Rec);

        UserSetup.Get(UserId);
        SenderEmail := UserSetup."E-Mail";
        SenderInitial := UserSetup.Initials;

        Subject :=
            StrSubstNo(
                Text005,
                Rec."No.",
                Rec.Description,
                Format(Rec."Workflow Stage"),
                Rec."Stage Description", rec.Initials);

        case Rec."Workflow Stage" of

            Rec."Workflow Stage"::Marketing:
                begin
                    ToAddresses := 'akinmutimi@toyotanigeria.com';
                    CcAddresses := 'kelue@toyotanigeria.com';
                    CreateEmailBody(Rec."No.", RecordUrl, comments);
                end;

            Rec."Workflow Stage"::Logistics:
                begin
                    ToAddresses := 'gbenga@toyotanigeria.com';
                    CcAddresses := 'smo@toyotanigeria.com';
                    CreateEmailBody(Rec."No.", RecordUrl, text301);
                end;

            Rec."Workflow Stage"::Warehouse:
                begin
                    ToAddresses := 'komolafe@toyotanigeria.com';
                    CcAddresses := 'pascal@toyotanigeria.com';
                    CreateEmailBody(Rec."No.", RecordUrl, text302);
                end;

            Rec."Workflow Stage"::"Service VRI":
                begin
                    ToAddresses := 'alamu@toyotanigeria.com';
                    CcAddresses := 'eot@toyotanigeria.com';
                    CreateEmailBody(Rec."No.", RecordUrl, text302);
                end;

            Rec."Workflow Stage"::Parts:
                begin
                    ToAddresses := 'Akeem@toyotanigeria.com';
                    CcAddresses := 'John@toyotanigeria.com';
                    CreateEmailBody(Rec."No.", RecordUrl, text305);
                end;

            Rec."Workflow Stage"::Finance:
                begin
                    ToAddresses := 'onimisi@toyotanigeria.com';
                    CcAddresses := 'amaka@toyotanigeria.com';
                    CreateEmailBody(Rec."No.", RecordUrl, Description);
                end;

            Rec."Workflow Stage"::"Service SA":
                begin
                    ToAddresses := 'orobosa@toyotanigeria.com';
                    CcAddresses := 'Awwal@toyotanigeria.com';
                    CreateEmailBody(Rec."No.", RecordUrl, text304);
                end;

            Rec."Workflow Stage"::"Service SA Return":
                begin
                    ToAddresses := 'orobosa@toyotanigeria.com';
                    CcAddresses := 'Awwal@toyotanigeria.com';
                    CreateEmailBody(Rec."No.", RecordUrl, text300);
                end;

            Rec."Workflow Stage"::Completed:
                begin
                    ToAddresses := 'onimisi@toyotanigeria.com';
                    CcAddresses := 'amaka@toyotanigeria.com';
                    CreateEmailBody(Rec."No.", RecordUrl, text300);
                end;

            Rec."Workflow Stage"::"Marketing Return":
                begin
                    ToAddresses := 'akinmutimi@toyotanigeria.com';
                    CcAddresses := 'kelue@toyotanigeria.com';
                    CreateEmailBody(Rec."No.", RecordUrl, Description);
                end;

            Rec."Workflow Stage"::"Logistics Return":
                begin
                    ToAddresses := 'gbenga@toyotanigeria.com';
                    CcAddresses := 'smo@toyotanigeria.com';
                    CreateEmailBody(Rec."No.", RecordUrl, Description);
                end;

            Rec."Workflow Stage"::"Warehouse Return":
                begin
                    ToAddresses := 'komolafe@toyotanigeria.com';
                    CcAddresses := 'pascal@toyotanigeria.com';
                    CreateEmailBody(Rec."No.", RecordUrl, Description);
                end;

            Rec."Workflow Stage"::"Service VRI Return":
                begin
                    ToAddresses := 'alamu@toyotanigeria.com';
                    CcAddresses := 'eot@toyotanigeria.com';
                    CreateEmailBody(Rec."No.", RecordUrl, text303);
                end;
        end;

        BccAddresses := '';

        SendEmail(
            ToAddresses,
            Subject,
            EmailBody,
            CcAddresses,
            SenderEmail);
    end;

    local procedure UpdateCommentVisibility()
    begin
        ShowMarketingComment :=
            (Rec."Workflow Stage" = Rec."Workflow Stage"::Marketing) or (Rec."Workflow Stage" = Rec."Workflow Stage"::Logistics);

        ShowLogisticsComment :=
            (Rec."Workflow Stage" = Rec."Workflow Stage"::Logistics) or (Rec."Workflow Stage" = Rec."Workflow Stage"::Warehouse);


        ShowWarehouseComment :=
            (Rec."Workflow Stage" = Rec."Workflow Stage"::Warehouse) or (Rec."Workflow Stage" = Rec."Workflow Stage"::"Service VRI");

        ShowServiceVRIComment :=
            (Rec."Workflow Stage" = Rec."Workflow Stage"::"Service VRI") or (Rec."Workflow Stage" = Rec."Workflow Stage"::Parts);

        ShowPartsComment :=
            (Rec."Workflow Stage" = Rec."Workflow Stage"::Parts) or (Rec."Workflow Stage" = Rec."Workflow Stage"::"Service SA Return");

        ShowServiceSAComment :=
            (Rec."Workflow Stage" = Rec."Workflow Stage"::"Service SA return");
    end;

}
