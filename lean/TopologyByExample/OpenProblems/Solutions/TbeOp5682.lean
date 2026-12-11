/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp5678
public import TopologyByExample.Theorems.HomeomorphismGroupOperators

/-!
# Discontinuous inversion for the closed extension of the first uncountable ordinal

Lifting a homeomorphism of `X` to the closed extension preserves and reflects compact-open
convergence. For the forward implication, intersect the compact test set with the closed
copy of `X`. For the converse, embed the compact test set in the extension and add the new
point to the open target. The lift commutes with inversion, so continuity of inversion on the
extension would give continuity on `X`.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5682
open HomeoGroups

variable {X : Type} [TopologicalSpace X]

/-- Equip each homeomorphism group with the compact-open topology. -/
local instance groupTopology {Y : Type} [TopologicalSpace Y] : TopologicalSpace (Y ≃ₜ Y) :=
  compactOpenHomeoTopology Y

private theorem tests {Y : Type} [TopologicalSpace Y] {I : Type} {f : I → (Y ≃ₜ Y)}
    {l : Filter I} {h : Y ≃ₜ Y} : Tendsto f l (𝓝 h) ↔
    ∀ K, IsCompact K → ∀ U, IsOpen U → MapsTo h K U → ∀ᶠ i in l, MapsTo (f i) K U := by
  have inducing : IsInducing (Homeomorph.toContinuousMap : (Y ≃ₜ Y) → C(Y, Y)) := ⟨rfl⟩
  exact inducing.tendsto_nhds_iff.trans ContinuousMap.tendsto_nhds_compactOpen

private theorem lift_tendsto_iff {I : Type} {l : Filter I} {f : I → (X ≃ₜ X)} {h : X ≃ₜ X} :
    Tendsto (closedExtensionLift ∘ f) l (𝓝 (closedExtensionLift h)) ↔ Tendsto f l (𝓝 h) := by
  rw [tests, tests]
  constructor
  · intro hv K hK U hU s
    let K' := ClosedExtension.some '' K
    let U' := insert ClosedExtension.point (ClosedExtension.some '' U)
    have ht := hv K' (hK.image ClosedExtension.continuous_some) U'
      (ClosedExtension.isOpen_insert_point_image hU) (by
        rintro _ ⟨x, hx, rfl⟩
        exact mem_insert_of_mem _ ⟨_, s hx, rfl⟩)
    filter_upwards [ht] with i hi
    intro x hx
    have hh := hi (mem_image_of_mem ClosedExtension.some hx)
    change ClosedExtension.some (f i x) ∈
      insert ClosedExtension.point (ClosedExtension.some '' U) at hh
    rcases hh with e | ⟨y, hy, e⟩
    · exact (ClosedExtension.some_ne_point _ e).elim
    · exact ClosedExtension.some_injective e ▸ hy
  · intro hv K hK U hU s
    have ht := hv (ClosedExtension.some ⁻¹' K)
      (ClosedExtension.isClosedEmbedding_some.isCompact_preimage hK)
      (ClosedExtension.some ⁻¹' U) (hU.preimage ClosedExtension.continuous_some) (fun x hx ↦ s hx)
    filter_upwards [ht] with i hi
    rintro (x | x) hx
    · exact s hx
    · exact hi hx

private theorem lift_symm (f : X ≃ₜ X) :
    closedExtensionLift f.symm = (closedExtensionLift f).symm := by
  ext x
  cases x <;> rfl

private theorem symm_of_extension (he : CompactOpenHomeoGroup (ClosedExtension X)) :
    Continuous (fun f : X ≃ₜ X ↦ f.symm) := by
  apply continuous_iff_continuousAt.2
  intro h
  have hl := (lift_tendsto_iff (f := id) (h := h)).2 tendsto_id
  have hs := (CompactOpenHomeoGroup.continuous_symm (self := he)).continuousAt.tendsto.comp hl
  apply lift_tendsto_iff.1
  simpa [Function.comp_def, lift_symm] using hs

/-- The closed extension of the countable ordinals does not have a compact-open topological
homeomorphism group. -/
theorem disproved : ¬ FrontierMined.PartialMatchOmegaOneClosedExtensionHasCompactOpenHomeoGroup :=
  fun he ↦ TbeOp5678.not_continuousAt_symm (symm_of_extension he).continuousAt

end TopologyByExample.OpenProblems.Solutions.TbeOp5682
