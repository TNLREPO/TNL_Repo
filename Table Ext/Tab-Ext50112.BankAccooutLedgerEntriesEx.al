namespace TNL_Repo.TNL_Repo;

using Microsoft.Bank.Ledger;
using Microsoft.Sales.Receivables;
using Microsoft.Purchases.Payables;

tableextension 50112 "Bank Accoout Ledger Entries Ex" extends "Bank Account Ledger Entry"
{
    fields
    {
        field(50100; "Customer Name"; Text[100])
        {
            Caption = 'Customer Name';
            FieldClass = FlowField;

            CalcFormula = lookup("Cust. Ledger Entry"."Customer Name"
                where("Document No." = field("Document No.")));
        }

        field(50101; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
            FieldClass = FlowField;

            CalcFormula = lookup("Vendor Ledger Entry"."Vendor Name"
                where("Document No." = field("Document No.")));
        }
    }
}
