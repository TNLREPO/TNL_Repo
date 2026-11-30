namespace Toyota.Toyota;

page 50701 "New Fuel vouchers"
{
    ApplicationArea = All;
    Caption = 'New Fuel vouchers';
    PageType = Card;
    SourceTable = "Fuel Vouchers.";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Voucher No."; Rec."Voucher No.")
                {
                    ToolTip = 'Specifies the value of the Voucher No. field.', Comment = '%';
                }
                field("Transaction Date"; Rec."Transaction Date")
                {
                    ToolTip = 'Specifies the value of the Transaction Date field.', Comment = '%';
                }
                field("Registration No."; Rec."Registration No.")
                {
                    ToolTip = 'Specifies the value of the Registration No. field.', Comment = '%';
                }
                field("Allocated Qty"; Rec."Allocated Qty")
                {
                    ToolTip = 'Specifies the value of the Allocated Qty field.', Comment = '%';
                }
                field("Total issued"; Rec."Total issued")
                {
                    ToolTip = 'Specifies the value of the Total issued field.', Comment = '%';
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    ToolTip = 'Specifies the value of the Shortcut Dimension 1 Code field.', Comment = '%';
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    ToolTip = 'Specifies the value of the Shortcut Dimension 2 Code field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                field("Responsible Employee No."; Rec."Responsible Employee No.")
                {
                    ToolTip = 'Specifies the value of the Responsible Employee No. field.', Comment = '%';
                }
                field("Responsible Employee Name"; Rec."Responsible Employee Name")
                {
                    ToolTip = 'Specifies the value of the Responsible Employee Name field.', Comment = '%';
                }
                field(Staff; Rec.Staff)
                {
                    ToolTip = 'Specifies the value of the Staff field.', Comment = '%';
                }
                field("Staff Name"; Rec."Staff Name")
                {
                    ToolTip = 'Specifies the value of the Staff Name field.', Comment = '%';
                }
                field("Qty Requested"; Rec."Qty Requested")
                {
                    ToolTip = 'Specifies the value of the Qty Requested field.', Comment = '%';
                }
                field("Qty Approved"; Rec."Qty Approved")
                {
                    ToolTip = 'Specifies the value of the Qty Approved field.', Comment = '%';
                }
                field("Qty Issued"; Rec."Qty Issued")
                {
                    ToolTip = 'Specifies the value of the Qty Issued field.', Comment = '%';
                }
                field("Fuel Type"; Rec."Fuel Type")
                {
                    ToolTip = 'Specifies the value of the Fuel Type field.', Comment = '%';
                }
                field("Fuel Code"; Rec."Fuel Code")
                {
                    ToolTip = 'Specifies the value of the Fuel Code field.', Comment = '%';
                }
                field("New Vehicle"; Rec."New Vehicle")
                {
                    ToolTip = 'Specifies the value of the New Vehicle field.', Comment = '%';
                }
                field("Fixed Asset"; Rec."Fixed Asset")
                {
                    ToolTip = 'Specifies the value of the Fixed Asset field.', Comment = '%';
                }
                field("Asset Code"; Rec."Asset Code")
                {
                    ToolTip = 'Specifies the value of the Asset Code field.', Comment = '%';
                }
                field("Asset Name"; Rec."Asset Name")
                {
                    ToolTip = 'Specifies the value of the Asset Name field.', Comment = '%';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the value of the Item No. field.', Comment = '%';
                }
                field(Location; Rec.Location)
                {
                    ToolTip = 'Specifies the value of the Location field.', Comment = '%';
                }
                field("Account Type"; Rec."Account Type")
                {
                    ToolTip = 'Specifies the value of the Account Type field.', Comment = '%';
                }
                field("Account No."; Rec."Account No.")
                {
                    ToolTip = 'Specifies the value of the Account No. field.', Comment = '%';
                }
            }
            group("Send To")
            {
                Caption = 'Send To';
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
            }
            group(Admin)
            {
                Caption = 'Admin';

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
                field(Issue; Rec.Issue)
                {
                    ToolTip = 'Specifies the value of the Issue field.', Comment = '%';
                }
                field("Issued By"; Rec."Issued By")
                {
                    ToolTip = 'Specifies the value of the Issued By field.', Comment = '%';
                }
                field("Fuel Dispensed"; Rec."Fuel Dispensed")
                {
                    ToolTip = 'Specifies the value of the Fuel Dispensed field.', Comment = '%';
                }
                field("Fuel Dispensed By"; Rec."Fuel Dispensed By")
                {
                    ToolTip = 'Specifies the value of the Fuel Dispensed By field.', Comment = '%';
                }
                field(Posted; Rec.Posted)
                {
                    ToolTip = 'Specifies the value of the Posted field.', Comment = '%';
                }
            }
        }
    }
}
