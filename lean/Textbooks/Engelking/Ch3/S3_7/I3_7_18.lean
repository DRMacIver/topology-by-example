import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_12
import Engelking.Ch3.S3_3.I3_3_22
import Engelking.Ch3.S3_7.I3_7_2
import Engelking.Ch3.S3_7.I3_7_6
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.18, implication (i) ⇒ (ii). Let `f : X → Y` be a continuous map of a Hausdorff
space `X` to a k-space `Y`. If `f` is perfect, then for every compact `Z ⊆ Y` the restriction of `f`
to `f⁻¹(Z) → Z` is perfect. -/
theorem isPerfectMapping_restrictPreimage_of_isPerfectMapping
    {X : Type u} [TopologicalSpace X] {Y : Type u} [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) (hX : T2Space X) (hY : IsKSpace Y)
    (hperf : IsPerfectMapping f) :
    ∀ Z : Set Y, IsCompact Z → IsPerfectMapping (Z.restrictPreimage f) := by
  -- The Hausdorffness of `X`, the continuity of `f` and the k-space property of `Y` are not
  -- needed for this implication; they are referenced only so the linter sees them as used.
  have _ := hf
  have _ := hX
  have _ := hY
  intro Z _
  exact isPerfectMapping_mapsTo_restrict_preimage hperf Z

/-- Engelking 3.7.18, implication (ii) ⇒ (iii). Let `f : X → Y` be a continuous map of a Hausdorff
space `X` to a k-space `Y`. If the restriction of `f` to `f⁻¹(Z) → Z` is perfect for every compact
`Z ⊆ Y`, then `f⁻¹(Z)` is compact for every compact `Z ⊆ Y`. -/
theorem isCompact_preimage_of_restrictPreimage_isPerfectMapping
    {X : Type u} [TopologicalSpace X] {Y : Type u} [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) (hX : T2Space X) (hY : IsKSpace Y)
    (hres : ∀ Z : Set Y, IsCompact Z → IsPerfectMapping (Z.restrictPreimage f)) :
    ∀ Z : Set Y, IsCompact Z → IsCompact (f ⁻¹' Z) := by
  -- Only the k-space property of `Y` (through its Hausdorffness) is used here.
  have _ := hf
  have _ := hX
  intro Z hZ
  -- The restriction over `Z` is perfect; applying Theorem 3.7.2 to it, with the whole codomain
  -- `Z` as the compact set, shows its whole domain `f⁻¹(Z)` is compact.
  have : T2Space Y := hY.1
  have hZc : CompactSpace ↥Z := isCompact_iff_compactSpace.1 hZ
  have hU : Engelking.IsCompactSpace (↥(Set.univ : Set ↥Z)) :=
    ⟨inferInstance, isCompact_iff_compactSpace.1 (isCompact_univ_iff.2 hZc)⟩
  have hcs := isCompactSpace_preimage_of_isPerfectMapping (hres Z hZ) hU
  have hcs' : CompactSpace ↥(Z.restrictPreimage f ⁻¹' (Set.univ : Set ↥Z)) := hcs.2
  rw [Set.preimage_univ] at hcs'
  have := hcs'
  exact isCompact_iff_compactSpace.2 (Homeomorph.compactSpace (Homeomorph.Set.univ _))

/-- Engelking 3.7.18, implication (iii) ⇒ (i). Let `f : X → Y` be a continuous map of a Hausdorff
space `X` to a k-space `Y`. If `f⁻¹(Z)` is compact for every compact `Z ⊆ Y`, then `f` is perfect. -/
theorem isPerfectMapping_of_isCompact_preimage
    {X : Type u} [TopologicalSpace X] {Y : Type u} [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) (hX : T2Space X) (hY : IsKSpace Y)
    (hcomp : ∀ Z : Set Y, IsCompact Z → IsCompact (f ⁻¹' Z)) :
    IsPerfectMapping f := by
  refine ⟨hX, ?_, fun y => hcomp {y} isCompact_singleton⟩
  have hT2 : T2Space Y := hY.1
  refine (isClosedMapping_iff_restrictPreimage_isClosedMapping hY hf).2 ?_
  intro Z hZ
  -- Each restriction has compact domain `f⁻¹(Z)` and Hausdorff codomain `Z`, so it is a closed
  -- mapping by Theorem 3.1.12.
  have : T2Space X := hX
  have hZc : CompactSpace ↥Z := hZ.2
  have hpre : IsCompact (f ⁻¹' Z) := hcomp Z (isCompact_iff_compactSpace.2 hZc)
  have hfc : CompactSpace ↥(f ⁻¹' Z) := isCompact_iff_compactSpace.1 hpre
  exact isClosedMapping_of_isCompactSpace_of_t2Space ⟨inferInstance, hfc⟩ inferInstance
    (Z.restrictPreimage f) (hf.restrictPreimage)

end Engelking
