import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.SI4. For a proximity `δ` on `X`, strong containment is preserved by finite unions:
if `A₁` is strongly contained in `B₁` and `A₂` is strongly contained in `B₂`, then `A₁ ∪ A₂` is strongly
contained in `B₁ ∪ B₂`. -/
theorem stronglyContained_union_of_stronglyContained {X : Type u} {δ : Set X → Set X → Prop}
    (hδ : IsProximity δ) {A₁ A₂ B₁ B₂ : Set X}
    (h₁ : StronglyContained δ A₁ B₁) (h₂ : StronglyContained δ A₂ B₂) :
    StronglyContained δ (A₁ ∪ A₂) (B₁ ∪ B₂) := by
  -- Strong containment says that `A` is remote from the complement of `B`. Both complements
  -- `(B₁ ∪ B₂)ᶜ` lie inside `B₁ᶜ` and inside `B₂ᶜ`, so remoteness from the larger set
  -- transfers down to `(B₁ ∪ B₂)ᶜ`.
  intro h
  have hE₁ : (B₁ ∪ B₂)ᶜ ⊆ B₁ᶜ := Set.compl_subset_compl.2 Set.subset_union_left
  have hE₂ : (B₁ ∪ B₂)ᶜ ⊆ B₂ᶜ := Set.compl_subset_compl.2 Set.subset_union_right
  -- `(A₁ ∪ A₂) δ (B₁ ∪ B₂)ᶜ`, so by (P2) one of the two pieces is close to the complement.
  have hsymm := hδ.symm _ _ h
  rcases (hδ.union_right _ A₁ A₂).1 hsymm with h1 | h2
  · exact h₁ (hδ.mono_right (hδ.symm _ _ h1) hE₁)
  · exact h₂ (hδ.mono_right (hδ.symm _ _ h2) hE₂)

end Engelking
