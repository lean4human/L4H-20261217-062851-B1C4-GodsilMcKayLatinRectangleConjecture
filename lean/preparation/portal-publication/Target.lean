import Mathlib

open Filter
open scoped Topology

/-- Count Latin rectangles with fixed row, column and symbol labels. -/
noncomputable def latinRectangleCount (k n : ℕ) : ℕ :=
  Nat.card {M : Fin k → Fin n → Fin n //
    (∀ i : Fin k, Function.Injective (M i)) ∧
    (∀ j : Fin n, Function.Injective (fun i : Fin k ↦ M i j))}

/-- The comparison expression in equation (3) of Godsil and McKay. -/
noncomputable def godsilMcKayLatinRectangleEstimate (k n : ℕ) : ℝ :=
  (n.factorial : ℝ) ^ k *
    ((n.descFactorial k : ℝ) / (n : ℝ) ^ k) ^ n *
    Real.rpow (1 - (k : ℝ) / (n : ℝ)) (-(n : ℝ) / 2) *
    Real.exp (-(k : ℝ) / 2)

/-- The conjectured multiplicative asymptotic under the fixed power bound. -/
def wishpool_target_prop : Prop :=
  ∀ (δ : ℝ), 0 < δ →
    ∀ k : ℕ → ℕ,
      (∃ C : ℝ, 0 < C ∧
        ∀ᶠ n in atTop, (k n : ℝ) ≤ C * Real.rpow (n : ℝ) (1 - δ)) →
      Tendsto
        (fun n : ℕ ↦ (latinRectangleCount (k n) n : ℝ) /
          godsilMcKayLatinRectangleEstimate (k n) n)
        atTop (𝓝 (1 : ℝ))
