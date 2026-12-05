import LeanVerify.Invariants
namespace LeanVerify
theorem jean_dalembert_ai_curve_price_nonzero (supply : Nat) :
    jean_dalembert_aiCurvePrice supply > 0 := by
  unfold jean_dalembert_aiCurvePrice jean_dalembert_aiInitialPrice
  omega

theorem jean_dalembert_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : jean_dalembert_aiDisburse st caller amt = none := by
  simp [jean_dalembert_aiDisburse, hAuth]

theorem jean_dalembert_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : jean_dalembert_aiDisburse st caller amt = none := by
  unfold jean_dalembert_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
