/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.Spaces.InjectiveGroup.Failure
import TopologyByExample.Spaces.InjectiveGroup.Injective

/-!
# Injective groups need not be functionally balanced

Use a semidirect product of complete Boolean groups with the product left
uniformity. The example follows the strategy of Peng, Xie and Yang,
arXiv:2611.01802, Theorems A and B, with a direct metric extension proof and
a last-success rule for the uniform retraction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section
open Filter Set Topology
open scoped Uniformity

namespace TopologyByExample.OpenProblems.Solutions.InjectiveGroup

open Opit2Ch38To55 TopologyByExample.InjectiveGroup

private theorem injective (H : Type) [Group H] [UniformSpace H] [IsLeftUniformGroup H]
    (hh : UniformInjective H) : IsInjectiveGroup H := by
  refine ⟨inferInstance, ?_⟩
  intro X _ A f hf
  have h : UniformContinuous f := by
    rw [UniformContinuous, uniformity_eq_comap_inv_mul_nhds_one H, tendsto_comap_iff]
    intro V hv
    obtain ⟨U, hu, ho, h1⟩ := mem_nhds_iff.mp hv
    obtain ⟨E, he, hs⟩ := hf U ho h1
    rw [mem_map, uniformity_setCoe, mem_comap]
    exact ⟨E, he, fun p hp ↦ hu (hs p.1 p.2 hp)⟩
  obtain ⟨g, hg, he⟩ := hh X A f h
  refine ⟨g, he, fun U ho h1 ↦ ?_⟩
  rw [UniformContinuous, uniformity_eq_comap_inv_mul_nhds_one H, tendsto_comap_iff] at hg
  exact ⟨_, mem_map.mp (hg (ho.mem_nhds h1)), fun _ _ hp ↦ hp⟩

/-- An injective Hausdorff topological group need not be FSIN (TBE-OP-4423). -/
theorem refuted : ¬ BouziadTroallicInjectiveGroupIsFsin := by
  intro h
  have hb := h (G single) inferInstance (injective _ (G.uniformInjective single))
  exact G.witness_left single (hb.2 (G.witness single) ⟨1, G.witness_bounded single⟩
    (G.witness_right single))

end TopologyByExample.OpenProblems.Solutions.InjectiveGroup
