import Mathlib

def wishpool_target_prop : Prop :=
  ∀ G : PowerSeries ℤ,
    PowerSeries.constantCoeff G = 0 →
    PowerSeries.coeff 1 G = 1 →
    PowerSeries.coeff 2 G = 1 →
    (let iterated : ℕ → PowerSeries ℤ :=
       Nat.rec (motive := fun _m => PowerSeries ℤ)
         PowerSeries.X (fun _m F => F.subst G)
     ∀ n : ℕ, 2 < n →
       PowerSeries.coeff n (iterated n) = PowerSeries.coeff n (iterated (n - 1))) →
    ∀ n : ℕ, 1 ≤ n →
      (Odd (PowerSeries.coeff n G) ↔ ∃ k : ℕ, n = 2 ^ k)
