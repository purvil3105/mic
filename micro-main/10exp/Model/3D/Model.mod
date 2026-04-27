'# MWS Version: Version 2025.0 - Aug 30 2024 - ACIS 34.0.1 -

'# length = mm
'# frequency = GHz
'# time = ns
'# frequency range: fmin = 1 fmax = 6
'# created = '[VERSION]2025.0|34.0.1|20240830[/VERSION]


'@ use template: Antenna - Waveguide_5.cfg

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
'set the units
With Units
    .SetUnit "Length", "mm"
    .SetUnit "Frequency", "GHz"
    .SetUnit "Voltage", "V"
    .SetUnit "Resistance", "Ohm"
    .SetUnit "Inductance", "nH"
    .SetUnit "Temperature",  "degC"
    .SetUnit "Time", "ns"
    .SetUnit "Current", "A"
    .SetUnit "Conductance", "S"
    .SetUnit "Capacitance", "pF"
End With

ThermalSolver.AmbientTemperature "0"

'----------------------------------------------------------------------------

'set the frequency range
Solver.FrequencyRange "1", "6"

'----------------------------------------------------------------------------

Plot.DrawBox True

With Background
     .Type "Normal"
     .Epsilon "1.0"
     .Mu "1.0"
     .XminSpace "0.0"
     .XmaxSpace "0.0"
     .YminSpace "0.0"
     .YmaxSpace "0.0"
     .ZminSpace "0.0"
     .ZmaxSpace "0.0"
End With

With Boundary
     .Xmin "expanded open"
     .Xmax "expanded open"
     .Ymin "expanded open"
     .Ymax "expanded open"
     .Zmin "expanded open"
     .Zmax "expanded open"
     .Xsymmetry "none"
     .Ysymmetry "none"
     .Zsymmetry "none"
End With

' switch on FD-TET setting for accurate farfields

FDSolver.ExtrudeOpenBC "True"

Mesh.FPBAAvoidNonRegUnite "True"
Mesh.ConsiderSpaceForLowerMeshLimit "False"
Mesh.MinimumStepNumber "5"

With MeshSettings
     .SetMeshType "Hex"
     .Set "RatioLimitGeometry", "20"
End With

With MeshSettings
     .SetMeshType "HexTLM"
     .Set "RatioLimitGeometry", "20"
End With

PostProcess1D.ActivateOperation "vswr", "true"
PostProcess1D.ActivateOperation "yz-matrices", "true"

With FarfieldPlot
	.ClearCuts ' lateral=phi, polar=theta
	.AddCut "lateral", "0", "1"
	.AddCut "lateral", "90", "1"
	.AddCut "polar", "90", "1"
End With

'----------------------------------------------------------------------------

With MeshSettings
     .SetMeshType "Hex"
     .Set "Version", 1%
End With

With Mesh
     .MeshType "PBA"
End With

'set the solver type
ChangeSolverType("HF Time Domain")

'----------------------------------------------------------------------------

'@ define material: Alumina (96%) (loss free)

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Material
     .Reset
     .Name "Alumina (96%) (loss free)"
     .Folder ""
     .FrqType "all"
     .Type "Normal"
     .SetMaterialUnit "MHz", "mm"
     .Epsilon "9.4"
     .Mu "1.0"
     .Kappa "0.0"
     .TanD "0.0"
     .TanDFreq "0.0"
     .TanDGiven "False"
     .TanDModel "ConstTanD"
     .KappaM "0.0"
     .TanDM "0.0"
     .TanDMFreq "0.0"
     .TanDMGiven "False"
     .TanDMModel "ConstKappa"
     .DispModelEps "None"
     .DispModelMu "None"
     .DispersiveFittingSchemeEps "General 1st"
     .DispersiveFittingSchemeMu "General 1st"
     .UseGeneralDispersionEps "False"
     .UseGeneralDispersionMu "False"
     .Rho "3800.0"
     .ThermalType "Normal"
     .ThermalConductivity "25"
     .SpecificHeat "880", "J/K/kg"
     .MechanicsType "Isotropic"
     .YoungsModulus "300"
     .PoissonsRatio "0.22"
     .ThermalExpansionRate "7"
     .Colour "0.75", "0.95", "0.85"
     .Wireframe "False"
     .Transparency "0"
     .Create
End With

'@ new component: component1

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
Component.New "component1"

