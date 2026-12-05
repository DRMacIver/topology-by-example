import Engelking.Glossary.Ch4

open Set Topology

namespace Engelking

universe u

/-- Helper: the distance from `x` to `A` is at most `ρ x y` plus the distance from `y` to `A`,
for nonempty `A`. The infimum on the left is below `ρ x a ≤ ρ x y + ρ y a` for every `a ∈ A`. -/
private theorem distPtSet_le_add_of_nonempty {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ)
    (x y : X) {A : Set X} (hA : A.Nonempty) :
    distPtSet ρ x A ≤ ρ x y + distPtSet ρ y A := by
  have hnn : ∀ a b : X, 0 ≤ ρ a b := hρ.1.2.1
  have hbdd : ∀ (p : X), BddBelow (ρ p '' A) := fun p =>
    ⟨0, by rintro _ ⟨a, _, rfl⟩; exact hnn p a⟩
  simp only [distPtSet, hA, ↓reduceIte]
  have key : sInf (ρ x '' A) - ρ x y ≤ sInf (ρ y '' A) := by
    apply le_csInf (hA.image _)
    rintro _ ⟨a, ha, rfl⟩
    have h1 : sInf (ρ x '' A) ≤ ρ x a := csInf_le (hbdd x) ⟨a, ha, rfl⟩
    have h2 : ρ x a ≤ ρ x y + ρ y a := hρ.1.2.2.2 x y a
    linarith
  linarith

/-- Engelking 4.1.9. In a metric space, the distance from a point to a set is a 1-Lipschitz
function of the point: for points `x, y` and a set `A`, the difference of the distances from `x`
and from `y` to `A` is at most the distance from `x` to `y`. -/
theorem abs_distPtSet_sub_distPtSet_le_of_isMetric {X : Type u}
    (ρ : X → X → ℝ) (hρ : IsMetric ρ) (x y : X) (A : Set X) :
    |distPtSet ρ x A - distPtSet ρ y A| ≤ ρ x y := by
  rcases A.eq_empty_or_nonempty with rfl | hA
  · have h0 : 0 ≤ ρ x y := hρ.1.2.1 x y
    simp only [distPtSet, Set.not_nonempty_empty, ite_false, sub_self, abs_zero]
    exact h0
  · have hsymm : ρ y x = ρ x y := (hρ.1.2.2.1 y x)
    rw [abs_sub_le_iff]
    constructor
    · linarith [distPtSet_le_add_of_nonempty ρ hρ x y hA]
    · linarith [distPtSet_le_add_of_nonempty ρ hρ y x hA]

end Engelking
