unit uCore;
{ Calculation core: pressure drop in a straight pipe.
  Pure functions, no UI dependencies - unit-testable. }

interface

type
  TFluidParams = record
    Density: Double;          // kg/m3
    DynamicViscosity: Double; // Pa*s
  end;

  TPipeParams = record
    Length: Double;        // m
    InnerDiameter: Double; // m
    Roughness: Double;     // m (absolute roughness)
  end;

  TCalcResult = record
    Velocity: Double;      // m/s
    Reynolds: Double;
    FrictionFactor: Double;
    PressureDrop: Double;  // Pa
    SpecificDrop: Double;  // Pa/m
    FlowRegime: string;
  end;

function CalcPressureDrop(const Fluid: TFluidParams; const Pipe: TPipeParams;
  FlowRateM3H: Double): TCalcResult;

implementation

uses
  System.SysUtils, System.Math;

function CalcPressureDrop(const Fluid: TFluidParams; const Pipe: TPipeParams;
  FlowRateM3H: Double): TCalcResult;
var
  Area, V, RelRough, Lambda: Double;
begin
  if (Pipe.InnerDiameter <= 0) or (Pipe.Length <= 0) or
     (Fluid.Density <= 0) or (Fluid.DynamicViscosity <= 0) or (FlowRateM3H <= 0) then
    raise Exception.Create('Invalid input: all values must be positive');

  Result := Default(TCalcResult);

  Area := PI * Sqr(Pipe.InnerDiameter) / 4.0;
  V := (FlowRateM3H / 3600.0) / Area;
  Result.Velocity := V;

  Result.Reynolds := Fluid.Density * V * Pipe.InnerDiameter / Fluid.DynamicViscosity;

  RelRough := Pipe.Roughness / Pipe.InnerDiameter;

  if Result.Reynolds < 2300.0 then
  begin
    Lambda := 64.0 / Result.Reynolds;   // laminar
    Result.FlowRegime := 'Laminar';
  end
  else
  begin
    // Altshul-Colebrook approximation for turbulent flow
    Lambda := 0.11 * Power(68.0 / Result.Reynolds + RelRough, 0.25);
    Result.FlowRegime := 'Turbulent';
  end;

  Result.FrictionFactor := Lambda;
  Result.PressureDrop := Lambda * (Pipe.Length / Pipe.InnerDiameter) *
    Fluid.Density * Sqr(V) / 2.0;
  Result.SpecificDrop := Result.PressureDrop / Pipe.Length;
end;

end.

