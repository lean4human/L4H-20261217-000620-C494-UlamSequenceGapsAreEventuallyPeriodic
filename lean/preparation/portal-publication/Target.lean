import Mathlib

private def hasUniqueUlamSum (a : ℕ → ℕ) (last s : ℕ) : Prop :=
  ∃! ij : ℕ × ℕ, ij.1 < ij.2 ∧ ij.2 ≤ last ∧ a ij.1 + a ij.2 = s

private def isUlamSequence (a : ℕ → ℕ) : Prop :=
  a 0 = 1 ∧ a 1 = 2 ∧
    ∀ last : ℕ, 1 ≤ last →
      a last < a (last + 1) ∧
      hasUniqueUlamSum a last (a (last + 1)) ∧
      ∀ s : ℕ, a last < s → s < a (last + 1) → ¬ hasUniqueUlamSum a last s

def wishpool_target_prop : Prop :=
  ∀ a : ℕ → ℕ, isUlamSequence a →
    let gap (n : ℕ) : ℤ := (a (n + 1) : ℤ) - (a n : ℤ)
    ∃ p : ℕ, 0 < p ∧ ∃ N : ℕ, ∀ n : ℕ, N ≤ n → gap (n + p) = gap n
