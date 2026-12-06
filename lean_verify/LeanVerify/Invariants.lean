import LeanVerify.Transitions
namespace LeanVerify
def jean_dalembert_aiCurvePrice (supply : Nat) : Nat :=
  jean_dalembert_aiInitialPrice + jean_dalembert_aiSlope * supply
end LeanVerify
