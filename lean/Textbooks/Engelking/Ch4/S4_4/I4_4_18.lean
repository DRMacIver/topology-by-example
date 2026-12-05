import Engelking.Glossary.Ch4
import Engelking.Ch1.S1_4.I1_4_16
import Engelking.Ch4.S4_4.I4_4_17
open Set Topology
namespace Engelking

universe u

-- LOCAL DEF: the class of closed-and-open mappings, as a `MapClass`, so that the invariance
-- clause of 1.4.D.invariant-of-class (`IsInvariantOf`) can be stated for it. Mirrors
-- `perfectMappingClass` in the glossary (S3_7).
/-- Engelking 4.4.18 (auxiliary): the class of all closed-and-open mappings, as a `MapClass`. -/
def closedAndOpenMappingClass : MapClass.{u} := fun _ _ _ _ f => IsClosedAndOpenMapping f

/-- Engelking 4.4.18. Explicit form: if a metrizable space `X` is mapped onto a space `Y` by a
closed-and-open mapping `f`, then `Y` is metrizable. -/
theorem isMetrizable_of_isClosedAndOpenMapping {X : Type u} {Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y) (hf : IsClosedAndOpenMapping f)
    (hsurj : Function.Surjective f) (hX : IsMetrizable X) :
    IsMetrizable Y := by
  -- `f` is open, so every point of `Y` has character at most that of a preimage point, which is
  -- at most `ℵ₀` because `X` is metrizable (hence first countable).
  have hXfc : FirstCountable X := by
    have : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
    exact firstCountable_iff.2 inferInstance
  have hchar : ∀ y : Y, charAt y ≤ Cardinal.aleph0 := by
    intro y
    obtain ⟨x, rfl⟩ := hsurj y
    exact (charAt_image_le_charAt_of_isOpenMapping hf.2 x).trans
      ((charAt_le_character x).trans hXfc)
  -- by 4.4.16 the frontiers of all fibres are compact; 4.4.17 then gives metrizability of `Y`
  have hcompact : ∀ y : Y, IsCompact (frontier (f ⁻¹' {y})) := fun y =>
    isCompact_frontier_preimage_singleton_of_charAt_le_aleph0 hX hf.1 hsurj y (hchar y)
  have htfae := tfae_metrizable_firstCountable_compact_frontier_fiber hX f hf.1 hsurj
  exact (htfae.out 3 1).mp hcompact

/-- Engelking 4.4.18. Metrizability is an invariant of closed-and-open mappings, in the sense of
`IsInvariantOf`: for every closed-and-open mapping `f` of a space `X` onto `Y`, if `X` is
metrizable then `Y` is metrizable. -/
theorem isMetrizable_isInvariantOf_closedAndOpenMapping :
    IsInvariantOf (IsMetrizable : SpaceProperty.{u}) closedAndOpenMappingClass := by
  intro X Y _ _ f hf _ hsurj hX
  exact isMetrizable_of_isClosedAndOpenMapping f hf hsurj hX

end Engelking
