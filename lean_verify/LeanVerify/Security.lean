import LeanVerify.Invariants
namespace LeanVerify
theorem fran_ois_jacob_ai_curve_price_nonzero (supply : Nat) :
    fran_ois_jacob_aiCurvePrice supply > 0 := by
  unfold fran_ois_jacob_aiCurvePrice fran_ois_jacob_aiInitialPrice
  omega

theorem fran_ois_jacob_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : fran_ois_jacob_aiDisburse st caller amt = none := by
  simp [fran_ois_jacob_aiDisburse, hAuth]

theorem fran_ois_jacob_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : fran_ois_jacob_aiDisburse st caller amt = none := by
  unfold fran_ois_jacob_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
