/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Separation.Regular

/-!
# Sequentiality from a map with sequential fibres

Take a sequentially closed set and a closed neighbourhood of a closure
point. The image of the intersection is sequentially closed by sequential
compactness. Thus the closure can be tested in the individual fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A regular sequentially compact space mapping continuously into a sequential
Hausdorff space is sequential whenever every fibre is sequential. -/
theorem sequential_of_fibres [RegularSpace X] [SeqCompactSpace X]
    [T2Space Y] [SequentialSpace Y] {f : X → Y} (hf : Continuous f)
    (hs : ∀ y, SequentialSpace {x // f x = y}) : SequentialSpace X := by
  refine ⟨fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ ?_⟩
  let B := {u : {z // f z = f x} | u.val ∈ A}
  have : SequentialSpace {z // f z = f x} := hs _
  have hb : IsClosed B := (ha.preimage continuous_subtypeVal.seqContinuous).isClosed
  suffices h : (⟨x, rfl⟩ : {z // f z = f x}) ∈ closure B from hb.closure_subset h
  refine closure_subtype.mpr (mem_closure_iff_nhds.mpr fun U hu ↦ ?_)
  obtain ⟨V, hv, hc, hsub⟩ := exists_mem_nhds_isClosed_subset hu
  have hA : x ∈ closure (A ∩ V) := by
    refine mem_closure_iff_nhds.mpr fun W hw ↦ ?_
    obtain ⟨z, ⟨hz, hzV⟩, hzA⟩ := mem_closure_iff_nhds.mp hx _ (inter_mem hw hv)
    exact ⟨z, hz, hzA, hzV⟩
  have him : IsSeqClosed (f '' (A ∩ V)) := by
    intro u y hmem ht
    choose v hmem' he using hmem
    obtain ⟨z, φ, hφ, hz⟩ := SeqCompactSpace.tendsto_subseq v
    refine ⟨z, ⟨ha (fun _ ↦ (hmem' _).1) hz,
      hc.mem_of_tendsto hz (Eventually.of_forall fun _ ↦ (hmem' _).2)⟩, ?_⟩
    exact tendsto_nhds_unique ((hf.tendsto _).comp hz)
      ((ht.comp hφ.tendsto_atTop).congr fun n ↦ (he (φ n)).symm)
  obtain ⟨z, ⟨hz, hzV⟩, he⟩ := him.isClosed.closure_subset
    (mem_closure_image hf.continuousAt hA)
  exact ⟨z, hsub hzV, ⟨z, he⟩, hz, rfl⟩

end TopologyByExample.Alpha
