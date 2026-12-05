import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_7.I3_7_20
import Engelking.Ch3.S3_7.I3_7_D_compactness_kspace_invariant
import Engelking.Ch3.S3_7.I3_7_21
import Engelking.Ch3.S3_7.I3_7_23
import Engelking.Ch3.S3_7.I3_7_24
import Engelking.Ch3.S3_7.I3_7_25
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.D.perfect-classes. The class of regular spaces is a perfect class: the property
`IsRegularSpace` is both an invariant and an inverse invariant of perfect mappings. -/
theorem isPerfectProperty_isRegularSpace :
    IsPerfectProperty (IsRegularSpace : SpaceProperty.{u}) :=
  ⟨t3Space_isInvariantOf_perfectMapping, isInverseInvariantOf_isRegularSpace_perfectMapping⟩

/-- Engelking 3.7.D.perfect-classes. The class of compact spaces is a perfect class: the property
`IsCompactSpace` is both an invariant and an inverse invariant of perfect mappings. -/
theorem isPerfectProperty_isCompactSpace :
    IsPerfectProperty (IsCompactSpace : SpaceProperty.{u}) :=
  ⟨isCompactSpace_isInvariantOf_perfectMapping, isInverseInvariantOf_isCompactSpace_perfectMapping⟩

/-- Engelking 3.7.D.perfect-classes. The class of locally compact spaces is a perfect class: the
property `IsLocallyCompactSpace` is both an invariant and an inverse invariant of perfect mappings. -/
theorem isPerfectProperty_isLocallyCompactSpace :
    IsPerfectProperty (IsLocallyCompactSpace : SpaceProperty.{u}) :=
  ⟨isLocallyCompactSpace_isInvariantOf_perfectMapping,
    isInverseInvariantOf_isLocallyCompactSpace_perfectMapping⟩

/-- Engelking 3.7.D.perfect-classes. The class of k-spaces is a perfect class: the property
`IsKSpace` is both an invariant and an inverse invariant of perfect mappings. -/
theorem isPerfectProperty_isKSpace :
    IsPerfectProperty (IsKSpace : SpaceProperty.{u}) :=
  ⟨isKSpace_isInvariantOf_perfectMapping, fun _ _ _ _ f hM _ hs hY =>
    isKSpace_of_isPerfectMapping_surjective (hM : IsPerfectMapping f) hs hY⟩

end Engelking