'@ define brick: component1:substrate

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Brick
     .Reset 
     .Name "substrate" 
     .Component "component1" 
     .Material "Alumina (96%) (loss free)" 
     .Xrange "-sl/2", "sl/2" 
     .Yrange "-sw/2", "sw/2" 
     .Zrange "-sh", "0" 
     .Create
End With

'@ activate local coordinates

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
WCS.ActivateWCS "local"

'@ move wcs

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
WCS.MoveWCS "local", "0.0", "0.0", "-sh"

'@ define material: Copper (annealed)

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Material
     .Reset
     .Name "Copper (annealed)"
     .Folder ""
     .FrqType "static"
     .Type "Normal"
     .SetMaterialUnit "Hz", "mm"
     .Epsilon "1"
     .Mu "1.0"
     .Kappa "5.8e+007"
     .TanD "0.0"
     .TanDFreq "0.0"
     .TanDGiven "False"
     .TanDModel "ConstTanD"
     .KappaM "0"
     .TanDM "0.0"
     .TanDMFreq "0.0"
     .TanDMGiven "False"
     .TanDMModel "ConstTanD"
     .DispModelEps "None"
     .DispModelMu "None"
     .DispersiveFittingSchemeEps "Nth Order"
     .DispersiveFittingSchemeMu "Nth Order"
     .UseGeneralDispersionEps "False"
     .UseGeneralDispersionMu "False"
     .FrqType "all"
     .Type "Lossy metal"
     .SetMaterialUnit "GHz", "mm"
     .Mu "1.0"
     .Kappa "5.8e+007"
     .Rho "8930.0"
     .ThermalType "Normal"
     .ThermalConductivity "401.0"
     .SpecificHeat "390", "J/K/kg"
     .MetabolicRate "0"
     .BloodFlow "0"
     .VoxelConvection "0"
     .MechanicsType "Isotropic"
     .YoungsModulus "120"
     .PoissonsRatio "0.33"
     .ThermalExpansionRate "17"
     .Colour "1", "1", "0"
     .Wireframe "False"
     .Reflection "False"
     .Allowoutline "True"
     .Transparentoutline "False"
     .Transparency "0"
     .Create
End With

'@ define brick: component1:ground

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Brick
     .Reset 
     .Name "ground" 
     .Component "component1" 
     .Material "Copper (annealed)" 
     .Xrange "-sl/2", "sl/2" 
     .Yrange "-sw/2", "sw/2" 
     .Zrange "-mt", "0" 
     .Create
End With

'@ set wcs properties

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With WCS
     .SetNormal "0", "0", "1"
     .SetOrigin "0", "0", "-1"
     .SetUVector "1", "0", "0"
End With

'@ move wcs

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
WCS.MoveWCS "local", "0.0", "0.0", "-sh"

'@ activate global coordinates

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
WCS.ActivateWCS "global"

'@ activate local coordinates

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
WCS.ActivateWCS "local"

'@ pick face

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
Pick.PickFaceFromId "component1:substrate", "1"

'@ align wcs with face

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
WCS.AlignWCSWithSelected "Face"

'@ pick face

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
Pick.PickFaceFromId "component1:substrate", "1"

'@ align wcs with face

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
WCS.AlignWCSWithSelected "Face"

'@ define brick: component1:patch

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Brick
     .Reset 
     .Name "patch" 
     .Component "component1" 
     .Material "Copper (annealed)" 
     .Xrange "-pl/2", "pl/2" 
     .Yrange "-pw/2", "pw/2" 
     .Zrange "0", "mt" 
     .Create
End With

'@ move wcs

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
WCS.MoveWCS "local", "pl/2", "0.0", "0.0"

'@ define brick: component1:strip

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Brick
     .Reset 
     .Name "strip" 
     .Component "component1" 
     .Material "Copper (annealed)" 
     .Xrange "0", "ml" 
     .Yrange "-mw/2", "mw/2" 
     .Zrange "0", "mt" 
     .Create
End With

'@ move wcs

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
WCS.MoveWCS "local", "0.0", "mw/2", "0.0"

'@ define brick: component1:solid1

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Brick
     .Reset 
     .Name "solid1" 
     .Component "component1" 
     .Material "Vacuum" 
     .Xrange "-inl", "0" 
     .Yrange "0", "inw" 
     .Zrange "0", "mt" 
     .Create
End With

