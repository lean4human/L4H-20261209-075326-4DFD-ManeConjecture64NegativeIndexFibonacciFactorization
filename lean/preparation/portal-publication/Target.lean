import Mathlib

open Polynomial

/-- The backward sequence for Mane's recurrence, indexed by `m = 1 - n`. -/
noncomputable def maneBackward (k m : ℕ) : Polynomial ℤ :=
  if m = 0 then 1
  else if 0 < k ∧ k ≤ m then
    maneBackward k (m - k) -
      ∑ j : Fin (k - 1), X ^ (k - (j.val + 1)) * maneBackward k (m - k + (j.val + 1))
  else 0
termination_by m
decreasing_by
  · omega
  · have hj := Fin.isLt j
    omega

/-- Mane's polynomial at index `n ≤ 1` for `k ≥ 2`. -/
noncomputable def maneF (k : ℕ) (n : ℤ) : Polynomial ℤ :=
  maneBackward k (1 - n).toNat

/-- Mane, arXiv:2507.11596v4, Conjecture 6.4, equation (6.4). -/
def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 2 ≤ k → ∀ s : ℕ, 2 ≤ s → s ≤ k + 1 →
    maneF k (-((s * k : ℕ) : ℤ)) =
      -X * (X ^ k + 1) ^ (s - 2) * (X ^ k + C (s : ℤ))
