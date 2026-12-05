import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.5. A regular space which is a countable union of subspaces, each having the
Lindelöf property, is itself a Lindelöf space. The subspaces form a countable indexed family
`A : S → Set X` covering `X`, and each `A s` carries its subspace topology. -/
theorem isLindelofSpace_of_countable_cover_by_lindelof_subspaces {X : Type u} [TopologicalSpace X]
    (hX : IsRegularSpace X) {S : Type u} [Countable S] (A : S → Set X) (hcov : IsCover A)
    (hA : ∀ s, IsLindelofSpace ↥(A s)) :
    IsLindelofSpace X := by
  have hcov' : ⋃ s, A s = univ := hcov
  refine ⟨hX, ?_⟩
  intro R U hU
  -- Each piece `A s` is covered by countably many of the `U u`, by its own Lindelöf property.
  have hsub : ∀ s : S, ∃ T : Set R, T.Countable ∧ ∀ x ∈ A s, ∃ u ∈ T, x ∈ U u := by
    intro s
    have hop : IsOpenCover (fun u : R => (Subtype.val ⁻¹' U u : Set ↥(A s))) := by
      refine ⟨?_, fun u => (hU.2 u).preimage continuous_subtype_val⟩
      have h1 : ⋃ u, U u = univ := hU.1
      show ⋃ u, Subtype.val ⁻¹' U u = univ
      rw [← preimage_iUnion, h1, preimage_univ]
    obtain ⟨T, hTc, hT⟩ := (hA s).2 _ hop
    refine ⟨T, hTc, fun x hx => ?_⟩
    have hx' : (⟨x, hx⟩ : ↥(A s)) ∈ ⋃ u ∈ T, Subtype.val ⁻¹' U u := by
      rw [hT]
      trivial
    obtain ⟨u, hu, hxu⟩ := mem_iUnion₂.1 hx'
    exact ⟨u, hu, hxu⟩
  choose T hTc hT using hsub
  refine ⟨⋃ s, T s, countable_iUnion hTc, ?_⟩
  apply eq_univ_of_forall
  intro x
  have hx : x ∈ ⋃ s, A s := by
    rw [hcov']
    trivial
  obtain ⟨s, hs⟩ := mem_iUnion.1 hx
  obtain ⟨u, hu, hxu⟩ := hT s x hs
  exact mem_iUnion₂.2 ⟨u, mem_iUnion.2 ⟨s, hu⟩, hxu⟩

end Engelking
