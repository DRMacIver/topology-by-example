import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- Chains can be enlarged: a chain in a subfamily is a chain in the family. -/
private theorem isChainFromTo_mono' {X : Type u} {𝒜 𝒟 : Set (Set X)} {P Q : Set X} (h : 𝒟 ⊆ 𝒜)
    (hc : IsChainFromTo 𝒟 P Q) : IsChainFromTo 𝒜 P Q := by
  obtain ⟨l, hl, hh, hlast, hch⟩ := hc
  exact ⟨l, fun C hC => h (hl C hC), hh, hlast, hch⟩

/-- Two chains joined through an overlap give a chain. -/
private theorem isChainFromTo_trans' {X : Type u} {𝒜 : Set (Set X)} {P A B Q : Set X}
    (h₁ : IsChainFromTo 𝒜 P A) (h₂ : IsChainFromTo 𝒜 B Q) (hAB : (A ∩ B).Nonempty) :
    IsChainFromTo 𝒜 P Q := by
  obtain ⟨l₁, hl₁, hh₁, hlast₁, hch₁⟩ := h₁
  obtain ⟨l₂, hl₂, hh₂, hlast₂, hch₂⟩ := h₂
  have hne₁ : l₁ ≠ [] := by rintro rfl; simp at hh₁
  have hne₂ : l₂ ≠ [] := by rintro rfl; simp at hh₂
  refine ⟨l₁ ++ l₂, ?_, ?_, ?_, ?_⟩
  · intro C hC
    rcases List.mem_append.1 hC with h | h
    · exact hl₁ C h
    · exact hl₂ C h
  · rw [List.head?_append_of_ne_nil _ hne₁, hh₁]
  · rw [List.getLast?_append_of_ne_nil _ hne₂, hlast₂]
  · refine hch₁.append hch₂ ?_
    intro x hx y hy
    rw [hlast₁] at hx
    rw [hh₂] at hy
    simp only [Option.mem_def, Option.some.injEq] at hx hy
    subst hx hy
    exact hAB

/-- For a chain of connected subfamilies, the union is a connected subfamily of `𝒜`. -/
private theorem sUnion_chain_connected {X : Type u} {𝒜 : Set (Set X)} (c : Set (Set (Set X)))
    (hc : c ⊆ {𝒟 : Set (Set X) | 𝒟 ⊆ 𝒜 ∧ IsConnectedFamily 𝒟})
    (hch : IsChain (· ⊆ ·) c) :
    (⋃₀ c) ⊆ 𝒜 ∧ IsConnectedFamily (⋃₀ c) := by
  refine ⟨?_, ?_⟩
  · intro C hC
    obtain ⟨𝒟, h𝒟, hC𝒟⟩ := Set.mem_sUnion.1 hC
    have e : 𝒟 ⊆ 𝒜 ∧ IsConnectedFamily 𝒟 := hc h𝒟
    exact e.1 hC𝒟
  · intro A hA B hB
    obtain ⟨𝒟₁, h₁, hA₁⟩ := Set.mem_sUnion.1 hA
    obtain ⟨𝒟₂, h₂, hB₂⟩ := Set.mem_sUnion.1 hB
    have e₁ : 𝒟₁ ⊆ 𝒜 ∧ IsConnectedFamily 𝒟₁ := hc h₁
    have e₂ : 𝒟₂ ⊆ 𝒜 ∧ IsConnectedFamily 𝒟₂ := hc h₂
    rcases hch.total h₁ h₂ with h | h
    · exact isChainFromTo_mono' (subset_sUnion_of_mem h₂)
        (e₂.2 A (h hA₁) B hB₂)
    · exact isChainFromTo_mono' (subset_sUnion_of_mem h₁)
        (e₁.2 A hA₁ B (h hB₂))

