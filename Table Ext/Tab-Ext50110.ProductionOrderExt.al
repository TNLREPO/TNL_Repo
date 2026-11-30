namespace TNL_Repo.TNL_Repo;

using Microsoft.Manufacturing.Document;
using System.Security.User;

tableextension 50110 "Production Order Ext" extends "Production Order"
{
    fields
    {
        field(50000; "Workflow Stage"; Enum "Your Workflow Stage Enum")
        {
            Caption = 'Workflow Stage';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                UpdateStageDescription();
                UpdateStageInitials();
            end;
        }
        field(50103; "Marketing Comment"; Text[250])
        {
        }

        field(50104; "Logistics Comment"; Text[250])
        {
        }

        field(50105; "Service Comment"; Text[250])
        {
        }
        field(50128; "Service SA Comment"; Text[250])
        {
        }

        field(50106; "Parts Comment"; Text[250])
        {
        }
        field(50126; "FAD Comment"; Text[250])
        {
        }

        field(50127; "Warehouse Comment"; Text[250])
        {
        }
        /* field(50107; "Total Cost Amount"; Decimal)
        {
            CalcFormula = sum("Assembly Line"."Cost Amount" where("Document No." = field("No.")));
            FieldClass = FlowField;
            Editable = false;

        } */
        field(50108; "Calculated Unit Cost"; Decimal)
        {
            caption = 'Calculated Unit Cost';
            DecimalPlaces = 0 : 5;
            Editable = false;

        }
        /* field(50122; "Total Net Cost Amount"; Decimal)
        {
            caption = 'Total Net Cost Amount';
            CalcFormula = sum("Assembly Line"."Net Cost Amount" where("Document No." = field("No.")));
            FieldClass = FlowField;
            Editable = false;

        } */
        field(50123; "Net Unit Cost"; Decimal)
        {
            caption = 'Net Unit Cost';
            DecimalPlaces = 0 : 5;
            Editable = false;

        }
        field(50110; "Marketing Ass. Orders"; integer)
        {

            CalcFormula = Count("Production Order" WHERE(status = filter(released), "Workflow Stage" = filter(marketing
            | '')));
            FieldClass = FlowField;
        }
        field(50130; "MKT Return Ass. Orders"; integer)
        {

            CalcFormula = Count("Production Order" WHERE(status = filter(released), "Workflow Stage" = filter("marketing return" | '')));
            FieldClass = FlowField;
        }
        field(50124; "Finance Ass. Orders"; integer)
        {

            CalcFormula = Count("Production Order" WHERE(status = filter(released), "Workflow Stage" = const(finance)));
            FieldClass = FlowField;
        }
        field(50111; "OLD Ass. Orders"; Integer)
        {
            CalcFormula = Count("Production Order" WHERE(status = filter(released), "Workflow Stage" = const(logistics)));
            FieldClass = FlowField;
        }
        field(50131; "OLD Return Ass. Orders"; Integer)
        {
            CalcFormula = Count("Production Order" WHERE(status = filter(released), "Workflow Stage" = const("logistics return")));
            FieldClass = FlowField;
        }
        field(50125; "Warehouse Ass. Orders"; integer)
        {
            CalcFormula = Count("Production Order" WHERE(status = filter(released), "Workflow Stage" = const(warehouse)));
            FieldClass = FlowField;
        }
        field(50132; "Warehouse Return Ass. Orders"; integer)
        {
            CalcFormula = Count("Production Order" WHERE(status = filter(released), "Workflow Stage" = const("warehouse return")));
            FieldClass = FlowField;
        }
        field(50112; "VRI Serv Ass. Orders"; integer)
        {
            CalcFormula = Count("Production Order" WHERE(status = filter(released), "Workflow Stage" = const("service vri")));
            FieldClass = FlowField;
        }
        field(50133; "VRI return Serv Ass. Orders"; integer)
        {
            CalcFormula = Count("Production Order" WHERE(status = filter(released), "Workflow Stage" = const("service vri return")));
            FieldClass = FlowField;
        }
        field(50113; "PARTS Ass. Orders"; Integer)
        {
            CalcFormula = Count("Production Order" WHERE(status = filter(released), "Workflow Stage" = filter(parts)));
            FieldClass = FlowField;
        }
        field(50114; "SA Service Ass. Orders"; integer)
        {
            CalcFormula = Count("Production Order" WHERE(status = filter(released), "Workflow Stage" = filter("service sa")));
            FieldClass = FlowField;
        }
        field(50134; "SA Return Service Ass. Orders"; integer)
        {
            CalcFormula = Count("Production Order" WHERE(status = filter(released), "Workflow Stage" = filter("service sa return")));
            FieldClass = FlowField;
        }
        field(50115; "Completed Ass. Orders"; Integer)
        {
            CalcFormula = Count("Production Order" WHERE(status = filter(released), "Workflow Stage" = filter(completed)));
            FieldClass = FlowField;
        }
        field(50116; "Unit Price"; Decimal)
        {
            DecimalPlaces = 0 : 5;
            Editable = false;

        }
        /* field(50117; "Total Sales Amount"; Decimal)
        {
            CalcFormula = sum("Assembly Line"."Sales Amount" where("Document No." = field("No.")));
            FieldClass = FlowField;
            Editable = false;

        } */

        field(50118; "Percentage Markup"; decimal)
        {
            Caption = 'Percentage Markup';
            // Example: 10 means 10%



        }
        field(50119; "Estimated Cost"; Decimal)
        {
            Caption = 'Estimated Cost';
            Editable = false;
        }
        field(50121; warehouse; Integer)
        {
            CalcFormula = Count("Production Order" WHERE(status = filter(released), "Workflow Stage" = const(Warehouse)));
            FieldClass = FlowField;
        }
        field(50135; "Stage Description"; Text[100])
        {

            Caption = 'Stage Description';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50136; Initials; Text[100])
        {
            //DataClassification = ToBeClassified;
            caption = 'Initials';
            dataclassification = CustomerContent;
            editable = false;
        }
        field(50137; "ServiceSA Return"; Text[100])
        {
            //DataClassification = ToBeClassified;
        }
        field(50138; MKT_DateTime; datetime)
        {

        }
        field(50139; OLD_DateTime; DateTime)
        {

        }
        field(50140; OLDWH_DateTime; datetime)
        {

        }
        field(50141; VRI_DateTime; datetime)
        {

        }
        field(50142; SA_DateTime; DateTime)
        {

        }
        field(50143; Parts_DateTime; datetime)
        {

        }
        field(50144; SA_R_DateTime; datetime)
        {

        }
        field(50145; VRI_R_DateTime; DateTime)
        {

        }
        field(50146; OLDWH_R_DateTime; datetime)
        {

        }
        field(50147; OLD_R_DateTime; datetime)
        {

        }
        field(50148; FAD_DateTime; DateTime)
        {

        }


    }

    keys
    {
        key(Workflow_Stage; "Workflow Stage")
        {
        }
    }
    trigger OnInsert()
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.GET(USERID);
    end;

    local procedure UpdateStageDescription()
    begin
        case Rec."Workflow Stage" of

            Rec."Workflow Stage"::Marketing:
                Rec."Stage Description" := 'Assembly Order Preparation';

            Rec."Workflow Stage"::Logistics:
                Rec."Stage Description" := 'Vehicle Selection';

            Rec."Workflow Stage"::Warehouse:
                Rec."Stage Description" := 'Vehicle Handover';

            Rec."Workflow Stage"::"Service VRI":
                Rec."Stage Description" := 'Workshop Readiness';

            Rec."Workflow Stage"::Parts:
                Rec."Stage Description" := 'Inventory Availability and Parts Request';


            Rec."Workflow Stage"::Finance:
                Rec."Stage Description" := 'Financial Processing';

            Rec."Workflow Stage"::"Service SA":
                Rec."Stage Description" := 'Accessory Installation';

            Rec."Workflow Stage"::parts:
                Rec."Stage Description" := 'Accessory Installation';

            Rec."Workflow Stage"::"Service SA return":
                Rec."Stage Description" := 'Accessory Installation';

            Rec."Workflow Stage"::"Service VRI return":
                Rec."Stage Description" := 'Accessory Installation';

            Rec."Workflow Stage"::"Warehouse return":
                Rec."Stage Description" := 'Accessory Installation';

            Rec."Workflow Stage"::"Logistics return":
                Rec."Stage Description" := 'Accessory Installation';

            Rec."Workflow Stage"::"marketing return":
                Rec."Stage Description" := 'Accessory Installation';

            Rec."Workflow Stage"::Completed:
                Rec."Stage Description" := 'Completed';

            else
                Rec."Stage Description" := Format(Rec."Workflow Stage");
        end;
    end;

    local procedure UpdateStageInitials()
    begin
        case Rec."Workflow Stage" of

            Rec."Workflow Stage"::Marketing:
                Rec.Initials := 'AK';

            Rec."Workflow Stage"::Logistics:
                Rec.Initials := 'GB ';

            Rec."Workflow Stage"::Warehouse:
                Rec.Initials := 'KF';

            Rec."Workflow Stage"::"Service VRI":
                Rec.Initials := 'AL';

            Rec."Workflow Stage"::Parts:
                Rec.Initials := 'AK';

            Rec."Workflow Stage"::Finance:
                Rec.Initials := 'OM';

            Rec."Workflow Stage"::"Service SA":
                Rec.Initials := 'OR';

            Rec."Workflow Stage"::parts:
                Rec.Initials := 'AK';

            Rec."Workflow Stage"::"Service SA return":
                Rec.Initials := 'OR';

            Rec."Workflow Stage"::"Service VRI return":
                Rec.Initials := 'AL';

            Rec."Workflow Stage"::"Warehouse return":
                Rec.Initials := 'KF';

            Rec."Workflow Stage"::"Logistics return":
                Rec.Initials := 'GB';
            Rec."Workflow Stage"::"marketing return":
                Rec.Initials := 'AK';


            Rec."Workflow Stage"::Completed:
                Rec.Initials := 'ON';
            else
                Rec.Initials := Format(Rec."Workflow Stage");
        end;
    end;


}

