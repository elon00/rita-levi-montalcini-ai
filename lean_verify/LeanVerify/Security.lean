import LeanVerify.Invariants
namespace LeanVerify
theorem rita_levi_montalcini_ai_curve_price_nonzero (supply : Nat) :
    rita_levi_montalcini_aiCurvePrice supply > 0 := by
  unfold rita_levi_montalcini_aiCurvePrice rita_levi_montalcini_aiInitialPrice
  omega

theorem rita_levi_montalcini_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : rita_levi_montalcini_aiDisburse st caller amt = none := by
  simp [rita_levi_montalcini_aiDisburse, hAuth]

theorem rita_levi_montalcini_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : rita_levi_montalcini_aiDisburse st caller amt = none := by
  unfold rita_levi_montalcini_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
