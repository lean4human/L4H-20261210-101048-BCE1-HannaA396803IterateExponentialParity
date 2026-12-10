import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (A : PowerSeries ℚ) (a : ℕ → ℕ),
    PowerSeries.constantCoeff A = 0 →
    A = PowerSeries.X *
      (PowerSeries.exp ℚ).subst (A.subst (A.subst (A.subst PowerSeries.X))) →
    (∀ n : ℕ, 1 ≤ n → (a n : ℚ) = (n.factorial : ℚ) * PowerSeries.coeff n A) →
    ∀ n : ℕ, 1 ≤ n → (Odd (a n) ↔ Odd n)
