unit TelaPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TfrmTelaPrincipal = class(TForm)
    lblResultado: TLabel;
    edtResultado: TEdit;
    btnNumero1: TButton;
    btnNumero4: TButton;
    btnNumero7: TButton;
    btnNumero0: TButton;
    btnNumero2: TButton;
    btnNumero5: TButton;
    btnNumero8: TButton;
    btnPonto: TButton;
    btnNumero3: TButton;
    btnNumero6: TButton;
    btnNumero9: TButton;
    btnResultado: TButton;
    btnDividir: TButton;
    btnMultiplicar: TButton;
    btnSubtrair: TButton;
    btnSomar: TButton;
    btnLimpar: TButton;
    procedure PreencherNumeroCalculo(pNumero: string);
    procedure btnResultadoClick(Sender: TObject);
    procedure CalcularResultado;
    procedure Calcular;
    procedure LimparTudo;
    procedure PreencherLabelCalculo;
    procedure PreencherExpressaoCalculo(pExpressao: string);
    procedure botaoExpressaoClick(Sender: TObject);
    procedure btnPontoClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure botaoNumeroClick(Sender: TObject);
    public
    private
    function ObterResultado: Double;
    function Somar: Double;
    function Subtrair: Double;
    function Multiplicar: Double;
    function Dividir: Double;
    private
    FNumero: double;
    FExpressao: char;
  end;

var
    frmTelaPrincipal: TfrmTelaPrincipal;

implementation

{$R *.dfm}

procedure TfrmTelaPrincipal.LimparTudo;
begin
  edtResultado.Clear;
  lblResultado.Caption := '0';
  FNumero := 0;
  FExpressao := #0;
end;

procedure TfrmTelaPrincipal.btnLimparClick(Sender: TObject);
begin
   LimparTudo;
end;

procedure TfrmTelaPrincipal.btnPontoClick(Sender: TObject);
begin

if Pos(',', edtResultado.Text) = 0 then
PreencherNumeroCalculo(btnPonto.Caption);

end;

procedure TfrmTelaPrincipal.PreencherNumeroCalculo(pNumero: string);
begin
  edtResultado.Text := edtResultado.Text + pNumero;
end;

procedure TfrmTelaPrincipal.botaoNumeroClick(Sender: TObject);
begin
  PreencherNumeroCalculo(TButton(Sender).Caption);
end;

function TfrmTelaPrincipal.ObterResultado: double;
begin
  Result := StrToFloatDef(edtResultado.Text, 0);
end;

procedure TfrmTelaPrincipal.Calcular;
begin
  case FExpressao of
  '+': FNumero := Somar;
  '-': FNumero := Subtrair;
  'x': FNumero := Multiplicar;
  '/': FNumero := Dividir;
  end;

  edtResultado.Text := FNumero.ToString;

end;

function TfrmTelaPrincipal.Somar: double;
begin
  Result := FNumero + ObterResultado
end;

function TfrmTelaPrincipal.Subtrair: double;
begin
  Result := FNumero - ObterResultado
end;

function TfrmTelaPrincipal.Multiplicar: double;
begin
  Result := FNumero * ObterResultado
end;

function TfrmTelaPrincipal.Dividir: double;
var
  lNumeroResultado: double;
begin
  lNumeroResultado := ObterResultado;

  if lNumeroResultado = 0 then
  begin
    ShowMessage('Erro: divisão por zero');
    Exit
  end
  else
    Result:= FNumero / lNumeroResultado;
end;

procedure TfrmTelaPrincipal.PreencherLabelCalculo;
begin
  if FExpressao = #0 then
    lblResultado.Caption := ''
  else
    lblResultado.Caption := FNumero.ToString + ' ' + FExpressao;
end;

procedure TfrmTelaPrincipal.PreencherExpressaoCalculo(pExpressao: string);
begin
  if (FNumero <> 0) then
    Calcular;

  FExpressao := pExpressao[1];
  FNumero := ObterResultado;

  lblResultado.Caption := FNumero.ToString + ' ' + FExpressao;
  edtResultado.Clear;
end;


procedure TfrmTelaPrincipal.botaoExpressaoClick(Sender: TObject);
begin
  PreencherExpressaoCalculo(TButton(sender).Caption);
end;

procedure TfrmTelaPrincipal.CalcularResultado;
var
  lPrimeiro, lSegundo, lResultado: Double;
begin
  lPrimeiro := FNumero;
  lSegundo := ObterResultado;

  lResultado := 0;

  case FExpressao of
    '+': lResultado := lPrimeiro + lSegundo;
    '-': lResultado := lPrimeiro - lSegundo;
    'x': lResultado := lPrimeiro * lSegundo;
    '/':
      if lSegundo = 0 then
      begin
        ShowMessage('Erro: divisão por zero');
        Exit;
      end
      else
        lResultado := lPrimeiro / lSegundo;
  end;

  edtResultado.Text := lResultado.ToString;

  lblResultado.Caption := lPrimeiro.ToString + ' ' + FExpressao + ' ' + lSegundo.ToString;

  FNumero := lResultado;
  FExpressao := #0;
end;



procedure TfrmTelaPrincipal.btnResultadoClick(Sender: TObject);
begin
  CalcularResultado;
end;

end.
