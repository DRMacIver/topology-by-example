/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Readout
import TopologyByExample.Theorems.SparseTwin053

/-!
# Polish gate spaces

The coordinates off the trunk give a homeomorphism with a Gδ subspace
of a Polish space. The trunk, including the apex, is compact. The union
is completely metrizable, and second countable in its given topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.GateSpace

open Gate

variable {B : Type} [TopologicalSpace B]

namespace Sector

variable [MetrizableSpace B] [SecondCountableTopology B] (π : C(B, Parameters))

theorem continuous_read : Continuous (read π) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  have : Nonempty B := ⟨base x.val⟩
  have hx := (radius_pos_iff x.val).mp x.property.1
  have hc : ContinuousAt (fun y : region π ↦ y.val) x := continuous_subtypeVal.continuousAt
  exact ((continuous_radius π).continuousAt.comp hc).prodMk
    (((continuousAt_height hx).comp hc).prodMk
      (((continuousAt_base hx x.property.2).comp hc).prodMk
        (continuousAt_pi.mpr fun i ↦ (continuousAt_weight i hx).comp hc)))

/-- Applying the remaining coordinate scalings recovers the inclusion
of this sector into the ambient product. -/
theorem isEmbedding_read : IsEmbedding (read π) := by
  let f : Model B → Ambient := fun p ↦
    (p.1, p.1 * p.2.1, fun j ↦ p.1 * (1 - p.2.1) * (coordinates B p.2.2.1 j : ℝ),
      fun i ↦ p.1 * p.2.2.2 i)
  have hf : Continuous f := by
    refine continuous_fst.prodMk ((continuous_fst.mul continuous_snd.fst).prodMk
      ((continuous_pi fun j ↦ ?_).prodMk (continuous_pi fun i ↦ ?_)))
    · exact (continuous_fst.mul (continuous_const.sub continuous_snd.fst)).mul
        (continuous_subtypeVal.comp ((continuous_apply j).comp
          (embedding_coordinates.continuous.comp continuous_snd.snd.fst)))
    · exact continuous_fst.mul ((continuous_apply i).comp continuous_snd.snd.snd)
  have he : f ∘ read π = fun x : region π ↦ x.val.val := by
    funext x
    exact encode_raw x.val
  refine IsEmbedding.of_comp (continuous_read π) hf ?_
  rw [he]
  exact IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal

/-- The omitted trunk, including the apex, is compact. -/
theorem isCompact_compl : IsCompact (region π)ᶜ := by
  by_cases hn : Nonempty B
  · let f : I → X π := fun r ↦ trunk π r r.property
    have hf : Continuous f := by
      refine continuous_iff_continuousAt.mpr fun _ ↦ continuousAt_place
        (f := fun r : I ↦ trunkRaw π (Classical.arbitrary B) r r.property)
        continuous_subtypeVal.continuousAt (fun _ ↦ continuousAt_const)
        (fun _ _ ↦ continuousAt_const) (fun _ _ _ _ ↦ continuousAt_const)
    have he : (region π)ᶜ = range f := by
      ext x
      constructor
      · intro hx
        rcases (radius_mem x).1.lt_or_eq with hr | hr
        · have ht : height x = 1 := le_antisymm (height_mem x).2
            (le_of_not_gt fun h ↦ hx ⟨hr, h⟩)
          exact ⟨⟨radius x, radius_mem x⟩, (place_trunk (raw x) ht).symm.trans (place_raw x)⟩
        · exact ⟨0, ((radius_eq_zero_iff x).mp hr.symm).symm⟩
      · rintro ⟨r, rfl⟩ ⟨hr, hh⟩
        let p := trunkRaw π (Classical.arbitrary B) r r.property
        have hp : 0 < p.r := (radius_place p) ▸ hr
        exact hh.ne (height_place p hp)
    exact he.symm ▸ isCompact_range hf
  · have he : (region π)ᶜ = ∅ := eq_empty_of_forall_notMem fun x _ ↦ hn ⟨base x⟩
    rw [he]
    exact isCompact_empty

end Sector

open Sector

variable [PolishSpace B] (π : C(B, Parameters))

/-- The sector of positive radius below the trunk is itself Polish. -/
theorem polish_region : PolishSpace (region π) := by
  have h : IsGδ (range (read π)) := (range_read π).symm ▸ isGδ_admissible π
  have := h.polishSpace
  exact (isEmbedding_read π).toHomeomorph.isClosedEmbedding.polishSpace

/-- A Polish parameter space gives a Polish gate space. -/
theorem polish : PolishSpace (X π) := by
  have := polish_region π
  have := isCompact_iff_compactSpace.mp (isCompact_compl π)
  have := isCompletelyMetrizableSpace_of_union_eq_univ (union_compl_self (region π))
  infer_instance

/-- Removing the apex leaves a Polish space. -/
theorem polish_puncture [Nonempty B] : PolishSpace ↥({apex π}ᶜ : Set (X π)) := by
  have := polish π
  exact isClosed_singleton.isOpen_compl.polishSpace

end TopologyByExample.GateSpace