'@ boolean subtract shapes: component1:patch, component1:solid1

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
Solid.Subtract "component1:patch", "component1:solid1"

'@ move wcs

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
WCS.MoveWCS "local", "0.0", "-mw", "0.0"

'@ define brick: component1:solid1

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Brick
     .Reset 
     .Name "solid1" 
     .Component "component1" 
     .Material "Vacuum" 
     .Xrange "-inl", "0" 
     .Yrange "-inw", "0" 
     .Zrange "0", "mt" 
     .Create
End With

'@ boolean subtract shapes: component1:patch, component1:solid1

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
Solid.Subtract "component1:patch", "component1:solid1"

'@ pick face

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
Pick.PickFaceFromId "component1:strip", "6"

'@ define port:1

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
' Port constructed by macro Solver -> Ports -> Calculate port extension coefficient


With Port
  .Reset
  .PortNumber "1"
  .NumberOfModes "1"
  .AdjustPolarization False
  .PolarizationAngle "0.0"
  .ReferencePlaneDistance "0"
  .TextSize "50"
  .Coordinates "Picks"
  .Orientation "Positive"
  .PortOnBound "True"
  .ClipPickedPortToBound "False"
  .XrangeAdd "0", "0"
  .YrangeAdd "0", "0"
  .ZrangeAdd "0", "0"
  .Shield "PEC"
  .SingleEnded "False"
  .Create
End With

'@ delete port: port1

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
Port.Delete "1"

'@ pick face

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
Pick.PickFaceFromId "component1:strip", "6"

'@ define port:1

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
' Port constructed by macro Solver -> Ports -> Calculate port extension coefficient


With Port
  .Reset
  .PortNumber "1"
  .NumberOfModes "1"
  .AdjustPolarization False
  .PolarizationAngle "0.0"
  .ReferencePlaneDistance "0"
  .TextSize "50"
  .Coordinates "Picks"
  .Orientation "Positive"
  .PortOnBound "True"
  .ClipPickedPortToBound "False"
  .XrangeAdd "0", "0"
  .YrangeAdd "1*5.36", "1*5.36"
  .ZrangeAdd "1", "1*5.36"
  .Shield "PEC"
  .SingleEnded "False"
  .Create
End With

'@ define time domain solver parameters

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
Mesh.SetCreator "High Frequency" 

With Solver 
     .Method "Hexahedral"
     .CalculationType "TD-S"
     .StimulationPort "All"
     .StimulationMode "All"
     .SteadyStateLimit "-40"
     .MeshAdaption "False"
     .AutoNormImpedance "True"
     .NormingImpedance "50"
     .CalculateModesOnly "False"
     .SParaSymmetry "False"
     .StoreTDResultsInCache  "False"
     .RunDiscretizerOnly "False"
     .FullDeembedding "False"
     .SuperimposePLWExcitation "False"
     .UseSensitivityAnalysis "False"
End With

'@ define monitor: e-field (f=2.4)

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Monitor 
     .Reset 
     .Name "e-field (f=2.4)" 
     .Domain "Frequency" 
     .FieldType "Efield" 
     .MonitorValue "2.4" 
     .UseSubvolume "False" 
     .Coordinates "Structure" 
     .SetSubvolume "-13.15", "13.15", "-16.7", "16.7", "-1.035", "5.395" 
     .SetSubvolumeOffset "0.0", "0.0", "0.0", "0.0", "0.0", "0.0" 
     .SetSubvolumeInflateWithOffset "False" 
     .Create 
End With

'@ define monitor: h-field (f=2.4)

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Monitor 
     .Reset 
     .Name "h-field (f=2.4)" 
     .Domain "Frequency" 
     .FieldType "Hfield" 
     .MonitorValue "2.4" 
     .UseSubvolume "False" 
     .Coordinates "Structure" 
     .SetSubvolume "-13.15", "13.15", "-16.7", "16.7", "-1.035", "5.395" 
     .SetSubvolumeOffset "0.0", "0.0", "0.0", "0.0", "0.0", "0.0" 
     .SetSubvolumeInflateWithOffset "False" 
     .Create 
End With

