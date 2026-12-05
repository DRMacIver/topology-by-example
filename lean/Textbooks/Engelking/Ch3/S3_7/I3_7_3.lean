import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_7.I3_7_2
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.3. The composition of two perfect mappings is a perfect mapping: if `f : X → Y`
and `g : Y → Z` are perfect, then so is `g ∘ f : X → Z`. -/
theorem isPerfectMapping_comp_of_isPerfectMapping {X : Type u} [TopologicalSpace X]
    {Y : Type u} [TopologicalSpace Y] {Z : Type u} [TopologicalSpace Z]
    {f : X → Y} {g : Y → Z} (hf : IsPerfectMapping f) (hg : IsPerfectMapping g) :
    IsPerfectMapping (g ∘ f) := by
  -- The domain `X` is Hausdorff, as the domain of `f`.
  refine ⟨hf.t2Space, ?_, ?_⟩
  · -- A composition of closed mappings is closed; continuity of `g ∘ f` is immediate.
    rw [isClosedMapping_iff]
    exact ⟨hg.continuous.comp hf.continuous,
      (isClosedMapping_iff.1 hg.isAlmostPerfectMapping.1).2.comp
        (isClosedMapping_iff.1 hf.isAlmostPerfectMapping.1).2⟩
  · -- Each fibre `(g ∘ f)⁻¹'{z}` is the preimage under `f` of the compact fibre `g⁻¹'{z}`,
    -- so it is compact by Theorem 3.7.2.
    intro z
    -- The fibre `g⁻¹'{z}` is Hausdorff (as a subspace of the Hausdorff domain `Y` of `g`)
    -- and compact, so it is a compact space in Engelking's sense.
    have : T2Space Y := hg.t2Space
    have hZ : IsCompactSpace (g ⁻¹' {z}) :=
      isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 (hg.2.2 z)⟩
    have hpre : IsCompactSpace (f ⁻¹' (g ⁻¹' {z})) :=
      isCompactSpace_preimage_of_isPerfectMapping hf hZ
    have hfib : (g ∘ f) ⁻¹' {z} = f ⁻¹' (g ⁻¹' {z}) := rfl
    rw [hfib]
    exact isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hpre).2

end Engelking
