-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Residue.IterateExponentialParity

open PowerSeries
open D5.S1.Recurrence.Residue.IntegralEGFComposition (eCoeff)
open D5.S1.Recurrence.Residue.QuarticEGFFixedPoint (iterateComp eCoeff_encode)
open D5.S1.Recurrence.Residue.IterateExponentialParity
  (aK AK A_equation fixed_unique parity_iterate_three)

theorem wishpool_solution : wishpool_target_prop := by
  intro A a hzero hfixed hcoeff n hn
  change A = X * (exp ℚ).subst (iterateComp A 3) at hfixed
  have hseries : A = AK 3 :=
    fixed_unique 3 hzero (A_equation 3).1 hfixed (A_equation 3).2
  have hcast : (a n : ℚ) = (aK 3 n : ℚ) := by
    rw [hcoeff n hn, hseries]
    change eCoeff (AK 3) n = (aK 3 n : ℚ)
    exact eCoeff_encode (fun k => (aK 3 k : ℚ)) n
  have hterm : a n = aK 3 n := by exact_mod_cast hcast
  rw [hterm]
  exact parity_iterate_three n hn