'@ define farfield monitor: farfield (f=2.4)

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Monitor 
     .Reset 
     .Name "farfield (f=2.4)" 
     .Domain "Frequency" 
     .FieldType "Farfield" 
     .MonitorValue "2.4" 
     .ExportFarfieldSource "False" 
     .UseSubvolume "False" 
     .Coordinates "Structure" 
     .SetSubvolume "-13.15", "13.15", "-16.7", "16.7", "-1.035", "5.395" 
     .SetSubvolumeOffset "10", "10", "10", "10", "10", "10" 
     .SetSubvolumeInflateWithOffset "False" 
     .SetSubvolumeOffsetType "FractionOfWavelength" 
     .EnableNearfieldCalculation "True" 
     .Create 
End With

'@ farfield plot options

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With FarfieldPlot 
     .Plottype "Polar" 
     .Vary "angle1" 
     .Theta "90" 
     .Phi "90" 
     .Step "1" 
     .Step2 "1" 
     .SetLockSteps "True" 
     .SetPlotRangeOnly "False" 
     .SetThetaStart "0" 
     .SetThetaEnd "180" 
     .SetPhiStart "0" 
     .SetPhiEnd "360" 
     .SetTheta360 "False" 
     .SymmetricRange "False" 
     .SetTimeDomainFF "False" 
     .SetFrequency "2.4" 
     .SetTime "0" 
     .SetColorByValue "True" 
     .DrawStepLines "False" 
     .DrawIsoLongitudeLatitudeLines "False" 
     .ShowStructure "False" 
     .ShowStructureProfile "False" 
     .SetStructureTransparent "False" 
     .SetFarfieldTransparent "False" 
     .AspectRatio "Free" 
     .ShowGridlines "True" 
     .InvertAxes "False", "False" 
     .SetSpecials "enablepolarextralines" 
     .SetPlotMode "Gain" 
     .Distance "1" 
     .UseFarfieldApproximation "True" 
     .IncludeUnitCellSidewalls "True" 
     .SetScaleLinear "False" 
     .SetLogRange "40" 
     .SetLogNorm "0" 
     .DBUnit "0" 
     .SetMaxReferenceMode "abs" 
     .EnableFixPlotMaximum "False" 
     .SetFixPlotMaximumValue "1.0" 
     .SetInverseAxialRatio "False" 
     .SetAxesType "user" 
     .SetAntennaType "unknown" 
     .Phistart "1.000000e+00", "0.000000e+00", "0.000000e+00" 
     .Thetastart "0.000000e+00", "0.000000e+00", "1.000000e+00" 
     .PolarizationVector "0.000000e+00", "1.000000e+00", "0.000000e+00" 
     .SetCoordinateSystemType "spherical" 
     .SetAutomaticCoordinateSystem "True" 
     .SetPolarizationType "Linear" 
     .SlantAngle 0.000000e+00 
     .Origin "bbox" 
     .Userorigin "0.000000e+00", "0.000000e+00", "0.000000e+00" 
     .SetUserDecouplingPlane "False" 
     .UseDecouplingPlane "False" 
     .DecouplingPlaneAxis "X" 
     .DecouplingPlanePosition "0.000000e+00" 
     .LossyGround "False" 
     .GroundEpsilon "1" 
     .GroundKappa "0" 
     .EnablePhaseCenterCalculation "False" 
     .SetPhaseCenterAngularLimit "3.000000e+01" 
     .SetPhaseCenterComponent "boresight" 
     .SetPhaseCenterPlane "both" 
     .ShowPhaseCenter "True" 
     .ClearCuts 
     .AddCut "lateral", "0", "1"  
     .AddCut "lateral", "90", "1"  
     .AddCut "polar", "90", "1"  

     .StoreSettings
End With

'@ activate global coordinates

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
WCS.ActivateWCS "global"

'@ activate local coordinates

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
WCS.ActivateWCS "local"

'@ move wcs

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
WCS.MoveWCS "local", "-pl/2", "0.0", "0.0"

'@ move wcs

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
WCS.MoveWCS "local", "0.0", "0.0", "30"

'@ transform: translate component1:substrate

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Transform 
     .Reset 
     .Name "component1:substrate" 
     .Vector "0", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .AutoDestination "True" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:substrate

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Transform 
     .Reset 
     .Name "component1:substrate" 
     .Vector "0", "0", "30" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .AutoDestination "True" 
     .Transform "Shape", "Translate" 
End With

