/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.Sweep29BSober

/-!
# TBE-OP-5671: the modified telophase space is sober

We prove `FrontierMined.PartialMatchModifiedTelophaseHasSober`. The space is $T_1$, so it is
sober as soon as every irreducible set is a single point. The copy of `[0, ∞)` is an open Hausdorff
subspace, so an irreducible set meets it in at most one point `x`, and then `x` is isolated in the
set, which forces the set to be `{x}` (an open set meeting it only at `x` and the open set `{x}ᶜ`
would otherwise be disjoint on it). An irreducible set inside the two points at infinity is a
single point too, since each point at infinity has a neighbourhood missing the other. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5671

open Set Filter Topology
open scoped NNReal
open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions
  ModifiedTelophase

/-- A preirreducible set of the modified telophase space has at most one point. -/
theorem subsingleton_of_isPreirreducible {S' : Set ModifiedTelophase}
    (hS : IsPreirreducible S') : S'.Subsingleton := by
  have := t1Space
  have hemb : ∀ a b : ℝ≥0, emb a ∈ S' → emb b ∈ S' → a = b := by
    intro a b ha hb
    by_contra hab
    obtain ⟨u, v, hu, hv, hau, hbv, huv⟩ := t2_separation hab
    obtain ⟨z, hzS, ⟨x, hx, rfl⟩, ⟨y, hy, hxy⟩⟩ := hS _ _ (isOpenMap_emb u hu)
      (isOpenMap_emb v hv) ⟨emb a, ha, a, hau, rfl⟩ ⟨emb b, hb, b, hbv, rfl⟩
    exact huv.ne_of_mem hx hy (emb_injective hxy).symm
  have hone : ∀ a : ℝ≥0, emb a ∈ S' → S'.Subsingleton := fun a ha ↦
    Sweep29BSober.subsingleton_of_isolated hS ha isOpenEmbedding_emb.isOpen_range ⟨a, rfl⟩
      fun z ⟨⟨b, hb⟩, hzS⟩ ↦ by subst hb; exact congrArg emb (hemb b a hzS ha)
  by_cases h : ∃ a, emb a ∈ S'
  · obtain ⟨a, ha⟩ := h
    exact hone a ha
  push Not at h
  intro p hp q hq
  have htop : ∀ z ∈ S', ∃ i, z = top i := fun z hz ↦ by
    rcases eq_top_or_eq_emb z with hz' | ⟨x, rfl⟩
    · exact hz'
    · exact absurd hz (h x)
  obtain ⟨i, rfl⟩ := htop p hp
  refine Sweep29BSober.subsingleton_of_isolated hS hp (isOpen_S i) (top_mem_S i)
    (fun z ⟨hzi, hzS⟩ ↦ ?_) hp hq
  obtain ⟨j, rfl⟩ := htop z hzS
  rcases Bool.eq_or_eq_not j i with rfl | rfl
  · rfl
  · exact absurd hzi (top_not_mem_S i)

/-- TBE-OP-5671: the modified telophase space is sober. -/
theorem proved : FrontierMined.PartialMatchModifiedTelophaseHasSober :=
  haveI := t1Space
  Sweep29BSober.soberSpace_of_subsingleton fun _ ↦ subsingleton_of_isPreirreducible

end TopologyByExample.OpenProblems.Solutions.TbeOp5671
