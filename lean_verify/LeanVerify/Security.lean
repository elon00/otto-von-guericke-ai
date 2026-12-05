import LeanVerify.Invariants
namespace LeanVerify
theorem otto_von_guericke_ai_curve_price_nonzero (supply : Nat) :
    otto_von_guericke_aiCurvePrice supply > 0 := by
  unfold otto_von_guericke_aiCurvePrice otto_von_guericke_aiInitialPrice
  omega

theorem otto_von_guericke_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : otto_von_guericke_aiDisburse st caller amt = none := by
  simp [otto_von_guericke_aiDisburse, hAuth]

theorem otto_von_guericke_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : otto_von_guericke_aiDisburse st caller amt = none := by
  unfold otto_von_guericke_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