'@ define material: Fluid/Air (CHT)

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Material
     .Reset
     .Name "Air (CHT)"
     .Folder "Fluid"
     .FrqType "all"
     .Type "Normal"
     .MaterialUnit "Frequency", "Hz"
     .MaterialUnit "Geometry", "m"
     .MaterialUnit "Time", "s"
     .MaterialUnit "Temperature", "Kelvin"
     .Epsilon "1.00059"
     .Mu "1.0"
     .Sigma "0.0"
     .TanD "0.0"
     .TanDFreq "0.0"
     .TanDGiven "False"
     .TanDModel "ConstSigma"
     .EnableUserConstTanDModelOrderEps "False"
     .ConstTanDModelOrderEps "1"
     .SetElParametricConductivity "False"
     .ReferenceCoordSystem "Global"
     .CoordSystemType "Cartesian"
     .SigmaM "0"
     .TanDM "0.0"
     .TanDMFreq "0.0"
     .TanDMGiven "False"
     .TanDMModel "ConstSigma"
     .EnableUserConstTanDModelOrderMu "False"
     .ConstTanDModelOrderMu "1"
     .SetMagParametricConductivity "False"
     .DispModelEps  "None"
     .DispModelMu "None"
     .DispersiveFittingSchemeEps "Nth Order"
     .MaximalOrderNthModelFitEps "10"
     .ErrorLimitNthModelFitEps "0.1"
     .DispersiveFittingSchemeMu "Nth Order"
     .MaximalOrderNthModelFitMu "10"
     .ErrorLimitNthModelFitMu "0.1"
     .UseGeneralDispersionEps "False"
     .UseGeneralDispersionMu "False"
     .NonlinearMeasurementError "1e-1"
     .NLAnisotropy "False"
     .NLAStackingFactor "1"
     .NLADirectionX "1"
     .NLADirectionY "0"
     .NLADirectionZ "0"
     .Rho "1.204"
     .ThermalType "Normal"
     .ThermalConductivity "0.026"
     .SpecificHeat "1005", "J/K/kg"
     .DynamicViscosity "1.84e-5"
     .Emissivity "0.0"
     .MetabolicRate "0"
     .BloodFlow "0"
     .VoxelConvection "0"
     .MechanicsType "Unused"
     .Colour "0.682353", "0.717647", "1" 
     .Wireframe "False" 
     .Reflection "False" 
     .Allowoutline "True" 
     .Transparentoutline "False" 
     .Transparency "0" 
     .Create
End With

'@ define material: Air

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Material
     .Reset
     .Name "Air"
     .Folder ""
     .FrqType "all"
     .Type "Normal"
     .SetMaterialUnit "Hz", "mm"
     .Epsilon "1.00059"
     .Mu "1.0"
     .Kappa "0"
     .TanD "0.0"
     .TanDFreq "0.0"
     .TanDGiven "False"
     .TanDModel "ConstKappa"
     .KappaM "0"
     .TanDM "0.0"
     .TanDMFreq "0.0"
     .TanDMGiven "False"
     .TanDMModel "ConstKappa"
     .DispModelEps "None"
     .DispModelMu "None"
     .DispersiveFittingSchemeEps "General 1st"
     .DispersiveFittingSchemeMu "General 1st"
     .UseGeneralDispersionEps "False"
     .UseGeneralDispersionMu "False"
     .Rho "1.204"
     .ThermalType "Normal"
     .ThermalConductivity "0.026"
     .SpecificHeat "1005", "J/K/kg"
     .SetActiveMaterial "all"
     .Colour "0.682353", "0.717647", "1"
     .Wireframe "False"
     .Transparency "0"
     .Create
End With

'@ define brick: component1:solid1

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Brick
     .Reset 
     .Name "solid1" 
     .Component "component1" 
     .Material "Air" 
     .Xrange "-sm/2", "sm/2" 
     .Yrange "-sm/2", "sm/2" 
     .Zrange "0", "mt" 
     .Create
End With

'@ define brick: component1:insectsolid1

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Brick
     .Reset 
     .Name "insectsolid1" 
     .Component "component1" 
     .Material "Air" 
     .Xrange "-sm/2+w/2", "sm/2-w/2" 
     .Yrange "-sm/2+w/2", "sm/2-w/2" 
     .Zrange "0", "mt" 
     .Create
End With

'@ define brick: component1:solsolidinsect

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Brick
     .Reset 
     .Name "solsolidinsect" 
     .Component "component1" 
     .Material "Air" 
     .Xrange "-sm/2+w/2", "sm/2-w/2" 
     .Yrange "-sm/2+w/2", "sm/2-w/2" 
     .Zrange "0", "mt" 
     .Create
