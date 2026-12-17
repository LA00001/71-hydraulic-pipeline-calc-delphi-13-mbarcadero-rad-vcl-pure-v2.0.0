object FormMain: TFormMain
  Left = 0
  Top = 0
  Caption = 'HydraulicCalc - Hydraulic Pipeline Calculation'
  ClientHeight = 560
  ClientWidth = 780
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object lblTitle: TLabel
    Left = 24
    Top = 16
    Width = 420
    Height = 15
    Caption = 'Гидравлический расчёт трубопровода (Дарси-Вейсбах / Альтшуль)'
  end
  object lblFlow: TLabel
    Left = 24
    Top = 60
    Width = 130
    Height = 15
    Caption = 'Расход Q, м3/ч'
  end
  object edFlow: TEdit
    Left = 24
    Top = 81
    Width = 130
    Height = 23
    Text = '10'
  end
  object lblDiam: TLabel
    Left = 24
    Top = 116
    Width = 130
    Height = 15
    Caption = 'Внутр. диаметр, мм'
  end
  object edDiam: TEdit
    Left = 24
    Top = 137
    Width = 130
    Height = 23
    Text = '100'
  end
  object lblLength: TLabel
    Left = 24
    Top = 172
    Width = 130
    Height = 15
    Caption = 'Длина участка, м'
  end
  object edLength: TEdit
    Left = 24
    Top = 193
    Width = 130
    Height = 23
    Text = '50'
  end
  object lblRough: TLabel
    Left = 24
    Top = 228
    Width = 130
    Height = 15
    Caption = 'Шероховатость, мм'
  end
  object edRough: TEdit
    Left = 24
    Top = 249
    Width = 130
    Height = 23
    Text = '0.1'
  end
  object lblDensity: TLabel
    Left = 24
    Top = 284
    Width = 130
    Height = 15
    Caption = 'Плотность, кг/м3'
  end
  object edDensity: TEdit
    Left = 24
    Top = 305
    Width = 130
    Height = 23
    Text = '1000'
  end
  object lblViscosity: TLabel
    Left = 24
    Top = 340
    Width = 130
    Height = 15
    Caption = 'Вязкость, Па*с'
  end
  object edViscosity: TEdit
    Left = 24
    Top = 361
    Width = 130
    Height = 23
    Text = '0.001'
  end
  object btnCalc: TButton
    Left = 24
    Top = 410
    Width = 130
    Height = 33
    Caption = 'Рассчитать'
    Default = True
    TabOrder = 0
    OnClick = btnCalcClick
  end
  object btnExport: TButton
    Left = 164
    Top = 410
    Width = 130
    Height = 33
    Caption = 'Сохранить CSV'
    TabOrder = 1
    OnClick = btnExportClick
  end
  object memResult: TMemo
    Left = 320
    Top = 60
    Width = 436
    Height = 460
    Anchors = [akLeft, akTop, akRight, akBottom]
    ReadOnly = True
    ScrollBars = ssVertical
    TabOrder = 2
  end
  object sdExport: TSaveDialog
    DefaultExt = 'csv'
    Filter = 'CSV files (*.csv)|*.csv'
    Left = 700
    Top = 16
  end
end
