/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Pracompactness
public import TopologyByExample.Theorems.TinyBundle013
import Mathlib.Tactic.TypeStar

/-!
# Separable compressions of countably pracompact spaces

Take a countable dense subset in the image of the set witnessing countable
pracompactness. An approximating sequence clusters upstairs, and injectivity
leaves only one possible cluster point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.CountablyPracompactSpace

variable {X Y : Type*} [τ : TopologicalSpace X] [TopologicalSpace Y]

/-- A continuous injection into a second countable Hausdorff space forces separability. -/
theorem separable_of_injective [SecondCountableTopology Y] [T2Space Y]
    (h : CountablyPracompactSpace X) {f : X → Y} (hf : Continuous f)
    (hi : Function.Injective f) : SeparableSpace X := by
  obtain ⟨D, hd, hc⟩ := h
  obtain ⟨A, ha, hs, he⟩ := exists_countable_dense_subset (f '' D)
  refine ⟨f ⁻¹' A, ha.preimage hi, fun x ↦
    closure_minimal (s := D) ?_ isClosed_closure (hd x)⟩
  intro y hy
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp (he (mem_image_of_mem f hy))
  choose v hv hvu using fun n ↦ hs (hu n)
  obtain ⟨z, hz⟩ := hc v hv
  have hm : MapClusterPt (f z) atTop u := by
    rw [show u = f ∘ v from (funext hvu).symm]
    exact hz.continuousAt_comp hf.continuousAt
  have hzy : z = y := hi (eq_of_nhds_neBot (ClusterPt.mono hm ht).neBot)
  subst z
  exact isClosed_closure.mem_of_mapClusterPt hz (Eventually.of_forall fun n ↦
    subset_closure (show f (v n) ∈ A from (hvu n).symm ▸ hu n))

private theorem separable_of_metric [MetrizableSpace Y] [SeparableSpace Y]
    (h : CountablyPracompactSpace X) {f : X → Y} (hf : Continuous f)
    (hi : Function.Injective f) : SeparableSpace X := by
  let := pseudoMetrizableSpaceUniformity Y
  have := pseudoMetrizableSpaceUniformity_countably_generated Y
  have := UniformSpace.secondCountable_of_separable Y
  exact h.separable_of_injective hf hi

/-- A countably pracompact space with a coarser separable metric is separable. -/
theorem separable [hs : SeparableCompression X] (h : CountablyPracompactSpace X) :
    SeparableSpace X := by
  obtain ⟨t, ht, hm, hd⟩ := hs.exists_topology
  exact @separable_of_metric X X τ t hm hd h id
    (@continuous_id_of_le X τ t ht) Function.injective_id

end TopologyByExample.CountablyPracompactSpace
