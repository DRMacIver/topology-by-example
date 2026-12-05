import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_10
import Engelking.Ch3.S3_3.I3_3_23
import Engelking.Ch3.S3_7.I3_7_20
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.D.compactness-kspace-invariant. Compactness is an invariant of perfect mappings:
if `f : X → Y` is a perfect mapping onto `Y` and `X` is compact, then `Y` is compact. (The book
obtains this from its results 3.7.20 and 3.1.10; the proof is left to a later stage.) -/
theorem isCompactSpace_isInvariantOf_perfectMapping :
    IsInvariantOf (IsCompactSpace : SpaceProperty.{u}) perfectMappingClass := by
  intro X Y _ _ f hM hc hs hX
  have hP : IsPerfectMapping f := hM
  -- The target is Hausdorff by 3.7.20, so the compactness result 3.1.10 applies.
  have : T2Space Y := t2Space_isInvariantOf_perfectMapping X Y f hM hc hs hP.t2Space
  exact isCompactSpace_of_continuous_surjective_image hX f hc hs

/-- Engelking 3.7.D.compactness-kspace-invariant. Being a k-space is an invariant of perfect
mappings: if `f : X → Y` is a perfect mapping onto `Y` and `X` is a k-space, then `Y` is a k-space.
(The book obtains this from its results 3.7.20 and 3.3.23; the proof is left to a later stage.) -/
theorem isKSpace_isInvariantOf_perfectMapping :
    IsInvariantOf (IsKSpace : SpaceProperty.{u}) perfectMappingClass := by
  intro X Y _ _ f hM hc hs hX
  have hP : IsPerfectMapping f := hM
  -- A closed continuous surjection is a quotient mapping, and the target is Hausdorff by 3.7.20.
  have : T2Space Y := t2Space_isInvariantOf_perfectMapping X Y f hM hc hs hP.t2Space
  have hcl : IsClosedMap f := (isClosedMapping_iff.1 hP.2.1).2
  exact isKSpace_of_quotient_image_of_isKSpace hX f
    (isQuotientMapping_iff.2 ⟨hc, hcl.isQuotientMap hc hs⟩)

end Engelking
