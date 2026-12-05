import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_4.I1_4_1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.4.D.F-sigma-preimage. For a continuous mapping `f : X → Y`, the inverse image
of an `F_σ`-set in `Y` is an `F_σ`-set in `X`. -/
theorem isFsigma_preimage {X : Type u} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) {B : Set Y} (hB : IsFsigma B) :
    IsFsigma (f ⁻¹' B) := by
  -- Write `B` as a countable union of closed sets; each `f⁻¹' (F n)` is closed by continuity,
  -- and preimages commute with unions.
  obtain ⟨F, hF, rfl⟩ := hB
  exact ⟨fun n => f ⁻¹' F n, fun n => (hF n).preimage hf, preimage_iUnion⟩

/-- Engelking 1.4.D.F-sigma-preimage. For a continuous mapping `f : X → Y`, the inverse image
of a `G_δ`-set in `Y` is a `G_δ`-set in `X`. -/
theorem isGδ_preimage {X : Type u} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) {B : Set Y} (hB : IsGδ B) :
    IsGδ (f ⁻¹' B) := by
  -- Mathlib already knows that preimages of G_δ sets under continuous maps are G_δ.
  exact hB.preimage hf

end Engelking
