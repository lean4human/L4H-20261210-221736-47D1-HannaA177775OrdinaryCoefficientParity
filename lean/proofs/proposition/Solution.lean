-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S1.Recurrence.Parity.DiagonalOrdinaryParity

open PowerSeries
open D5.S1.Recurrence.Invariants.CompositionalIterateCongruence (iterate)
open D5.S1.Recurrence.Parity.DiagonalIterateEven (generating_unique)

-- The upstream modules are from Trureturing commit 5f1bb01d92f79c036c93b564d2a7931573620ef4.
private theorem iterate_agrees_with_upstream (G : PowerSeries ℤ) (m : ℕ) :
    Nat.rec (motive := fun _m => PowerSeries ℤ)
      PowerSeries.X (fun _m F => F.subst G) m = iterate G m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    change (Nat.rec (motive := fun _m => PowerSeries ℤ)
      PowerSeries.X (fun _m F => F.subst G) m).subst G = (iterate G m).subst G
    exact congrArg (fun F : PowerSeries ℤ => F.subst G) ih

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro G h₀ h₁ h₂ hDiagonal n hn
  have hUpstream : ∀ m : ℕ, 2 < m →
      coeff m (iterate G m) = coeff m (iterate G (m - 1)) := by
    intro m hm
    have h := hDiagonal m hm
    change coeff m (Nat.rec (motive := fun _m => PowerSeries ℤ)
      PowerSeries.X (fun _m F => F.subst G) m) =
      coeff m (Nat.rec (motive := fun _m => PowerSeries ℤ)
        PowerSeries.X (fun _m F => F.subst G) (m - 1)) at h
    simpa only [iterate_agrees_with_upstream] using h
  rw [generating_unique G h₀ h₁ h₂ hUpstream]
  exact D5.S1.Recurrence.Parity.DiagonalOrdinaryParity.result n hn
