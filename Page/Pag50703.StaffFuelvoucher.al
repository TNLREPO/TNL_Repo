namespace Toyota.Toyota;

page 50703 "Staff_Fuel voucher"
{
    ApplicationArea = All;
    Caption = 'Staff Fuel vouchers';
    PageType = Card;
    SourceTable = "Fuel Vouchers.";
    SourceTableView = WHERE(Staff = Filter(true),
                            Issue = CONST(false));


    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = EditGeneral;

                field("Voucher No."; Rec."Voucher No.")
                {
                    ToolTip = 'Specifies the value of the Voucher No. field.', Comment = '%';
                }
                field("Transaction Date"; Rec."Transaction Date")
                {
                    ToolTip = 'Specifies the value of the Transaction Date field.', Comment = '%';
                    Editable = false;
                }
                field(Staff; Rec.Staff)
                {
                    ToolTip = 'Specifies the value of the Staff field.', Comment = '%';
                }
                field("Asset Code"; Rec."Asset Code")
                {
                    //DataClassification = ToBeClassified;
                    ToolTip = 'Specifies the value of the Asset Code field.', Comment = '%';
                }
                field("Responsible Employee No."; Rec."Responsible Employee No.")
                {
                    ToolTip = 'Specifies the value of the Responsible Employee No. field.', Comment = '%';
                }
                field("Responsible Employee Name"; Rec."Responsible Employee Name")
                {
                    ToolTip = 'Specifies the value of the Responsible Employee Name field.', Comment = '%';
                }
                field("Registration No."; Rec."Registration No.")
                {
                    ToolTip = 'Specifies the value of the Registration No. field.', Comment = '%';
                    Editable = false;
                }
                field("Allocated Qty"; Rec."Allocated Qty")
                {
                    ToolTip = 'Specifies the value of the Allocated Qty field.', Comment = '%';
                    Editable = false;
                }
                field("Total issued"; Rec."Qty Issued")
                {
                    ToolTip = 'Specifies the value of the Total issued field.', Comment = '%';
                    Editable = false;
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    ToolTip = 'Specifies the value of the Shortcut Dimension 1 Code field.', Comment = '%';
                    Editable = false;
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    ToolTip = 'Specifies the value of the Shortcut Dimension 2 Code field.', Comment = '%';
                    Editable = false;
                }

                field("Qty Requested"; Rec."Qty Requested")
                {
                    ToolTip = 'Specifies the value of the Qty Requested field.', Comment = '%';
                }

                //field("Fuel Type"; Rec."Fuel Type")
                //{
                //    ToolTip = 'Specifies the value of the Fuel Type field.', Comment = '%';
                //}
                //field("Fuel Code"; Rec."fuel code")
                //{
                //    ToolTip = 'Specifies the value of the Fuel Code field.', Comment = '%';
                //}
                field("Item No."; Rec."Item No.")
                {
                    caption = 'Fuel Type';
                    ToolTip = 'Specifies the value of the Item No. field.', Comment = '%';
                }

                field(Location; Rec.Location)
                {
                    ToolTip = 'Specifies the value of the Location field.', Comment = '%';
                }
                field("Work Description"; Rec."Work Description")
                {
                    ToolTip = 'Specifies the value of the Work Description field.', Comment = '%';
                }

            }
            group("Send To")
            {
                Caption = 'Send To';
                editable = editSendTo;

                field(Send; Rec.Send)
                {
                    ToolTip = 'Specifies the value of the Send field.', Comment = '%';
                }
                field("Send By UserID"; Rec."Send By UserID")
                {
                    ToolTip = 'Specifies the value of the Send By UserID field.', Comment = '%';
                }
                field("Sent By"; Rec."Sent By")
                {
                    ToolTip = 'Specifies the value of the Sent By field.', Comment = '%';
                }
                field("Send DateTime"; Rec."Send DateTime")
                {

                }
            }
            group(Admin)
            {
                Caption = 'Admin';
                editable = EditAdmin;
                visible = visibleAdmin;

                field("Approve (Admin)"; Rec."Approve (Admin)")
                {
                    ToolTip = 'Specifies the value of the Approve (Admin) field.', Comment = '%';
                }
                field("Aproved By UserID (Admin)"; Rec."Aproved By UserID (Admin)")
                {
                    ToolTip = 'Specifies the value of the Aproved By UserID (Admin) field.', Comment = '%';
                }
                field("Approved By (Admin)"; Rec."Approved By (Admin)")
                {
                    ToolTip = 'Specifies the value of the Approved By (Admin) field.', Comment = '%';
                }
                field("Approve (Admin) DateTime"; Rec."Approve (Admin) DateTime")
                {

                }

            }
            group(FuelDispensing)
            {
                Caption = 'Fuel Dispensing';
                editable = editFuelDispensing;
                visible = visiFuelDispensing;


                field("Qty Dispensed"; Rec."Qty Issued")
                {
                    ToolTip = 'Specifies the value of the Qty Issued field.', Comment = '%';
                }
                field(Dispensed; Rec.Issue)
                {
                    ToolTip = 'Specifies the value of the Issue field.', Comment = '%';
                }
                field("Dispensed By"; Rec."Issued By")
                {
                    ToolTip = 'Sp ecifies the value of the Issued By field.', Comment = '%';
                }
                field("Issued DateTime"; Rec."Issued DateTime")
                {

                }
            }
        }
    }
    var

        visibleHOD: Boolean;
        visibleAdmin: Boolean;
        EditHOD: Boolean;
        EditAdmin: Boolean;
        EditGeneral: Boolean;
        editSendTo: Boolean;
        editFuelDispensing: Boolean;
        visiFuelDispensing: Boolean;

    trigger OnOpenPage()
    begin
        if rec.Send = false then begin
            EditGeneral := true;
            editSendTo := true;
        end;
        if rec.Send = true then begin
            editGeneral := false;
            editSendTo := false;
            visibleAdmin := true;
            editAdmin := true;
        end;
        if rec."Approve (Admin)" = true then begin
            EditAdmin := false;
            editFuelDispensing := true;
            visiFuelDispensing := true;
        end
        else begin
            editFuelDispensing := false;
            visiFuelDispensing := false;
        end;
    end;


}
