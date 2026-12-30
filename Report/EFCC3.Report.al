
report 50553 EFCC3
{
    Caption = 'EFCC3 Updated Report';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = 'Layout/EFCC3_Bank_Ledger_Professional (1).rdl';

    dataset
    {
        dataitem(BankLedger; "Bank Account Ledger Entry")
        {
            RequestFilterFields = "Posting Date", "Bank Account No.";

            column(Document_No; "Document No.")
            {
            }
            column(Line_No; LineNo)
            {
            }

            column(Posting_Date; "Posting Date")
            {
            }

            column(Description; Description)
            {
            }

            column(Bank_Account_Name; BankAccountName)
            {
            }
            column(Customer_Vendor_Bank_Name; CustomerVendorBankName)
            {
            }

            column(Amount; Abs(Amount))
            {
            }

            trigger OnAfterGetRecord()
            begin
                // Only transactions of N5,000,000 and above
                if Abs(Amount) < 5000000 then
                    CurrReport.Skip();
                // Increment Line No.
                LineNo += 1;

                Clear(BankAccountName);
                Clear(CustomerVendorBankName);

                // Get Bank Account Name
                if BankAccountRec.Get("Bank Account No.") then
                    BankAccountName := BankAccountRec.Name;

                // Calculate Customer and Vendor FlowFields
                CalcFields("Customer Name", "Vendor Name");

                // Get Customer/Vendor Name and Bank Name
                if "Customer Name" <> '' then
                    CustomerVendorBankName := "Customer Name"
                else
                    if "Vendor Name" <> '' then
                        CustomerVendorBankName := "Vendor Name";

                // Append Bank Account Name
                if BankAccountName <> '' then begin
                    if CustomerVendorBankName <> '' then
                        CustomerVendorBankName += ' - ';

                    CustomerVendorBankName += BankAccountName;
                end;
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Report Filters';
                }
            }
        }
    }

    var
        BankAccountRec: Record "Bank Account";
        BankAccountName: Text[100];
        CustomerVendorBankName: Text[100];
        LineNo: Integer;
}
