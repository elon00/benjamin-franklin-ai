import LeanVerify.Transitions
namespace LeanVerify
def benjamin_franklin_aiCurvePrice (supply : Nat) : Nat :=
  benjamin_franklin_aiInitialPrice + benjamin_franklin_aiSlope * supply
end LeanVerify
