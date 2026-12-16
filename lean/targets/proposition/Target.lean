import Mathlib

def wishpool_target_prop : Prop :=
  ∃ α : ℝ, ∀ k : ℕ, 2 ≤ k →
    ∃ n₀ : ℕ, ∀ n : ℕ, n₀ < n →
      ∀ m : ℕ, n < m → m < n ^ k →
        ∃ t : ℕ, 0 < t ∧ (t : ℝ) < Real.rpow (Real.log (n : ℝ)) α ∧
          ∃ d : ℕ, n < d ∧ d < 2 * n ∧ d ∣ m + t
