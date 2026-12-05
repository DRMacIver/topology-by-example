import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.P5prime. For a proximity `δ` on `X`, the axiom (P5) (split of remote sets) holds
exactly when its reformulation via strong inclusion holds: whenever `A` and `B` are remote, there are sets
`A₁`, `B₁` with `A ≪ A₁`, `B ≪ B₁` and `A₁ ∩ B₁ = ∅`. -/
theorem isProximity_remote_split_iff_strong_split {X : Type u} {δ : Set X → Set X → Prop}
    (hδ : IsProximity δ) :
    (∀ A B : Set X, ¬ δ A B → ∃ C D : Set X, ¬ δ A C ∧ ¬ δ B D ∧ C ∪ D = univ) ↔
      (∀ A B : Set X, ¬ δ A B →
        ∃ A₁ B₁ : Set X, StronglyContained δ A A₁ ∧ StronglyContained δ B B₁ ∧ A₁ ∩ B₁ = ∅) := by
  constructor
  · -- (P5) gives strong splits: the glossary lemma packages the complement trick.
    intro _ A B hAB
    exact (hδ.remote_split_iff_strong A B).1 hAB
  · -- Conversely, take the complements of `A₁` and `B₁`; disjointness becomes covering.
    intro h A B hAB
    obtain ⟨A₁, B₁, hA, hB, hAB'⟩ := h A B hAB
    refine ⟨A₁ᶜ, B₁ᶜ, hA, hB, ?_⟩
    rw [← compl_inter, hAB', compl_empty]

end Engelking