End With

'@ boolean subtract shapes: component1:solid1, component1:solsolidinsect

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
Solid.Subtract "component1:solid1", "component1:solsolidinsect"

'@ define brick: component1:solid2

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Brick
     .Reset 
     .Name "solid2" 
     .Component "component1" 
     .Material "Air" 
     .Xrange "-sn/2", "sn/2" 
     .Yrange "-sn/2", "sn/2" 
     .Zrange "0", "mt" 
     .Create
End With

'@ define brick: component1:solid2insect

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Brick
     .Reset 
     .Name "solid2insect" 
     .Component "component1" 
     .Material "Air" 
     .Xrange "-sn/2+w/2", "sn/2-w/2" 
     .Yrange "-sn/2+w/2", "sn/2-w/2" 
     .Zrange "0", "mt" 
     .Create
End With

'@ boolean subtract shapes: component1:insectsolid1, component1:solid2insect

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
Solid.Subtract "component1:insectsolid1", "component1:solid2insect"

'@ move wcs

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
WCS.MoveWCS "local", "0.0", "-sn/2+w/2", "0.0"

'@ define brick: component1:solid2insect

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Brick
     .Reset 
     .Name "solid2insect" 
     .Component "component1" 
     .Material "Air" 
     .Xrange "-gap/2", "gap/2" 
     .Yrange "0", "-w/2" 
     .Zrange "0", "mt" 
     .Create
End With

'@ boolean subtract shapes: component1:insectsolid1, component1:solid2insect

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
Solid.Subtract "component1:insectsolid1", "component1:solid2insect"

'@ delete shape: component1:insectsolid1

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
Solid.Delete "component1:insectsolid1"

'@ activate global coordinates

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
WCS.ActivateWCS "global"

'@ align wcs with face

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
Pick.ForceNextPick 
Pick.PickFaceFromId "component1:solid2", "1" 
WCS.AlignWCSWithSelected "Face"

'@ define brick: component1:solid2insect1

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Brick
     .Reset 
     .Name "solid2insect1" 
     .Component "component1" 
     .Material "Air" 
     .Xrange "-sn/2+w/2", "sn/2-w/2" 
     .Yrange "-sn/2+w/2", "sn/2-w/2" 
     .Zrange "-mt", "0" 
     .Create
End With

'@ boolean subtract shapes: component1:solid2, component1:solid2insect1

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
Solid.Subtract "component1:solid2", "component1:solid2insect1"

'@ move wcs

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
WCS.MoveWCS "local", "0.0", "-sn/2+w/2", "0.0"

'@ define brick: component1:solid3

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Brick
     .Reset 
     .Name "solid3" 
     .Component "component1" 
     .Material "Air" 
     .Xrange "-gap/2", "gap/2" 
     .Yrange "-w/2", "0" 
     .Zrange "-mt", "0" 
     .Create
End With

'@ boolean subtract shapes: component1:solid2, component1:solid3

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
Solid.Subtract "component1:solid2", "component1:solid3"

'@ move wcs

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
WCS.MoveWCS "local", "0.0", "sn/2-w/2", "0.0"

'@ move wcs

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
WCS.MoveWCS "local", "0.0", "sm/2-w/2", "0.0"

'@ change material: component1:solid2 to: Copper (annealed)

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
Solid.ChangeMaterial "component1:solid2", "Copper (annealed)"

'@ define brick: component1:solid1intersect

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Brick
     .Reset 
     .Name "solid1intersect" 
     .Component "component1" 
     .Material "Air" 
     .Xrange "-gap/2", "gap/2" 
     .Yrange "0", "w/2" 
     .Zrange "-mt", "0" 
     .Create
End With

'@ boolean subtract shapes: component1:solid1, component1:solid1intersect

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
Solid.Subtract "component1:solid1", "component1:solid1intersect"

'@ change material: component1:solid1 to: Copper (annealed)

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
Solid.ChangeMaterial "component1:solid1", "Copper (annealed)"

