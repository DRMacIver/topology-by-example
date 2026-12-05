import Engelking.Glossary.Ch3

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.1.D.base-cover-criterion. Every open cover of a space has a refinement made of
members of any fixed base: keep the base members that lie inside some member of the cover. -/
theorem exists_base_refinement_of_isOpenCover {X : Type u} [TopologicalSpace X]
    {B : Set (Set X)} (hB : IsBase B) {S : Type*} {A : S → Set X} (hA : IsOpenCover A) :
    ∃ 𝓑 : Set (Set X), 𝓑 ⊆ B ∧ IsCoverSet 𝓑 ∧ ∀ V ∈ 𝓑, ∃ s, V ⊆ A s := by
  obtain ⟨hcov, hopen⟩ := hA
  refine ⟨{V | V ∈ B ∧ ∃ s, V ⊆ A s}, fun V hV => hV.1, ?_, fun V hV => hV.2⟩
  show ⋃₀ {V | V ∈ B ∧ ∃ s, V ⊆ A s} = univ
  refine eq_univ_of_forall fun x => ?_
  have hx : x ∈ ⋃ s, A s := by
    rw [hcov]
    exact mem_univ x
  obtain ⟨s, hs⟩ := mem_iUnion.1 hx
  obtain ⟨U, hUB, hxU, hUs⟩ := (isBase_iff_forall_isNbhd.1 hB).2 x (A s) ⟨hopen s, hs⟩
  exact mem_sUnion.2 ⟨U, ⟨hUB, s, hUs⟩, hxU⟩

/-- Engelking 3.1.D.base-cover-criterion (cited, Problem 3.12.2). For a Hausdorff space `X` and a
base `B` of `X`, `X` is compact if and only if every open cover of `X` by members of `B` has a
finite subcover. The book does not prove this here; the proof is deferred to a later problem. -/
def Cited.base_cover_criterion : Prop :=
  ∀ (X : Type u) [TopologicalSpace X] [T2Space X] (B : Set (Set X)), IsBase B →
    (IsCompactSpace X ↔
      ∀ 𝒰 : Set (Set X), 𝒰 ⊆ B → IsOpenCoverSet 𝒰 →
        ∃ 𝒱 : Set (Set X), 𝒱 ⊆ 𝒰 ∧ 𝒱.Finite ∧ IsCoverSet 𝒱)

end Engelking
