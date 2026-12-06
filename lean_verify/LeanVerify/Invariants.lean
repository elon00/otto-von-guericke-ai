import LeanVerify.Transitions
namespace LeanVerify
def otto_von_guericke_aiCurvePrice (supply : Nat) : Nat :=
  otto_von_guericke_aiInitialPrice + otto_von_guericke_aiSlope * supply
end LeanVerify
