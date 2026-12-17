program CheckCore;
{ Console self-check for the calculation core.
  Cross-checks the laminar branch against the Hagen-Poiseuille
  analytical solution. }

{$APPTYPE CONSOLE}

uses
  System.SysUtils,
  uCore in 'uCore.pas';

function CalcLaminarAnalytic(const Fluid: TFluidParams; const Pipe: TPipeParams;
  FlowRateM3H: Double): Double;
var
  V: Double;
begin
  V := (FlowRateM3H / 3600.0) / (PI * Sqr(Pipe.InnerDiameter) / 4.0);
  Result := 32.0 * Fluid.DynamicViscosity * Pipe.Length * V / Sqr(Pipe.InnerDiameter);
end;

procedure RunCase(const Title: string; const Fluid: TFluidParams;
  const Pipe: TPipeParams; FlowRateM3H: Double);
var
  R: TCalcResult;
begin
  R := CalcPressureDrop(Fluid, Pipe, FlowRateM3H);
  Writeln(Title);
  Writeln(Format('  Velocity  = %.4f m/s', [R.Velocity]));
  Writeln(Format('  Reynolds  = %.1f  (%s)', [R.Reynolds, R.FlowRegime]));
  Writeln(Format('  Lambda    = %.5f', [R.FrictionFactor]));
  Writeln(Format('  dP        = %.2f Pa  (%.3f Pa/m)', [R.PressureDrop, R.SpecificDrop]));

  if R.FlowRegime = 'Laminar' then
  begin
    if Abs(R.PressureDrop - CalcLaminarAnalytic(Fluid, Pipe, FlowRateM3H)) < 1e-6 then
      Writeln('  Check vs Hagen-Poiseuille: PASS')
    else
    begin
      Writeln('  Check vs Hagen-Poiseuille: FAIL');
      ExitCode := 1;
    end;
  end;
  Writeln('');
end;

begin
  try
    RunCase('Case 1: water 20C, D=100mm, L=50m, Q=10 m3/h',
      TFluidParams.Create(1000.0, 0.001),
      TPipeParams.Create(50.0, 0.1, 0.0001), 10.0);

    RunCase('Case 2: oil, D=50mm, L=10m, Q=0.5 m3/h',
      TFluidParams.Create(998.0, 0.05),
      TPipeParams.Create(10.0, 0.05, 0.0001), 0.5);

    if ExitCode = 0 then
      Writeln('ALL CHECKS PASSED');
    Writeln('Press Enter to exit...');
    Readln;
  except
    on E: Exception do
    begin
      Writeln(E.ClassName, ': ', E.Message);
      ExitCode := 1;
    end;
  end;
end.