/-- Engelking 5.3.8. Every family `𝒜` of sets is the union of its components: the union of all
components of `𝒜` (as a family of sets) is `𝒜` itself. -/
theorem sUnion_components_eq_self {X : Type u} (𝒜 : Set (Set X)) :
    ⋃₀ {𝒞 : Set (Set X) | IsComponentOf 𝒜 𝒞} = 𝒜 := by
  apply Set.Subset.antisymm
  · intro A hA
    obtain ⟨𝒞, h𝒞, hA𝒞⟩ := Set.mem_sUnion.1 hA
    have h : IsComponentOf 𝒜 𝒞 := h𝒞
    exact h.1 hA𝒞
  · intro A hA
    obtain ⟨m, hxm, hmax⟩ := zorn_subset_nonempty
      {𝒟 : Set (Set X) | 𝒟 ⊆ 𝒜 ∧ IsConnectedFamily 𝒟}
      (fun c hc hch _ => by
        obtain ⟨hS₁, hS₂⟩ := sUnion_chain_connected c hc hch
        exact ⟨⋃₀ c, ⟨hS₁, hS₂⟩, fun s hs => subset_sUnion_of_mem hs⟩)
      {A}
      (by
        refine ⟨singleton_subset_iff.2 hA, ?_⟩
        intro P hP Q hQ
        rw [Set.mem_singleton_iff.1 hP, Set.mem_singleton_iff.1 hQ]
        exact isChainFromTo_self (Set.mem_singleton A))
    have hcomp : IsComponentOf 𝒜 m :=
      ⟨hmax.1.1, hmax.1.2, fun 𝒟 h1 h2 h3 =>
        Set.Subset.antisymm (hmax.2 (show 𝒟 ∈ {𝒟 : Set (Set X) | 𝒟 ⊆ 𝒜 ∧ IsConnectedFamily 𝒟} from
          ⟨h1, h2⟩) h3) h3⟩
    exact Set.mem_sUnion.2 ⟨m, hcomp, hxm (Set.mem_singleton A)⟩

/-- Engelking 5.3.8. Distinct components of a family `𝒜` are disjoint: if `𝒜₁` and `𝒜₂` are distinct
components of `𝒜`, then the unions of their members have empty intersection. -/
theorem sUnion_inter_sUnion_eq_empty_of_isComponentOf_ne {X : Type u} {𝒜 𝒜₁ 𝒜₂ : Set (Set X)}
    (h₁ : IsComponentOf 𝒜 𝒜₁) (h₂ : IsComponentOf 𝒜 𝒜₂) (hne : 𝒜₁ ≠ 𝒜₂) :
    (⋃₀ 𝒜₁) ∩ (⋃₀ 𝒜₂) = ∅ := by
  rw [Set.eq_empty_iff_forall_notMem]
  rintro x ⟨hx1, hx2⟩
  obtain ⟨A, hA, hxA⟩ := Set.mem_sUnion.1 hx1
  obtain ⟨B, hB, hxB⟩ := Set.mem_sUnion.1 hx2
  have hAB : (A ∩ B).Nonempty := ⟨x, hxA, hxB⟩
  have hBA : (B ∩ A).Nonempty := by rw [Set.inter_comm]; exact hAB
  have hsub : 𝒜₁ ∪ 𝒜₂ ⊆ 𝒜 := Set.union_subset h₁.1 h₂.1
  have hconn : IsConnectedFamily (𝒜₁ ∪ 𝒜₂) := by
    have c₁ : IsConnectedFamily 𝒜₁ := h₁.2.1
    have c₂ : IsConnectedFamily 𝒜₂ := h₂.2.1
    have up₁ : ∀ {P Q : Set X}, IsChainFromTo 𝒜₁ P Q → IsChainFromTo (𝒜₁ ∪ 𝒜₂) P Q :=
      fun h => isChainFromTo_mono' Set.subset_union_left h
    have up₂ : ∀ {P Q : Set X}, IsChainFromTo 𝒜₂ P Q → IsChainFromTo (𝒜₁ ∪ 𝒜₂) P Q :=
      fun h => isChainFromTo_mono' Set.subset_union_right h
    intro P hP Q hQ
    rcases (Set.mem_union P 𝒜₁ 𝒜₂).1 hP with hP | hP <;>
      rcases (Set.mem_union Q 𝒜₁ 𝒜₂).1 hQ with hQ | hQ
    · exact up₁ (c₁ P hP Q hQ)
    · exact isChainFromTo_trans' (up₁ (c₁ P hP A hA)) (up₂ (c₂ B hB Q hQ)) hAB
    · exact isChainFromTo_trans' (up₂ (c₂ P hP B hB)) (up₁ (c₁ A hA Q hQ)) hBA
    · exact up₂ (c₂ P hP Q hQ)
  have m₁ : 𝒜₁ ∪ 𝒜₂ = 𝒜₁ :=
    h₁.2.2 (𝒜₁ ∪ 𝒜₂) hsub hconn Set.subset_union_left
  have m₂ : 𝒜₁ ∪ 𝒜₂ = 𝒜₂ :=
    h₂.2.2 (𝒜₁ ∪ 𝒜₂) hsub hconn Set.subset_union_right
  exact hne (m₁.symm.trans m₂)

end Engelking
