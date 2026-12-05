import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_1.I6_1_8
open Set Topology
namespace Engelking

universe u v

/-- If `C s₀` lies in the first of two separated sets covering the union, then so does every
`C s`, and hence the second set is empty. -/
private theorem empty_right_of_subset_left {X : Type u} [TopologicalSpace X] {S : Type v}
    {C : S → Set X} (hC : ∀ s : S, IsPreconnected (C s)) {s₀ : S}
    (hs : ∀ s : S, ¬ AreSeparated (C s₀) (C s)) {X₁ X₂ : Set X} (hsep : AreSeparated X₁ X₂)
    (hcov : (⋃ s : S, C s) = X₁ ∪ X₂) (h0 : C s₀ ⊆ X₁) : X₂ = ∅ := by
  -- Each `C s` is a connected set covered by `X₁ ∪ X₂`, so it lies in one of the two sets.
  -- If it lay in `X₂`, it would be separated from `C s₀ ⊆ X₁`, which is excluded.
  have hall : ∀ s : S, C s ⊆ X₁ := by
    intro s
    have hcover : C s ⊆ X₁ ∪ X₂ := by
      rw [← hcov]
      exact subset_iUnion C s
    rcases subset_of_isPreconnected_of_areSeparated (hC s) hsep hcover with h1 | h2
    · exact h1
    · -- `C s₀ ⊆ X₁` and `C s ⊆ X₂` would make `C s₀` and `C s` separated.
      have hsep₀ : AreSeparated (C s₀) (C s) := by
        constructor
        · apply Set.eq_empty_of_subset_empty
          intro x hx
          have h1 : x ∈ X₁ ∩ closure X₂ := ⟨h0 hx.1, closure_mono h2 hx.2⟩
          rw [hsep.1] at h1
          exact h1
        · apply Set.eq_empty_of_subset_empty
          intro x hx
          have h1 : x ∈ closure X₁ ∩ X₂ := ⟨closure_mono h0 hx.1, h2 hx.2⟩
          rw [hsep.2] at h1
          exact h1
      exact (hs s hsep₀).elim
  -- Hence `X₂ ⊆ ⋃ C s ⊆ X₁`, and `X₁` misses the closure of `X₂`, forcing `X₂` to be empty.
  have hsub : X₂ ⊆ X₁ := by
    intro x hx
    have hx' : x ∈ ⋃ s : S, C s := by
      rw [hcov]
      exact Or.inr hx
    obtain ⟨s, hs'⟩ := mem_iUnion.1 hx'
    exact hall s hs'
  apply Set.eq_empty_iff_forall_notMem.2
  intro x hx
  have hmem : x ∈ X₁ ∩ closure X₂ := ⟨hsub hx, subset_closure hx⟩
  rw [hsep.1] at hmem
  exact notMem_empty x hmem

/-- Engelking 6.1.9. Let a family of connected subspaces of a space be given. If some member of the
family is not separated from any member of the family, then the union of the family is connected. -/
theorem isPreconnected_iUnion_of_exists_not_areSeparated {X : Type u} [TopologicalSpace X] {S : Type v}
    (C : S → Set X) (hC : ∀ s : S, IsPreconnected (C s))
    (h : ∃ s₀ : S, ∀ s : S, ¬ AreSeparated (C s₀) (C s)) :
    IsPreconnected (⋃ s : S, C s) := by
  obtain ⟨s₀, hs⟩ := h
  rw [isPreconnected_iff_of_areSeparated_union]
  intro X₁ X₂ hsep hcov
  have hcover : C s₀ ⊆ X₁ ∪ X₂ := by
    rw [← hcov]
    exact subset_iUnion C s₀
  -- The connected set `C s₀` lies in one of the two separated sets; treat both cases symmetrically.
  rcases subset_of_isPreconnected_of_areSeparated (hC s₀) hsep hcover with h0 | h0
  · exact Or.inr (empty_right_of_subset_left hC hs hsep hcov h0)
  · have hsep' : AreSeparated X₂ X₁ :=
      ⟨by rw [inter_comm]; exact hsep.2, by rw [inter_comm]; exact hsep.1⟩
    refine Or.inl (empty_right_of_subset_left hC hs hsep' ?_ h0)
    rw [hcov, union_comm]

end Engelking
