table 50053 "Fuel Vouchers."
{
    Permissions = TableData 5625 = rim;

    fields
    {
        field(1; "Voucher No."; Code[10])
        {

            trigger OnValidate()
            begin
                IF "Voucher No." <> xRec."Voucher No." THEN BEGIN
                    HRSetup.GET;
                    "No. Series" := HRSetup."Fuel Voucher No.";
                    if NoSeriesMgt.AreRelated("No. Series", xRec."No. Series") then
                        "No. Series" := xRec."No. Series";
                    "Voucher No." := NoSeriesMgt.GetNextNo("No. Series");
                END;

                Requisition := TRUE;
            end;
        }
        field(2; "Item No."; Code[20])
        {
            TableRelation = Item."No." WHERE("Inventory Posting Group" = filter('FUEL'));

            trigger OnValidate()
            begin
                IF Item.GET("Item No.") THEN
                    Description := Item.Description;
            end;
        }
        field(3; Description; Text[50])
        {
        }
        field(4; "Fuel Code"; Code[20])
        {
            TableRelation = Maintenance;
        }
        field(5; "Asset Code"; Code[20])
        {
            TableRelation = "Fixed Asset";

            trigger OnValidate()
            var
                Totalissued: Decimal;
                emp: Record Employee;
            begin
                IF FA.GET("Asset Code") THEN BEGIN
                    "Asset Name" := FA.Description;
                    "Shortcut Dimension 1 Code" := FA."Global Dimension 1 Code";
                    "Shortcut Dimension 2 Code" := FA."Global Dimension 2 Code";
                    "Responsible Employee No." := FA."Responsible Employee";
                    //"Item No." := FA."Tariff No.";
                    IF emp.GET(FA."Responsible Employee") THEN begin
                        "Responsible Employee Name" := emp.FullName();
                        location := emp.pager;

                    END;
                    "Registration No." := FA."Registration No.";
                    "Allocated Qty" := FA."Allocated Qty";

                END ELSE BEGIN
                    "Staff Name" := '';
                    "Shortcut Dimension 1 Code" := '';
                    "Shortcut Dimension 2 Code" := '';
                    "Responsible Employee No." := '';
                    "Registration No." := '';
                    "Allocated Qty" := 0;
                    "Responsible Employee Name" := '';
                    location := '';
                    "Item No." := '';
                END;
            end;
        }
        field(6; "Transaction Date"; Date)
        {/* 
            trigger OnValidate()

            begin

                if "Transaction Date" <> Today then
                    Error('Transaction Date must be today (%1).', Today);

            end; */
        }
        field(7; "Qty Requested"; Decimal)
        {
            /* trigger OnValidate()
            var
                TotalIssuedThisWeek: Decimal;
                AvailableQty: Decimal;
            begin
                if "Registration No." = '' then
                    Error('Please enter the Registration No. before entering Qty requested.');

                TotalIssuedThisWeek :=
                    SumFuelVoucherQtyCurrentWeek("Registration No.", "Transaction Date");

                AvailableQty := "Allocated Qty" - TotalIssuedThisWeek;

                if "Qty requested" > AvailableQty then
                    Error(
                        'The requested quantity exceeds the available weekly fuel allocation.\' +
                        'Registration No.: %1\' +
                        'Weekly Allocation: %2 litres\' +
                        'Already Issued: %3 litres\' +
                        'Available Balance: %4 litres\' +
                        'Requested Quantity: %5 litres',
                        "Registration No.",
                        "Allocated Qty",
                        TotalIssuedThisWeek,
                        AvailableQty,
                        "Qty requested");
            end; */
        }
        field(8; "Qty Approved"; Decimal)
        {
        }
        field(9; "Qty Issued"; Decimal)
        {
            /* trigger OnValidate()
            begin
                TestField("Qty Requested");

                if "Qty Issued" > "Qty Requested" then
                    FieldError(
                        "Qty Issued",
                        StrSubstNo(
                            'must not be greater than Quantity Requested (%1)',
                            "Qty Requested"));
            end; */
        }
        field(10; "Issued By"; Code[20])
        {
            TableRelation = Employee;
        }
        field(11; "Received By"; Code[20])
        {
            TableRelation = Employee;
        }
        field(12; "Receipt Date"; Date)
        {
        }
        field(13; "No. Series"; Code[10])
        {
            TableRelation = "No. Series";
        }
        field(14; "Shortcut Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(15; "Shortcut Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(16; Location; Code[10])
        {
            TableRelation = Location.Code WHERE(Code = FILTER('FUEL ISOLO|FUEL LEKKI|FUEL OREG'));
        }
        field(17; Posted; Boolean)
        {
        }
        field(18; Issue; Boolean)
        {
            /* trigger OnValidate()
            var
                RecordUrl: Text;
                SenderEmail: Text;
                ToAddresses: Text;
                CcAddresses: Text;
                BccAddresses: Text;
                Subject: Text;
                EmailBody: Text;
                UserSetup: Record "User Setup";
            begin
                TestField("Qty Issued");
                UpdateWorkDescription();
                Qty := Rec."Qty Requested";
                Description := Rec."Registration No.";
                UserSetup.GET(USERID);

                "Issued By" := UserSetup.Name;
                "Received By" := UserSetup2.Name;
                "Receipt Date" := WORKDATE;

                RecordUrl := GetUrl(ClientType::Web, CompanyName, ObjectType::Page, Page::"Released Production Order", Rec);

                UserSetup.Get(UserId);
                IF UserSetup2.GET("Send By UserID") THEN BEGIN

                    SenderEmail := UserSetup."E-Mail";
                    ToAddresses := userSetup2."E-Mail";
                    CcAddresses := 'Stanly@toyotanigeria.com';
                    BccAddresses := 'Akintoye@toyotanigeria.com';
                    "Received By" := UserSetup2.Name;
                    Subject := StrSubstNo(Text007, Rec."Voucher No.", Rec.Description);

                    CreateEmailBody(Rec."Voucher No.", RecordUrl, Description);
                    SendEmail(ToAddresses, Subject, EmailBody, CcAddresses, SenderEmail);
                    UserSetup.GET(USERID);
                    "Issued By" := UserSetup.Name;
                    "Issued DateTime" := CurrentDateTime;

                end;
            End; */
        }
        field(19; "Staff Name"; Text[50])
        {
        }
        field(20; "Account No."; Code[20])
        {
            TableRelation = Customer."No.";

            trigger OnValidate()
            begin
                IF "Asset Code" <> '' THEN
                    ERROR('Please Remove Assets Code to Put Staff Account');
                TESTFIELD("New Vehicle", FALSE);
                IF Custrec.GET("Account No.") THEN BEGIN
                    "Staff Name" := Custrec.Name;
                    "Shortcut Dimension 1 Code" := Custrec."Global Dimension 1 Code";
                    "Shortcut Dimension 2 Code" := Custrec."Global Dimension 2 Code";
                END ELSE BEGIN
                    "Staff Name" := '';
                    "Shortcut Dimension 1 Code" := '';
                    "Shortcut Dimension 2 Code" := '';
                END;
            end;
        }
        field(21; "Posting Group"; Code[20])
        {
            TableRelation = "Gen. Business Posting Group".Code;
        }
        field(22; "New Vehicle"; Boolean)
        {

            trigger OnValidate()
            begin
                IF "New Vehicle" THEN BEGIN
                    TESTFIELD("Asset Code", '');
                    TESTFIELD("Account No.", '');
                END;
            end;
        }
        field(23; "Cost Amount in G/L"; Decimal)
        {
        }
        field(24; "Account Type"; Option)
        {
            OptionMembers = " ",Customer,Vendor;
        }
        field(25; "Fixed Asset"; Boolean)
        {
        }
        field(26; Staff; Boolean)
        {
        }
        field(27; "Asset Name"; Text[50])
        {
        }
        field(28; "Registration No."; Code[10])
        {
        }
        field(29; "Responsible Employee No."; Code[10])
        {
            TableRelation = Employee."No.";

            /* trigger OnValidate()
            var
                EmployeeRec: Record Employee;
                Totalissued: Decimal;
            begin
                if EmployeeRec.Get("Responsible Employee No.") then begin
                    "Responsible Employee Name" := EmployeeRec.FullName();
                    "Shortcut Dimension 1 Code" := EmployeeRec."Global Dimension 1 Code";
                    "Shortcut Dimension 2 Code" := EmployeeRec."Global Dimension 2 Code";
                    //"Registration No." := EmployeeRec.reg
                    //"Allocated Qty" := EmployeeRec."Allocated Qty";
                    "Asset Code" := EmployeeRec."Grade";
                    "fixed Asset" := true;
                end
                else begin
                    "Responsible Employee Name" := '';
                    "Shortcut Dimension 1 Code" := '';
                    "Shortcut Dimension 2 Code" := '';
                    "Registration No." := '';
                    "Allocated Qty" := 0;
                    "asset Code" := '';
                    "fixed Asset" := false;
                end;
                begin
                    // Calculate total for last 7 days
                    Totalissued := SumFuelVoucherQtyCurrentWeek("Registration No.", "Transaction Date");

                    // Store result in the new field
                    "Total issued" := Totalissued;

                end;
            end; */
        }
        field(30; "Responsible Employee Name"; Text[70])
        {
            Editable = false;
        }
        field(31; "Fuel Type"; Option)
        {
            OptionCaption = 'Petrol,Diesel';
            OptionMembers = Petrol,Diesel;
            //OptionCaption = ',PMS,AGO';
            //OptionMembers = ,PMS,AGO;
        }
        field(32; "Select HOD"; Code[20])
        {
            TableRelation = "User Setup"."User ID";
        }
        field(33; Send; Boolean)
        {

            trigger OnValidate()
            var
                RecordUrl: Text;
                SenderEmail: Text;
                ToAddresses: Text;
                CcAddresses: Text;
                BccAddresses: Text;
                Subject: Text;
                EmailBody: Text;
                UserSetup: Record "User Setup";
            begin
                if not Confirm('Are you sure you want to send for approval?', false) then
                    exit
                else begin
                    UpdateWorkDescription();
                    Qty := Rec."Qty Requested";
                    Description := Rec."Registration No.";
                    UserSetup.GET(USERID);
                    "Send By UserID" := UserSetup."User ID";
                    "Sent By" := UserSetup.Name;
                    "Send DateTime" := CurrentDateTime;



                    RecordUrl := GetUrl(ClientType::Web, CompanyName, ObjectType::Page, Page::"Released Production Order", Rec);

                    UserSetup.Get(UserId);

                    SenderEmail := UserSetup."E-Mail";
                    ToAddresses := 'akintoye@toyotanigeria.com';
                    CcAddresses := 'lawal@toyotanigeria.com';
                    BccAddresses := '';
                    Addressee := 'AJ';

                    Subject := StrSubstNo(Text006, Rec."Voucher No.", Rec.Description);

                    CreateEmailBody(Rec."Voucher No.", RecordUrl, Description);
                    SendEmail(ToAddresses, Subject, EmailBody, CcAddresses, SenderEmail);
                end;
                /* "Send By UserID" := UserSetup."User ID";

                IF UserSetup2.GET("Select HOD") THEN BEGIN
                    ToName := UserSetup2."E-Mail";

                    EmailMessage.Create(ToName, Subject, Body, true);
                    EmailMessage.AddRecipient(Enum::"Email Recipient Type"::Cc, CCName);
                    Email.OpenInEditorModally(EmailMessage, Enum::"Email Scenario"::Default);

                END; */
            end;
        }
        field(34; "Sent By"; Text[30])
        {
        }
        field(35; "Send By UserID"; Code[20])
        {
        }
        field(36; Approve; Boolean)
        {

            trigger OnValidate()
            begin
                UserSetup.GET(USERID);
                "Approved By" := UserSetup.Name;
                "Approved By UserID" := UserSetup."User ID";

                IF UserSetup2.GET("Send By UserID") THEN BEGIN
                    ToName := 'akintoye@toyotanigeria.com';
                    CCName := UserSetup2."E-Mail";

                    EmailMessage.Create(ToName, Subject, Body, true);
                    EmailMessage.AddRecipient(Enum::"Email Recipient Type"::Cc, CCName);
                    Email.OpenInEditorModally(EmailMessage, Enum::"Email Scenario"::Default);

                END;
            end;
        }
        field(37; "Approved By"; Text[30])
        {
        }
        field(38; "Approved By UserID"; Code[20])
        {
        }
        field(39; "Approve (Admin)"; Boolean)
        {

            trigger OnValidate()
            var
                RecordUrl: Text;
                SenderEmail: Text;
                ToAddresses: Text;
                CcAddresses: Text;
                BccAddresses: Text;
                Subject: Text;
                EmailBody: Text;
                UserSetup: Record "User Setup";
            begin
                if not Confirm('Are you sure you want to Approve the fuel Voucher?', false) then
                    exit
                else begin
                    UpdateWorkDescription();
                    Qty := Rec."Qty Requested";
                    Description := Rec."Registration No.";


                    UserSetup.GET(USERID);
                    "Approved By (Admin)" := UserSetup.Name;
                    "Aproved By UserID (Admin)" := UserSetup."User ID";
                    "Approve (Admin) DateTime" := CurrentDateTime;

                    RecordUrl := GetUrl(ClientType::Web, CompanyName, ObjectType::Page, Page::"Released Production Order", Rec);

                    UserSetup.Get(UserId);

                    IF UserSetup2.GET("Send By UserID") THEN BEGIN
                        SenderEmail := UserSetup."E-Mail";
                        ToAddresses := UserSetup2."E-Mail";
                        CcAddresses := 'stanly@toyotanigeria.com';
                        BccAddresses := '';
                        Subject := StrSubstNo(Text005, Rec."Voucher No.", Rec.Description);

                        CreateEmailBody(Rec."Voucher No.", RecordUrl, Description);
                        SendEmail(ToAddresses, Subject, EmailBody, CcAddresses, SenderEmail);

                    end;
                    /* ToName := UserSetup2."E-Mail";
                    CCName := '';

                    EmailMessage.Create(ToName, Subject, Body, true);
                    EmailMessage.AddRecipient(Enum::"Email Recipient Type"::Cc, CCName);
                    Email.OpenInEditorModally(EmailMessage, Enum::"Email Scenario"::Default);
 */
                END;
            end;
        }
        field(40; "Approved By (Admin)"; Text[30])
        {
            Description = '70';
        }
        field(41; "Aproved By UserID (Admin)"; Code[20])
        {
        }
        field(42; "Fuel Dispensed"; Boolean)
        {

            trigger OnValidate()
            begin
                UserSetup.GET(USERID);
                "Fuel Dispensed By" := UserSetup.Name;

                IF UserSetup2.GET("Send By UserID") THEN BEGIN
                    ToName := UserSetup2."E-Mail";
                    CCName := 'akintoye@toyotanigeria.com';

                    EmailMessage.Create(ToName, Subject, Body, true);
                    EmailMessage.AddRecipient(Enum::"Email Recipient Type"::Cc, CCName);
                    Email.OpenInEditorModally(EmailMessage, Enum::"Email Scenario"::Default);


                END;
            end;
        }
        field(43; "Fuel Dispensed By"; Text[30])
        {
        }
        field(44; Requisition; Boolean)
        {
        }
        field(45; "total issued"; Decimal)
        {
            DecimalPlaces = 0 : 2;
        }
        field(46; "Allocated Qty"; Decimal)
        {
            DecimalPlaces = 0 : 2;
        }
        field(47; "Fuel Staff Requests"; Integer)
        {
            fieldClass = FlowField;
            calcformula = count("Fuel Vouchers." where(Send = const(false), staff = const(true), "Issue" = Filter(False)));
        }
        field(48; "Fuel Staff Approvals"; Integer)
        {
            Caption = 'Admin Approvals';
            fieldClass = FlowField;
            calcformula = count("Fuel Vouchers." where("Approve (Admin)" = const(false), Send = const(true)));
        }
        field(49; "Fuel Staff Issued"; Integer)
        {
            Caption = 'Fuel Dispense';
            fieldClass = FlowField;
            calcformula = count("Fuel Vouchers." where("Issue" = const(false), "Approve (Admin)" = const(true), Send = const(true)));
        }
        field(50; "Awaiting Inventory Posting"; Integer)
        {
            Caption = 'Awaiting Inventory Posting';
            fieldClass = FlowField;
            calcformula = count("Fuel Vouchers." where("Issue" = const(true), "Approve (Admin)" = const(true), Send = const(true), Posted = const(false)));
        }
        field(51; "Work Description"; Text[100])
        {
        }
        field(52; "Posted inventory Posting"; Integer)
        {
            //DataClassification = ToBeClassified;
            Caption = 'Posted Inventory Posting';
            fieldClass = FlowField;
            calcformula = count("Fuel Vouchers." where("Issue" = const(true), "Approve (Admin)" = const(true), Send = const(true), Posted = const(true)));

        }
        field(53; "Send DateTime"; DateTime)
        {

        }
        field(54; "Approve (Admin) DateTime"; DateTime)
        {

        }
        field(55; "Issued DateTime"; DateTime)
        {

        }
    }

    keys
    {
        key(Key1; "Voucher No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        HRSetup.GET;
        IF "Voucher No." = '' THEN BEGIN
            HRSetup.TESTFIELD("Fuel Voucher No.");
            "No. Series" := HRSetup."Fuel Voucher No.";
            if NoSeriesMgt.AreRelated("No. Series", xRec."No. Series") then
                "No. Series" := xRec."No. Series";
            "Voucher No." := NoSeriesMgt.GetNextNo("No. Series");
            "Transaction Date" := WORKDATE;
        END;
    end;

    var
        NoSeriesMgt: Codeunit "No. Series";
        HRSetup: Record "Human Resources Setup";
        FuelVouch: Record "Fuel Vouchers.";
        Item: Record Item;
        FA: Record "Fixed Asset";
        FADeprBk: Record "FA Depreciation Book";
        ItemJnlLine: Record "Item Journal Line";
        GenJnlLine: Record "Gen. Journal Line";
        GenPostSetup: Record "General Posting Setup";
        ItemJnlPost: Codeunit "Item Jnl.-Post Line";
        GenJnlPost: Codeunit "Gen. Jnl.-Post Line";
        Text100: Label 'Are you sure you want to Issue the Fuel?';
        Custrec: Record Customer;
        Vendor: Record Vendor;
        ValueEntry: Record "Value Entry";
        CostToGL: Decimal;
        MaintLedgEntry: Record "Maintenance Ledger Entry";
        LineNo: Integer;
        UserSetup: Record "User Setup";
        mailsent: Boolean;
        ToName: Text[80];
        CCName: Text[80];
        Subject: Text[50];
        Body: Text[1000];
        Attachement: Text[260];
        Opendialog: Boolean;
        UserSetup2: Record "User Setup";
        Email: Codeunit Email;
        EmailMessage: Codeunit "Email Message";
        Emp: Record Employee;
        Text014: Label 'Registration No.: ';
        text015: Label 'Requested Quantity: ';
        EmailBody: Text[1024];
        Salutation: Label 'Dear team,';
        SendersName: Text;
        Qty: Decimal;
        Text005: Label 'Fuel Voucher %1 with Vehicle reg. %2 has been approved and sent for fuel dispensing.';
        text006: Label 'Fuel Voucher %1 with Vehicle reg. %2 has been sent for approval.';
        text007: Label 'Fuel Voucher %1 with Vehicle reg. %2 has been dispensed.';
        DocumentLink: text;
        RecordUrl: text;
        Text010: Label 'Dear %1,';
        Addressee: Text[30];

    procedure AssistEdit(OldFuelVou: Record "Fuel Vouchers."): Boolean
    begin
        /* WITH FuelVouch DO BEGIN
            FuelVouch := Rec;
            HRSetup.GET;
            HRSetup.TESTFIELD("Fuel Voucher No.");
            IF NoSeriesMgt.SelectSeries(HRSetup."Fuel Voucher No.", OldFuelVou."No. Series", "No. Series") THEN BEGIN
                HRSetup.GET;
                HRSetup.TESTFIELD("Fuel Voucher No.");
                NoSeriesMgt.SetSeries("Voucher No.");
                Rec := FuelVouch;
                EXIT(TRUE);
            END;
        END; */
    end;

    procedure Navigate()
    begin
        //NavigateForm.SetDoc("Transaction Date","Voucher No.");
        //NavigateForm.RUN;
    end;

    procedure PostNewVehicle()
    begin
        ItemJnlLine.INIT;
        ItemJnlLine."Journal Template Name" := 'ITEM';
        ItemJnlLine."Journal Batch Name" := 'FUEL';
        ItemJnlLine."Line No." := 10000;
        ItemJnlLine."Posting Date" := "Transaction Date";
        ItemJnlLine."Entry Type" := ItemJnlLine."Entry Type"::"Negative Adjmt.";
        ItemJnlLine."Document No." := "Voucher No.";
        itemJnlLine."Registration No." := "Registration No.";
        ItemJnlLine.VALIDATE("Item No.", "Item No.");
        ItemJnlLine.Description := 'Fuel for New Vehicle';
        ItemJnlLine.VALIDATE(ItemJnlLine."Shortcut Dimension 1 Code", "Shortcut Dimension 1 Code");
        ItemJnlLine.VALIDATE(ItemJnlLine."Shortcut Dimension 2 Code", "Shortcut Dimension 2 Code");
        ItemJnlLine."Gen. Bus. Posting Group" := 'PREDELVRY';
        ItemJnlLine."Location Code" := Location;
        ItemJnlLine.VALIDATE(Quantity, "Qty Issued");
        IF NOT ItemJnlLine.INSERT(TRUE) THEN ItemJnlLine.MODIFY(TRUE);
        ItemJnlPost.RUN(ItemJnlLine);

        GenJnlLine.INIT;
        GenJnlLine."Journal Template Name" := 'GENERAL';
        GenJnlLine."Journal Batch Name" := 'FUEL';
        GenJnlLine."Line No." := 10000;
        GenJnlLine.VALIDATE(GenJnlLine."Posting Date", "Transaction Date");
        GenJnlLine."Document No." := "Voucher No.";
        GenJnlLine."Account Type" := GenJnlLine."Account Type"::Vendor;
        GenJnlLine.VALIDATE("Account No.", 'TVN2013');
        GenJnlLine."Bal. Account Type" := GenJnlLine."Bal. Account Type"::"G/L Account";
        GenJnlLine.VALIDATE("Bal. Account No.", '262400');
        GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 1 Code", "Shortcut Dimension 1 Code");
        GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 2 Code", "Shortcut Dimension 2 Code");
        GenJnlLine.Description := 'Fuel for New Vehicle';

        ValueEntry.SETCURRENTKEY("Document No.");
        ValueEntry.SETRANGE("Document No.", "Voucher No.");
        IF ValueEntry.FINDFIRST THEN BEGIN
            ValueEntry.CALCSUMS("Cost Posted to G/L");
            CostToGL := ValueEntry."Cost Posted to G/L";
        END;

        GenJnlLine.Amount := CostToGL * -1;
        GenJnlLine."FA Posting Type" := Enum::"Gen. Journal Line FA Posting Type"::" ";
        GenJnlLine."Depreciation Book Code" := '';
        GenJnlLine."Maintenance Code" := '';
        GenJnlLine."Gen. Posting Type" := Enum::"General Posting Type"::" ";
        GenJnlLine."Gen. Bus. Posting Group" := '';
        GenJnlLine."Gen. Prod. Posting Group" := '';
        IF NOT GenJnlLine.INSERT(TRUE) THEN GenJnlLine.MODIFY(TRUE);
        GenJnlPost.RUN(GenJnlLine);

        Issue := TRUE;
        POSTED := TRUE;
        MODIFY;
    end;

    procedure PostFixedAsset()
    begin
        FA.GET("Asset Code");
        ItemJnlLine.INIT;
        ItemJnlLine."Journal Template Name" := 'ITEM';
        ItemJnlLine."Journal Batch Name" := 'FUEL';
        ItemJnlLine."Line No." := 10000;
        ItemJnlLine."Posting Date" := "Transaction Date";
        ItemJnlLine."Entry Type" := ItemJnlLine."Entry Type"::"Negative Adjmt.";
        ItemJnlLine."Document No." := "Voucher No.";
        ItemJnlLine.VALIDATE("Item No.", "Item No.");
        ItemJnlLine.VALIDATE("Registration No.", "Registration No.");
        ItemJnlLine.Description := STRSUBSTNO('Fuel for %1', "Asset Code");
        ItemJnlLine.VALIDATE(ItemJnlLine."Shortcut Dimension 1 Code", "Shortcut Dimension 1 Code");
        ItemJnlLine.VALIDATE(ItemJnlLine."Shortcut Dimension 2 Code", "Shortcut Dimension 2 Code");
        IF (FA."FA Subclass Code" = 'CAR') OR (FA."FA Subclass Code" = 'M-BIKE') THEN
            ItemJnlLine."Gen. Bus. Posting Group" := 'MAINTCE';
        IF FA."FA Subclass Code" = 'GEN SET' THEN
            ItemJnlLine."Gen. Bus. Posting Group" := 'FUELGEN';
        ItemJnlLine."Location Code" := Location;
        ItemJnlLine.VALIDATE(Quantity, "Qty Issued");
        IF NOT ItemJnlLine.INSERT(TRUE) THEN ItemJnlLine.MODIFY(TRUE);
        ItemJnlPost.RUN(ItemJnlLine);

        ValueEntry.SETCURRENTKEY("Document No.");
        ValueEntry.SETRANGE("Document No.", "Voucher No.");
        IF ValueEntry.FINDFIRST THEN BEGIN
            ValueEntry.CALCSUMS("Cost Posted to G/L");
            CostToGL := ValueEntry."Cost Posted to G/L";
        END;

        FA.GET("Asset Code");
        UserSetup.GET(USERID);
        MaintLedgEntry.SETRANGE("Entry No.");
        IF MaintLedgEntry.FINDLAST THEN
            LineNo := MaintLedgEntry."Entry No.";
        MaintLedgEntry."Entry No." := LineNo + 1;
        MaintLedgEntry."Document No." := "Voucher No.";
        MaintLedgEntry."User ID" := UserSetup."User ID";
        MaintLedgEntry."Depreciation Book Code" := 'DEF_DEPR';
        MaintLedgEntry."FA No." := "Asset Code";
        MaintLedgEntry."FA Posting Date" := "Transaction Date";
        MaintLedgEntry."FA Class Code" := FA."FA Class Code";
        MaintLedgEntry."FA Subclass Code" := FA."FA Subclass Code";
        MaintLedgEntry."FA Location Code" := FA."Location Code";
        MaintLedgEntry."FA Posting Group" := FA."FA Posting Group";
        MaintLedgEntry."Maintenance Code" := 'FUEL';
        MaintLedgEntry."Posting Date" := "Transaction Date";
        MaintLedgEntry."Document Date" := "Transaction Date";
        MaintLedgEntry.Description := STRSUBSTNO('Fuel for %1', "Asset Code");
        MaintLedgEntry.Quantity := ABS("Qty Issued");
        MaintLedgEntry.VALIDATE("Global Dimension 1 Code", "Shortcut Dimension 1 Code");
        MaintLedgEntry.VALIDATE("Global Dimension 2 Code", "Shortcut Dimension 2 Code");
        MaintLedgEntry."Journal Batch Name" := 'MAINT.';
        MaintLedgEntry."Debit Amount" := ABS(CostToGL);
        MaintLedgEntry.Amount := ABS(CostToGL);
        MaintLedgEntry."Gen. Posting Type" := Enum::"General Posting Type"::" ";
        MaintLedgEntry."Gen. Bus. Posting Group" := '';
        MaintLedgEntry."Gen. Prod. Posting Group" := '';
        MaintLedgEntry."VAT Bus. Posting Group" := '';
        MaintLedgEntry.INSERT;
        POSTED := TRUE;
        Issue := TRUE;
        MODIFY;
    end;

    procedure PostCustomer()
    begin
        ItemJnlLine.INIT;
        ItemJnlLine."Journal Template Name" := 'ITEM';
        ItemJnlLine."Journal Batch Name" := 'FUEL';
        ItemJnlLine."Line No." := 10000;
        ItemJnlLine."Posting Date" := "Transaction Date";
        ItemJnlLine."Entry Type" := ItemJnlLine."Entry Type"::"Negative Adjmt.";
        ItemJnlLine."Document No." := "Voucher No.";
        ItemJnlLine.VALIDATE("Item No.", "Item No.");
        IF "Account No." = '955000' THEN
            ItemJnlLine.Description := Description ELSE
            ItemJnlLine.Description := STRSUBSTNO('Fuel for %1', "Account No.");
        ItemJnlLine.VALIDATE(ItemJnlLine."Shortcut Dimension 1 Code", "Shortcut Dimension 1 Code");
        ItemJnlLine.VALIDATE(ItemJnlLine."Shortcut Dimension 2 Code", "Shortcut Dimension 2 Code");
        ItemJnlLine."Gen. Bus. Posting Group" := 'PREDELVRY';
        ItemJnlLine."Location Code" := Location;
        ItemJnlLine.VALIDATE(Quantity, "Qty Issued");
        IF NOT ItemJnlLine.INSERT(TRUE) THEN ItemJnlLine.MODIFY(TRUE);
        ItemJnlPost.RUN(ItemJnlLine);

        GenJnlLine.INIT;
        GenJnlLine."Journal Template Name" := 'GENERAL';
        GenJnlLine."Journal Batch Name" := 'FUEL';
        GenJnlLine."Line No." := 10000;
        GenJnlLine.VALIDATE(GenJnlLine."Posting Date", "Transaction Date");
        GenJnlLine."Document No." := "Voucher No.";
        GenJnlLine."Account Type" := GenJnlLine."Account Type"::Customer;
        GenJnlLine.VALIDATE("Account No.", "Account No.");
        GenJnlLine."Bal. Account Type" := GenJnlLine."Bal. Account Type"::"G/L Account";
        GenJnlLine.VALIDATE("Bal. Account No.", '262400');
        GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 1 Code", "Shortcut Dimension 1 Code");
        GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 2 Code", "Shortcut Dimension 2 Code");
        IF "Account No." = '955000' THEN
            GenJnlLine.Description := Description ELSE
            GenJnlLine.Description := STRSUBSTNO('Fuel for %1', "Account No.");

        ValueEntry.SETCURRENTKEY("Document No.");
        ValueEntry.SETRANGE("Document No.", "Voucher No.");
        IF ValueEntry.FINDFIRST THEN BEGIN
            ValueEntry.CALCSUMS("Cost Posted to G/L");
            CostToGL := ValueEntry."Cost Posted to G/L";
        END;

        GenJnlLine.Amount := CostToGL * -1;
        GenJnlLine."FA Posting Type" := Enum::"Gen. Journal Line FA Posting Type"::" ";
        GenJnlLine."Depreciation Book Code" := '';
        GenJnlLine."Maintenance Code" := '';
        GenJnlLine."Gen. Posting Type" := Enum::"General Posting Type"::" ";
        GenJnlLine."Gen. Bus. Posting Group" := '';
        GenJnlLine."Gen. Prod. Posting Group" := '';
        IF NOT GenJnlLine.INSERT(TRUE) THEN GenJnlLine.MODIFY(TRUE);
        GenJnlPost.RUN(GenJnlLine);

        Issue := TRUE;
        MODIFY;
    end;

    procedure SumFuelVoucherQtyCurrentWeek(RegNo: Code[20]; TransDate: Date): Decimal
    var
        FuelVoucher: Record "Fuel Vouchers.";
        TotalIssued: Decimal;
        WeekStartDate: Date;
        WeekEndDate: Date;
    begin
        TotalIssued := 0;

        if TransDate = 0D then
            exit(0);

        // Get Monday of the week containing the Transaction Date
        WeekStartDate := TransDate - (Date2DWY(TransDate, 1) - 1);

        // Get Sunday of that week
        WeekEndDate := WeekStartDate + 6;

        FuelVoucher.SetRange("Registration No.", RegNo);
        FuelVoucher.SetRange("Transaction Date", WeekStartDate, WeekEndDate);
        FuelVoucher.SetRange(Issue, true);

        if FuelVoucher.FindSet() then
            repeat
                TotalIssued += FuelVoucher."Qty Issued";
            until FuelVoucher.Next() = 0;

        exit(TotalIssued);
    end;

    /*procedure SumFuelVoucherQtyCurrentWeek(RegNo: Code[20]): Decimal
    var
        FuelVoucher: Record "Fuel Vouchers.";
        TotalIssued: Decimal;
        WeekStartDate: Date;
        WeekEndDate: Date;
    begin
        TotalIssued := 0;

        // Monday of current week
        WeekStartDate := Today - (Date2DWY(Today, 1) - 1);

        // Sunday of current week
        WeekEndDate := WeekStartDate + 6;

        FuelVoucher.SetRange("Registration No.", RegNo);
        FuelVoucher.SetRange("Transaction Date", WeekStartDate, WeekEndDate);
        FuelVoucher.SetRange(Issue, true);

        if FuelVoucher.FindSet() then
            repeat
                TotalIssued += FuelVoucher."Qty Issued";
            until FuelVoucher.Next() = 0;

        exit(TotalIssued);
    end;*/


    /*procedure SumFuelVoucherQtyLastSevenDays(RegNo: Code[20]): Decimal
    var
        FuelVoucher: Record "Fuel Vouchers.";
        TotalIssued: Decimal;
        WeekStartDate: Date;
    begin
        TotalIssued := 0;

        // Get Monday of the current week
        WeekStartDate := Today - (Date2DWY(Today, 1) - 1);

        FuelVoucher.SetRange("Registration No.", RegNo);
        FuelVoucher.SetRange("Transaction Date", WeekStartDate, Today);
        FuelVoucher.SetRange(Issue, true);

        if FuelVoucher.FindSet() then
            repeat
                // Count only Monday-Friday
                if Date2DWY(FuelVoucher."Transaction Date", 1) in [1, 2, 3, 4, 5] then
                    TotalIssued += FuelVoucher."Qty Issued";
            until FuelVoucher.Next() = 0;

        exit(TotalIssued);
    end;*/

    local procedure CreateEmailBody(DocNo: Code[20]; BodyMsg: Text; Description: Text);

    begin

        UserSetup.Get(UserId);

        //EmailBody := Salutation;
        //EmailBody += '<br><br>';
        //EmailBody += STRSUBSTNO(BodyMsg, DocNo);
        //EmailBody += '<br><br>';
        EmailBody := '<p>' + Format(StrSubstNo(Text010, Addressee)) + '<p>' + '<p>Click here to open the Fuel Voucher No<p>' + "Voucher No." + '<p>' + "Work Description" + '<p>' + STRSUBSTNO(BodyMsg, DocNo) + '<p>' + '<p>';

        EmailBody += Text014 + FORMAT(Description);
        EmailBody += '<br>';
        EmailBody += Text015 + FORMAT(Qty);
        EmailBody += '<br>';
        EmailBody += 'Regards,';
        EmailBody += '<br>';
        EmailBody += UserSetup.Initials;
        emailBody += SendersName;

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

    /* local procedure UpdateWorkDescription()
    begin

        if Rec."Send" then
            Rec."Work Description" := 'Kindly approve this request'

        else if Rec."Approve (Admin)" then
            Rec."Work Description" := 'Kindly move on to dispense the fuel'

        else if Rec."Issue" then
            Rec."Work Description" := 'I have successfully issued the fuel accurately.'

        else
            Rec."Work Description" := '';

    end; */
    local procedure UpdateWorkDescription()
    begin
        case true of
            Rec."Send":
                Rec."Work Description" := 'Kindly approve this request';

            Rec."Approve (Admin)":
                Rec."Work Description" := 'Kindly move on to dispense the fuel';

            Rec."Issue":
                Rec."Work Description" := 'I have successfully issued the fuel accurately.';

            else
                Rec."Work Description" := '';
        end;
    end;
}

