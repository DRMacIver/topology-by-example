import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

/-- Engelking 1.1.D.B1-B2 (B1): in a base, any point lying in the intersection of two members
has a member of the base containing it and contained in that intersection. -/
theorem IsBase.exists_mem_subset_inter {X : Type*} [TopologicalSpace X] {B : Set (Set X)}
    (hB : IsBase B) {U₁ U₂ : Set X} (h₁ : U₁ ∈ B) (h₂ : U₂ ∈ B) {x : X} (hx : x ∈ U₁ ∩ U₂) :
    ∃ U ∈ B, x ∈ U ∧ U ⊆ U₁ ∩ U₂ := by
  -- `U₁ ∩ U₂` is open, so it is a union of members of `B`; one of them contains `x`.
  unfold IsBase at hB
  obtain ⟨hopen, h⟩ := hB
  have hV : IsOpen (U₁ ∩ U₂) := (hopen U₁ h₁).inter (hopen U₂ h₂)
  obtain ⟨A, hAB, heq⟩ := h (U₁ ∩ U₂) hV ⟨x, hx⟩
  have hxA : x ∈ ⋃₀ A := by rw [← heq]; exact hx
  obtain ⟨U, hUA, hxU⟩ := hxA
  refine ⟨U, hAB hUA, hxU, ?_⟩
  rw [heq]
  exact subset_sUnion_of_mem hUA

/-- Engelking 1.1.D.B1-B2 (B2): every point of the space lies in some member of a base. -/
theorem IsBase.exists_mem_contains {X : Type*} [TopologicalSpace X] {B : Set (Set X)}
    (hB : IsBase B) (x : X) : ∃ U ∈ B, x ∈ U := by
  -- The whole space is open, so it is a union of members of `B`; one of them contains `x`.
  unfold IsBase at hB
  obtain ⟨hopen, h⟩ := hB
  obtain ⟨A, hAB, heq⟩ := h univ isOpen_univ ⟨x, mem_univ x⟩
  have hxA : x ∈ ⋃₀ A := by rw [← heq]; exact mem_univ x
  obtain ⟨U, hUA, hxU⟩ := hxA
  exact ⟨U, hAB hUA, hxU⟩

end Engelking