'@ transform: translate component1:solid1

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid1" 
     .Vector "0", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .AutoDestination "True" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid2

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2" 
     .Vector "0", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .AutoDestination "True" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid1

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid1" 
     .Vector "sl/4", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .AutoDestination "True" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid2

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2" 
     .Vector "sl/4", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .AutoDestination "True" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid1

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid1" 
     .Vector "-sl/4", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .AutoDestination "True" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid2

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2" 
     .Vector "-sl/4", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .AutoDestination "True" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid1

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid1" 
     .Vector "0", "sl/2", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .AutoDestination "True" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid2

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2" 
     .Vector "0", "sl/2", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .AutoDestination "True" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid1_4

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid1_4" 
     .Vector "sl/4", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .AutoDestination "True" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid2_4

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2_4" 
     .Vector "sl/4", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .AutoDestination "True" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid1_4

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid1_4" 
     .Vector "-sl/4", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .AutoDestination "True" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid2_4

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2_4" 
     .Vector "-sl/4", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .AutoDestination "True" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid1

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid1" 
     .Vector "0", "-sl/2", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .AutoDestination "True" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid2

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2" 
     .Vector "0", "-sl/2", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .AutoDestination "True" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid1_5

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid1_5" 
     .Vector "sl/4", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .AutoDestination "True" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid2_5

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2_5" 
     .Vector "sl/4", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .AutoDestination "True" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid1_5

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid1_5" 
     .Vector "-sl/4", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .AutoDestination "True" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid2_5

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2_5" 
     .Vector "-sl/4", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .AutoDestination "True" 
     .Transform "Shape", "Translate" 
End With

'@ farfield plot options

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With FarfieldPlot 
     .Plottype "Polar" 
     .Vary "angle1" 
     .Theta "90" 
     .Phi "90" 
     .Step "1" 
     .Step2 "1" 
     .SetLockSteps "True" 
     .SetPlotRangeOnly "False" 
     .SetThetaStart "0" 
     .SetThetaEnd "180" 
     .SetPhiStart "0" 
     .SetPhiEnd "360" 
     .SetTheta360 "False" 
     .SymmetricRange "False" 
     .SetTimeDomainFF "False" 
     .SetFrequency "2.4" 
     .SetTime "0" 
     .SetColorByValue "True" 
     .DrawStepLines "False" 
     .DrawIsoLongitudeLatitudeLines "False" 
     .ShowStructure "False" 
     .ShowStructureProfile "False" 
     .SetStructureTransparent "False" 
     .SetFarfieldTransparent "False" 
     .AspectRatio "Free" 
     .ShowGridlines "True" 
     .InvertAxes "False", "False" 
     .SetSpecials "enablepolarextralines" 
     .SetPlotMode "Directivity" 
     .Distance "1" 
     .UseFarfieldApproximation "True" 
     .IncludeUnitCellSidewalls "True" 
     .SetScaleLinear "False" 
     .SetLogRange "40" 
     .SetLogNorm "0" 
     .DBUnit "0" 
     .SetMaxReferenceMode "abs" 
     .EnableFixPlotMaximum "False" 
     .SetFixPlotMaximumValue "1.0" 
     .SetInverseAxialRatio "False" 
     .SetAxesType "user" 
     .SetAntennaType "unknown" 
     .Phistart "1.000000e+00", "0.000000e+00", "0.000000e+00" 
     .Thetastart "0.000000e+00", "0.000000e+00", "1.000000e+00" 
     .PolarizationVector "0.000000e+00", "1.000000e+00", "0.000000e+00" 
     .SetCoordinateSystemType "spherical" 
     .SetAutomaticCoordinateSystem "True" 
     .SetPolarizationType "Linear" 
     .SlantAngle 0.000000e+00 
     .Origin "bbox" 
     .Userorigin "0.000000e+00", "0.000000e+00", "0.000000e+00" 
     .SetUserDecouplingPlane "False" 
     .UseDecouplingPlane "False" 
     .DecouplingPlaneAxis "X" 
     .DecouplingPlanePosition "0.000000e+00" 
     .LossyGround "False" 
     .GroundEpsilon "1" 
     .GroundKappa "0" 
     .EnablePhaseCenterCalculation "False" 
     .SetPhaseCenterAngularLimit "3.000000e+01" 
     .SetPhaseCenterComponent "boresight" 
     .SetPhaseCenterPlane "both" 
     .ShowPhaseCenter "True" 
     .ClearCuts 
     .AddCut "lateral", "0", "1"  
     .AddCut "lateral", "90", "1"  
     .AddCut "polar", "90", "1"  

     .StoreSettings
End With

