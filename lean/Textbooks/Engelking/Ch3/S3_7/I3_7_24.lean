import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_7.I3_7_2
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.24. Compactness is an inverse invariant of perfect mappings: if `f : X → Y` is a
perfect mapping of `X` onto `Y` and `Y` is compact, then `X` is compact. This is the statement
`IsInverseInvariantOf` (1.4.D) for the class of perfect mappings (3.7.D.perfect-property). -/
theorem isInverseInvariantOf_isCompactSpace_perfectMapping :
    IsInverseInvariantOf (fun (X : Type u) [TopologicalSpace X] => IsCompactSpace X)
      perfectMappingClass := by
  -- A perfect preimage of the whole compact space `Y` is compact, by 3.7.2 with `Z = Y`.
  intro X Y _ _ f hf _ _ hY
  have hYc : CompactSpace Y := hY.2
  have hYt : T2Space Y := hY.1
  have hZ : IsCompactSpace ↥(Set.univ : Set Y) :=
    ⟨inferInstance, isCompact_iff_compactSpace.1 isCompact_univ⟩
  have h2 := isCompactSpace_preimage_of_isPerfectMapping hf hZ
  rw [Set.preimage_univ] at h2
  exact ⟨hf.t2Space, isCompact_univ_iff.1 (isCompact_iff_compactSpace.2 h2.2)⟩

/-- Engelking 3.7.24. Local compactness is an inverse invariant of perfect mappings: if `f : X → Y`
is a perfect mapping of `X` onto `Y` and `Y` is locally compact, then `X` is locally compact. This is
the statement `IsInverseInvariantOf` (1.4.D) for the class of perfect mappings
(3.7.D.perfect-property). -/
theorem isInverseInvariantOf_isLocallyCompactSpace_perfectMapping :
    IsInverseInvariantOf (fun (X : Type u) [TopologicalSpace X] => IsLocallyCompactSpace X)
      perfectMappingClass := by
  -- Every point `x` has the open neighbourhood `f⁻¹(U)`, where `U` is a neighbourhood of `f x`
  -- with compact closure. Its closure lies in the compact set `f⁻¹(cl U)` and is closed in it.
  intro X Y _ _ f hf _ _ hY
  unfold IsLocallyCompactSpace at hY ⊢
  intro x
  obtain ⟨U, ⟨hUo, hfxU⟩, hUc⟩ := hY (f x)
  have hK : IsCompactSpace ↥(f ⁻¹' closure U) := isCompactSpace_preimage_of_isPerfectMapping hf hUc
  have hKc : IsCompact (f ⁻¹' closure U) := isCompact_iff_compactSpace.2 hK.2
  have hVo : IsOpen (f ⁻¹' U) := hUo.preimage hf.continuous
  have hxV : x ∈ f ⁻¹' U := hfxU
  refine ⟨f ⁻¹' U, ⟨hVo, hxV⟩, ?_⟩
  have hcl : IsCompact (closure (f ⁻¹' U)) :=
    hKc.of_isClosed_subset isClosed_closure (hf.continuous.closure_preimage_subset U)
  have hXt : T2Space X := hf.t2Space
  exact ⟨inferInstance, isCompact_iff_compactSpace.1 hcl⟩

end Engelking
