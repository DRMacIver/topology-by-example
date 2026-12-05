import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_6
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.23. Regularity is an inverse invariant of perfect mappings: if `f : X → Y` is a
perfect mapping of `X` onto `Y` and `Y` is regular, then `X` is regular. This is the statement
`IsInverseInvariantOf` (1.4.D) for the class of perfect mappings (3.7.D.perfect-property). -/
theorem isInverseInvariantOf_isRegularSpace_perfectMapping :
    IsInverseInvariantOf (fun (X : Type u) [TopologicalSpace X] => IsRegularSpace X)
      perfectMappingClass := by
  intro X Y _ _ f hf hcont _ hY
  have hfp : IsPerfectMapping f := hf
  have hY' : IsRegularSpace Y := hY
  show IsRegularSpace X
  have : T2Space X := hfp.t2Space
  unfold IsRegularSpace
  refine ⟨inferInstance, ?_⟩
  intro x F hF hx
  -- The fibre through `x` meets `F` in a compact set missing `x`.
  have hB : IsCompact (F ∩ f ⁻¹' {f x}) := (hfp.2.2 (f x)).inter_left hF
  have hAB : ({x} : Set X) ∩ (F ∩ f ⁻¹' {f x}) = ∅ :=
    Set.singleton_inter_eq_empty.2 fun h => hx h.1
  obtain ⟨U1, V1, hU1, hV1, hxU1, hFV1, hd1⟩ :=
    isCompact_isCompact_separated_of_t2Space isCompact_singleton hB hAB
  -- The image of `F \ V1` is closed and misses `f x`, so regularity of `Y` separates them.
  have hcl : IsClosed (f '' (F \ V1)) := hfp.2.1.2 _ (hF.sdiff hV1)
  have hnot : f x ∉ f '' (F \ V1) := by
    rintro ⟨y, ⟨hyF, hyV⟩, hfy⟩
    exact hyV (hFV1 ⟨hyF, hfy⟩)
  obtain ⟨U2, V2, hU2, hV2, hfxU2, hFV2, hd2⟩ := hY'.2 (f x) (f '' (F \ V1)) hcl hnot
  refine ⟨U1 ∩ f ⁻¹' U2, V1 ∪ f ⁻¹' V2, hU1.inter (hU2.preimage hcont),
    hV1.union (hV2.preimage hcont), ⟨hxU1 rfl, hfxU2⟩, ?_, ?_⟩
  · intro y hy
    by_cases h : y ∈ V1
    · exact Or.inl h
    · exact Or.inr (hFV2 ⟨y, ⟨hy, h⟩, rfl⟩)
  · rw [Set.eq_empty_iff_forall_notMem]
    rintro z ⟨⟨hz1, hz2⟩, hz3 | hz3⟩
    · exact (Set.eq_empty_iff_forall_notMem.1 hd1) z ⟨hz1, hz3⟩
    · exact (Set.eq_empty_iff_forall_notMem.1 hd2) (f z) ⟨hz2, hz3⟩

end Engelking
