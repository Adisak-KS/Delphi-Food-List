unit FoodListView;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, ShlObj;

type
  TForm1 = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    FoodListBox: TListBox;
    BtnAddFood: TButton;
    BtnDeleteFood: TButton;
    BtnClearFood: TButton;
    BtnSaveFood: TButton;
    BtnClose: TButton;
    Label2: TLabel;
    Label3: TLabel;
    ItemCountLabel: TLabel;
    procedure BtnAddFoodClick(Sender: TObject);
    procedure BtnDeleteFoodClick(Sender: TObject);
    procedure BtnClearFoodClick(Sender: TObject);
    procedure BtnCloseClick(Sender: TObject);
    procedure BtnSaveFoodClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.BtnAddFoodClick(Sender: TObject);
var
  name: String;
begin

  if InputQuery('Food', 'Food Name', name) then
  begin
    name := Trim(name);
    if name = '' then
    begin
      ShowMessage('Please Enter Your Food');
      Exit;
    end;

    FoodListBox.items.add(name);
    ItemCountLabel.Caption := IntToStr(FoodListBox.items.Count);
  end;

end;

procedure TForm1.BtnClearFoodClick(Sender: TObject);
begin
  if FoodListBox.items.Count = 0 then
  begin
    ShowMessage('No menu to clear');
    Exit;
  end;

  if MessageDlg('Do you really want to clear all menus?', mtConfirmation,
    [mbYes, mbNo], 0) = mrYes then

  begin
    FoodListBox.items.Clear;
    ItemCountLabel.Caption := IntToStr(FoodListBox.items.Count);
    ShowMessage('All menus cleared successfully');
  end;

end;

procedure TForm1.BtnCloseClick(Sender: TObject);
begin
  Close();
end;

procedure TForm1.BtnDeleteFoodClick(Sender: TObject);
begin
  if FoodListBox.ItemIndex > -1 then
  begin
    if MessageDlg('Are you sure delete?', mtConfirmation, [mbYes, mbNo], 0)
      = mrYes then

    begin
      FoodListBox.items.Delete(FoodListBox.ItemIndex);
      ItemCountLabel.Caption := IntToStr(FoodListBox.items.Count);
    end;
  end
  else
  begin
    ShowMessage('Please Select Menu to Delete');

  end;
end;

procedure TForm1.BtnSaveFoodClick(Sender: TObject);
var
  FoodList: TStringList;
  DesktopPath: string;
begin
  if FoodListBox.items.Count = 0 then
  begin
    ShowMessage('No menu to save');
    Exit;
  end;

  FoodList := TStringList.Create;
  try
    FoodList.Assign(FoodListBox.items);
    FoodList.SaveToFile('Food_List.txt');
    ShowMessage('Food list saved to Food.txt successfully');
  finally
    FoodList.Free;
  end;

end;

end.
