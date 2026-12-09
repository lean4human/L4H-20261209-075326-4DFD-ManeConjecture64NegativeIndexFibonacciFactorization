-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Zeros.NegativeIndexFibonacciFactorization

open Polynomial
open D5.S3.Zeros.NegativeIndexTribonacciAttainmentRefutation (a)

private theorem maneBackward_eq (k m : ℕ) : maneBackward k m = a k m := by
  induction m using Nat.strong_induction_on with
  | h m ih =>
    rw [maneBackward, a]
    by_cases hm : m = 0
    · simp only [if_pos hm]
    by_cases hstep : 0 < k ∧ k ≤ m
    · have hsmall : ¬ (k = 0 ∨ m < k) := by omega
      simp only [if_neg hm, if_pos hstep, if_neg hsmall]
      rw [ih (m - k) (by omega)]
      apply congrArg (fun total : Polynomial ℤ => a k (m - k) - total)
      apply Finset.sum_congr rfl
      intro j _
      have hj := Fin.isLt j
      rw [ih (m - k + (j.val + 1)) (by omega)]
    · have hsmall : k = 0 ∨ m < k := by omega
      simp only [if_neg hm, if_neg hstep, if_pos hsmall]

theorem wishpool_solution : wishpool_target_prop := by
  intro k hk s hs hsk
  rw [maneF, maneBackward_eq]
  exact D5.S3.Zeros.NegativeIndexFibonacciFactorization.result k hk s hs hsk
