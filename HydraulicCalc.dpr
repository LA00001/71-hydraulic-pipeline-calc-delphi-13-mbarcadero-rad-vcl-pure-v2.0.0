program HydraulicCalc;

uses
  Vcl.Forms,
  uMain in 'uMain.pas' {FormMain},
  uCore in 'uCore.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'HydraulicCalc';
  Application.CreateForm(TFormMain, FormMain);
  Application.Run;
end.
