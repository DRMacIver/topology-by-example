import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_7.I3_7_20
import Engelking.Ch3.S3_7.I3_7_23
import Engelking.Ch3.S3_8.I3_8_7
import Engelking.Ch3.S3_8.I3_8_8
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.9. The class of Lindelöf spaces is a perfect property: the property `IsLindelofSpace`
is both an invariant and an inverse invariant of perfect mappings. -/
theorem isPerfectProperty_isLindelofSpace :
    IsPerfectProperty (IsLindelofSpace : SpaceProperty.{u}) := by
  unfold IsPerfectProperty
  refine ⟨?_, ?_⟩
  · -- Invariance: the image of a Lindelöf space under a perfect map is Lindelöf (3.8.7),
    -- and regularity passes to the image (3.7.20).
    intro X Y _ _ f hM hc hs hX
    have hP : IsPerfectMapping f := hM
    have hXr : IsRegularSpace X := hX.1
    have hYr : IsRegularSpace Y := t3Space_isInvariantOf_perfectMapping X Y f hM hc hs hXr
    exact isLindelofSpace_of_continuous_surjection_onto_regular f hc hs hX hYr
  · -- Inverse invariance: regularity lifts by 3.7.23, and the Lindelöf property lifts by 3.8.8,
    -- since every fibre of a perfect map is compact.
    intro X Y _ _ f hM hc hs hY
    have hP : IsPerfectMapping f := hM
    obtain ⟨hT2, hcl, hfib⟩ := hP
    have hYr : IsRegularSpace Y := hY.1
    have hXr : IsRegularSpace X := isInverseInvariantOf_isRegularSpace_perfectMapping X Y f hM hc hs hYr
    have hYL : LindelofSpace Y := (isLindelofSpace_iff_mathlib.mp hY).2
    have hY3 : T3Space Y := isRegularSpace_iff_t3Space.mp hYr
    have hZ : IsLindelofSpace ↥(univ : Set Y) :=
      isLindelofSpace_iff_mathlib.mpr ⟨inferInstance, isLindelof_iff_lindelofSpace.mp (isLindelof_univ_iff.mpr hYL)⟩
    have hfibres : ∀ y : Y, IsLindelofSpace ↥(f ⁻¹' {y}) := by
      intro y
      have hc' : CompactSpace ↥(f ⁻¹' {y}) := isCompact_iff_compactSpace.mp (hfib y)
      exact isLindelofSpace_iff_mathlib.mpr ⟨inferInstance, inferInstance⟩
    have hmain := isLindelofSpace_preimage_of_isClosedMapping f hcl hXr hfibres univ hZ
    have hXL : LindelofSpace ↥(f ⁻¹' (univ : Set Y)) := (isLindelofSpace_iff_mathlib.mp hmain).2
    have h1 : IsLindelof (f ⁻¹' (univ : Set Y)) := isLindelof_iff_lindelofSpace.mpr hXL
    rw [Set.preimage_univ] at h1
    exact isLindelofSpace_iff_mathlib.mpr ⟨isRegularSpace_iff_t3Space.mp hXr, isLindelof_univ_iff.mp h1⟩

end Engelking
