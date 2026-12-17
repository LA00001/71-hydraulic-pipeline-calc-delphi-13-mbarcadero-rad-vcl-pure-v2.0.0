unit uMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.StdCtrls, uCore;

type
  TFormMain = class(TForm)
    lblTitle: TLabel;
    lblFlow: TLabel;
    edFlow: TEdit;
    lblDiam: TLabel;
    edDiam: TEdit;
    lblLength: TLabel;
    edLength: TEdit;
    lblRough: TLabel;
    edRough: TEdit;
    lblDensity: TLabel;
    edDensity: TEdit;
    lblViscosity: TLabel;
    edViscosity: TEdit;
    btnCalc: TButton;
    btnExport: TButton;
    memResult: TMemo;
    sdExport: TSaveDialog;
    procedure btnCalcClick(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
  private
    FLastResult: TCalcResult;
    FHasResult: Boolean;
    function ParseFloat(const S: string; out Value: Double): Boolean;
    function ReadInput(Edit: TEdit; const FieldName: string; out Value: Double): Boolean;
  public
  end;

var
  FormMain: TFormMain;

implementation

{$R *.dfm}

uses
  System.Math;

function TFormMain.ParseFloat(const S: string; out Value: Double): Boolean;
var
  FS: TFormatSettings;
begin
  // accept both "3.14" and "3,14" regardless of OS locale
  FS := TFormatSettings.Invariant;
  Result := TryStrToFloat(StringReplace(Trim(S), ',', '.', [rfReplaceAll]), Value, FS);
end;

function TFormMain.ReadInput(Edit: TEdit; const FieldName: string;
  out Value: Double): Boolean;
begin
  Result := ParseFloat(Edit.Text, Value);
  if not Result then
    ShowMessage('Incorrect value: ' + FieldName);
end;

procedure TFormMain.btnCalcClick(Sender: TObject);
var
  Fluid: TFluidParams;
  Pipe: TPipeParams;
  Q: Double;
begin
  if not ReadInput(edFlow, 'Q, m3/h', Q) then Exit;
  if not ReadInput(edDiam, 'inner diameter, mm', Pipe.InnerDiameter) then Exit;
  if not ReadInput(edLength, 'length, m', Pipe.Length) then Exit;
  if not ReadInput(edRough, 'roughness, mm', Pipe.Roughness) then Exit;
  if not ReadInput(edDensity, 'density, kg/m3', Fluid.Density) then Exit;
  if not ReadInput(edViscosity, 'viscosity, Pa*s', Fluid.DynamicViscosity) then Exit;

  Pipe.InnerDiameter := Pipe.InnerDiameter / 1000.0;
  Pipe.Roughness := Pipe.Roughness / 1000.0;

  try
    FLastResult := CalcPressureDrop(Fluid, Pipe, Q);
  except
    on E: Exception do
    begin
      ShowMessage(E.Message);
      Exit;
    end;
  end;

  FHasResult := True;

  memResult.Lines.BeginUpdate;
  try
    memResult.Lines.Clear;
    memResult.Lines.Add('=== Результаты расчёта ===');
    memResult.Lines.Add(Format('Скорость: %.3f м/с', [FLastResult.Velocity]));
    memResult.Lines.Add(Format('Число Рейнольдса: %.0f', [FLastResult.Reynolds]));
    memResult.Lines.Add(Format('Режим течения: %s', [FLastResult.FlowRegime]));
    memResult.Lines.Add(Format('Коэффициент трения: %.5f', [FLastResult.FrictionFactor]));
    memResult.Lines.Add(Format('Потери давления: %.1f Па (%.3f кПа)',
      [FLastResult.PressureDrop, FLastResult.PressureDrop / 1000.0]));
    memResult.Lines.Add(Format('Удельные потери: %.2f Па/м', [FLastResult.SpecificDrop]));
  finally
    memResult.Lines.EndUpdate;
  end;
end;

procedure TFormMain.btnExportClick(Sender: TObject);
var
  SL: TStringList;
begin
  if not FHasResult then
  begin
    ShowMessage('Сначала выполните расчёт.');
    Exit;
  end;
  if not sdExport.Execute then Exit;

  SL := TStringList.Create;
  try
    SL.Add('parameter;value;unit');
    SL.Add(Format('velocity;%.6f;m/s', [FLastResult.Velocity], TFormatSettings.Invariant));
    SL.Add(Format('reynolds;%.3f;-', [FLastResult.Reynolds], TFormatSettings.Invariant));
    SL.Add(Format('friction_factor;%.6f;-', [FLastResult.FrictionFactor], TFormatSettings.Invariant));
    SL.Add(Format('pressure_drop_pa;%.3f;Pa', [FLastResult.PressureDrop], TFormatSettings.Invariant));
    SL.Add(Format('specific_drop;%.4f;Pa/m', [FLastResult.SpecificDrop], TFormatSettings.Invariant));
    SL.Add(Format('flow_regime;%s;-', [FLastResult.FlowRegime], TFormatSettings.Invariant));
    SL.SaveToFile(sdExport.FileName, TEncoding.UTF8);
    ShowMessage('Файл сохранён: ' + sdExport.FileName);
  finally
    SL.Free;
  end;
end;

end.
