codeunit 50027 "Block Unapproved BNP Items"
{
    Permissions = TableData Item = RM;

    procedure BlockUnapprovedBNPItems()
    var
        Item: Record Item;
    begin
        Item.SetRange("Inventory Posting Group", 'BNP');
        Item.SetRange(Approved, false);

        if Item.FindSet(true) then
            repeat
                Item.Blocked := true;
                Item.Modify(true);
            until Item.Next() = 0;
    end;
}
