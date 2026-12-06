import LeanVerify.Correctness
namespace LeanVerify
def jean_dalembert_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (jean_dalembert_aiDisburse jean_dalembert_aiInitReserve 7 200).isSome = true := by decide
example : jean_dalembert_aiDisburse jean_dalembert_aiInitReserve 9 200 = none := by decide
example : jean_dalembert_aiDisburse jean_dalembert_aiInitReserve 7 600 = none := by decide
end LeanVerify
