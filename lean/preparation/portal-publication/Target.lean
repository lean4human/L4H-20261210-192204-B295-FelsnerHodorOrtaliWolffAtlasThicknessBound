import Mathlib

/-- The rank coordinates represent a finite poset in a product of linear orders.
A plane atlas must cover all points by tightness in the weak product order. -/
def wishpool_target_prop : Prop :=
  ∃ F : ℕ → ℕ,
    ∀ (d : ℕ) (P L : Type) [Fintype P] [LinearOrder L]
      (rank : Fin d → P → L),
      Function.Injective (fun x i => rank i x) →
      ∃ k : ℕ, k ≤ F d ∧
        ∃ charts : Fin k → P → ℝ × ℝ,
          (∀ j, Function.Injective (charts j)) ∧
          ∀ x, ∃ j, ∀ y,
            (∀ i, rank i x ≤ rank i y) ↔
              (charts j x).1 ≤ (charts j y).1 ∧
                (charts j x).2 ≤ (charts j y).2
