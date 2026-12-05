import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_1.I6_1_7
import Engelking.Ch2.S2_1.I2_1_D_separated_sets_facts
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.8. If a subspace `C` is connected and lies in the union of two separated sets
`X₁` and `X₂`, then `C` lies in one of them. -/
theorem subset_of_isPreconnected_of_areSeparated {X : Type u} [TopologicalSpace X]
    {C X₁ X₂ : Set X} (hC : IsPreconnected C) (hsep : AreSeparated X₁ X₂)
    (hcover : C ⊆ X₁ ∪ X₂) : C ⊆ X₁ ∨ C ⊆ X₂ := by
  -- The traces `C ∩ X₁` and `C ∩ X₂` are separated and cover `C`, so by 6.1.7 one is empty.
  have hsep' : AreSeparated (C ∩ X₁) (C ∩ X₂) :=
    hsep.mono (fun x hx => hx.2) (fun x hx => hx.2)
  have hcov : C = (C ∩ X₁) ∪ (C ∩ X₂) := by
    ext x
    constructor
    · intro hx
      rcases hcover hx with h | h
      · exact Or.inl ⟨hx, h⟩
      · exact Or.inr ⟨hx, h⟩
    · rintro (h | h)
      · exact h.1
      · exact h.1
  rcases (isPreconnected_iff_of_areSeparated_union C).mp hC (C ∩ X₁) (C ∩ X₂) hsep' hcov with e | e
  · -- `C ∩ X₁` is empty, so `C ⊆ X₂`.
    right
    intro x hx
    rcases hcover hx with h | h
    · have hm : x ∈ C ∩ X₁ := ⟨hx, h⟩
      rw [e] at hm
      exact (notMem_empty x hm).elim
    · exact h
  · -- `C ∩ X₂` is empty, so `C ⊆ X₁`.
    left
    intro x hx
    rcases hcover hx with h | h
    · exact h
    · have hm : x ∈ C ∩ X₂ := ⟨hx, h⟩
      rw [e] at hm
      exact (notMem_empty x hm).elim

end Engelking
