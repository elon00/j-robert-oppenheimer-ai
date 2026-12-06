import LeanVerify.Invariants
namespace LeanVerify
theorem j_robert_oppenheimer_ai_curve_price_nonzero (supply : Nat) :
    j_robert_oppenheimer_aiCurvePrice supply > 0 := by
  unfold j_robert_oppenheimer_aiCurvePrice j_robert_oppenheimer_aiInitialPrice
  omega

theorem j_robert_oppenheimer_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : j_robert_oppenheimer_aiDisburse st caller amt = none := by
  simp [j_robert_oppenheimer_aiDisburse, hAuth]

theorem j_robert_oppenheimer_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : j_robert_oppenheimer_aiDisburse st caller amt = none := by
  unfold j_robert_oppenheimer_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
