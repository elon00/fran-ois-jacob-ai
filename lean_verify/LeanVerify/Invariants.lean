import LeanVerify.Transitions
namespace LeanVerify
def fran_ois_jacob_aiCurvePrice (supply : Nat) : Nat :=
  fran_ois_jacob_aiInitialPrice + fran_ois_jacob_aiSlope * supply
end LeanVerify
