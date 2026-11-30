namespace Toyota.Toyota;
using Microsoft.Assembly.Document;

page 50668 "Staff Fuel Request Activities"
{
    ApplicationArea = All;
    Caption = 'Staff Fuel Request Activities';
    PageType = CardPart;
    SourceTable = "fuel Vouchers.";

    layout
    {
        area(Content)
        {
            cuegroup(General)
            {
                Caption = 'Fuel Request Flow';

                field("Open Fuel Request"; Rec."Fuel Staff Requests")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Staff Vehicle Fuels";
                    ToolTip = 'Specifies the value of the Staff Vehicle Fuels.', Comment = '%';
                }
                field("Admin Pending Fuel Request"; Rec."Fuel Staff Approvals")
                {
                    DrillDownPageId = "Staff Vehicle adminfuels";
                    ToolTip = 'Specifies the value of the Staff Vehicle adminfuels.', Comment = '%';
                }
                field("Completed Fuel Request"; Rec."Fuel Staff Issued")
                {
                    DrillDownPageId = "Staff Vehicle Dispense";
                    ToolTip = 'Specifies the value of the Staff Vehicle Dispense.', Comment = '%';
                }
                field("Awaiting Inventory Posting"; Rec."Awaiting Inventory Posting")
                {
                    DrillDownPageId = "Awaiting Inventory Posting";
                    ToolTip = 'Specifies the value of the Awaiting Inventory Posting.', Comment = '%';
                }
                field("Posted Inventory Posting"; Rec."Posted inventory Posting")
                {
                    DrillDownPageId = "Posted Inventory Posting";
                    ToolTip = 'Specifies the value of the Posted Inventory Posting.', Comment = '%';
                }



            }
        }
    }
}
