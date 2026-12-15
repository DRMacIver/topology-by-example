/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6655
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import Mathlib.Topology.WithTopology
import Mathlib.Analysis.Real.Cardinality
import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Ultraconnected spaces containing a real line

We may add a copy of the Stone–Čech compactification of the natural numbers or
a large discrete space before forming the extension. The two paths along and
across the interval still cannot be deformed into each other.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6655.Paths

open FrontierMined FiniteSupportExtension

/-- TBE-OP-7217. The second summand embeds as an open subspace. -/
theorem op7217 : Curated100Frontier7217 :=
  ⟨FiniteSupportExtension (ℝ ⊕ Ultrafilter ℕ), inferInstance,
    ⟨base ∘ Sum.inr, (isOpenEmbedding_base.comp IsOpenEmbedding.inr).isEmbedding⟩,
    inferInstance, not_simplyConnected_of_real IsOpenEmbedding.inl⟩

private abbrev Space := FiniteSupportExtension ℝ

/-- TBE-OP-7323. The isolated empty vertex rules out meagreness. -/
theorem op7323 : Curated100Frontier7323 :=
  ⟨Space, inferInstance, not_meagre, inferInstance, not_simplyConnected_real⟩

/-- TBE-OP-7324. The vertices leave the infinite cardinality unchanged. -/
theorem op7324 : Curated100Frontier7324 :=
  ⟨Space, inferInstance, mk_eq.trans mk_real, inferInstance, not_simplyConnected_real⟩

/-- TBE-OP-7325. No nonconstant arc can start at an isolated point. -/
theorem op7325 : Curated100Frontier7325 :=
  ⟨Space, inferInstance, inferInstance, (fun hh ↦ (not_injectivelyPathConnected) (@TopologyByExample.ArcConnectedSpace.injectivelyPathConnectedSpace _ _ hh)), not_simplyConnected_real⟩

/-- TBE-OP-7326. Two countable dense sets have different specialization orders. -/
theorem op7326 : Curated100Frontier7326 :=
  ⟨Space, inferInstance, inferInstance, not_cdh_real, not_simplyConnected_real⟩

/-- TBE-OP-7327. The extension has both isolated and nonisolated points. -/
theorem op7327 : Curated100Frontier7327 :=
  ⟨Space, inferInstance, inferInstance, not_homogeneous, not_simplyConnected_real⟩

private abbrev Labels := WithDiscreteTopology (Set ℝ)

private theorem large_weight : ¬ WeightAtMostContinuum (FiniteSupportExtension (ℝ ⊕ Labels)) := by
  intro hw
  obtain ⟨B, hB, hcard⟩ := hw.out
  let i : Labels → FiniteSupportExtension (ℝ ⊕ Labels) := base ∘ Sum.inr
  have he : IsOpenEmbedding i := isOpenEmbedding_base.comp IsOpenEmbedding.inr
  have hs (y : Labels) : {i y} ∈ B := by
    have ho : IsOpen {i y} := by simpa using he.isOpenMap {y} (isOpen_discrete _)
    obtain ⟨V, hv, hy, h⟩ := hB.exists_subset_of_mem_open (Set.mem_singleton _) ho
    exact Set.Subset.antisymm h (Set.singleton_subset_iff.mpr hy) ▸ hv
  let f : Labels → B := fun y ↦ ⟨{i y}, hs y⟩
  have hi : Function.Injective f := fun _ _ h ↦
    he.injective (Set.singleton_injective (congrArg Subtype.val h))
  have h := (mk_le_of_injective hi).trans hcard
  rw [mk_congr (WithTopology.equiv (Set ℝ) ⊥), mk_set, mk_real] at h
  exact (cantor _).not_ge h

/-- TBE-OP-7328. The isolated singletons in the second summand bound the weight below. -/
theorem op7328 : Curated100Frontier7328 :=
  ⟨FiniteSupportExtension (ℝ ⊕ Labels), inferInstance, inferInstance,
    not_simplyConnected_of_real IsOpenEmbedding.inl, large_weight⟩

/-- TBE-OP-11041. A contractible space would be simply connected. -/
theorem op11041 : Curated100Frontier11041 :=
  ⟨Space, inferInstance, not_meagre, inferInstance, fun _ ↦ not_simplyConnected_real inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6655.Paths
