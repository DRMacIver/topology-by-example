import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.1. If `X` is a compact space and `Y` is a Hausdorff space, then the projection of
`X × Y` onto the second factor `Y` is a perfect mapping. -/
theorem isPerfectMapping_snd_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    {Y : Type u} [TopologicalSpace Y] (hX : IsCompactSpace X) (hY : T2Space Y) :
    IsPerfectMapping (Prod.snd : X × Y → Y) := by
  obtain ⟨hX2, hX3⟩ := hX
  have : T2Space X := hX2
  have : CompactSpace X := hX3
  have : T2Space Y := hY
  -- The domain `X × Y` is Hausdorff, being a product of Hausdorff spaces.
  refine ⟨inferInstance, ?_, fun y => ?_⟩
  · -- The projection along a compact factor is a closed mapping (Kuratowski's theorem).
    exact isClosedMapping_iff.2 ⟨continuous_snd, isClosedMap_snd_of_compactSpace⟩
  · -- Each fibre `X × {y}` is a product of compact sets, hence compact.
    have h : (Prod.snd ⁻¹' {y} : Set (X × Y)) = univ ×ˢ {y} := by
      ext p
      simp
    rw [h]
    exact isCompact_univ.prod isCompact_singleton

end Engelking
