import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_1.I5_1_33
import Engelking.Ch5.S5_1.I5_1_35
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.37. The property of being paracompact is a perfect property: it is both an
invariant and an inverse invariant of perfect mappings, so the class of paracompact spaces is a
perfect class. -/
theorem isPerfectProperty_isParacompact :
    IsPerfectProperty (IsParacompact : SpaceProperty.{u}) := by
  -- Invariance: the perfect map is in particular a closed map, so 5.1.33 applies.
  -- Inverse invariance: exactly 5.1.35.
  refine ⟨fun X Y _ _ f hM _ hs hX => ?_, isInverseInvariantOf_isParacompact_perfectMappingClass⟩
  have hP : IsPerfectMapping f := hM
  exact isParacompact_of_isClosedMapping_surjective hX f hP.2.1 hs

end Engelking
