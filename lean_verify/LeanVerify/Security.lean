import LeanVerify.Invariants
namespace LeanVerify
theorem benjamin_franklin_ai_curve_price_nonzero (supply : Nat) :
    benjamin_franklin_aiCurvePrice supply > 0 := by
  unfold benjamin_franklin_aiCurvePrice benjamin_franklin_aiInitialPrice
  omega

theorem benjamin_franklin_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : benjamin_franklin_aiDisburse st caller amt = none := by
  simp [benjamin_franklin_aiDisburse, hAuth]

theorem benjamin_franklin_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : benjamin_franklin_aiDisburse st caller amt = none := by
  unfold benjamin_franklin_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
