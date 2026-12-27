/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferFunctionDensity

/-!
# Tightness at a constant function

Functions vanishing on all but finitely many boundary lines
approximate the constant one function. The retained boundary lines
in any such approximation must cover all centres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrueferFunction

open Cardinal Cardinals PointwiseFunctionSpace

variable (A : Set ℝ)

private def support (f : Space A) : Set A :=
  {a | f.toFun (Pruefer.edge a 0) ≠ 0}

private def one : Space A := ⟨ContinuousMap.const _ 1⟩

private theorem one_mem : one A ∈ closure {f | (support A f).Finite} := by
  apply mem_closure_iff.mpr
  intro U ho hu
  obtain ⟨S, B, hb, hs⟩ := exists_finset_nhds (ho.mem_nhds hu)
  obtain ⟨T, hT⟩ := region_cover A S
  obtain ⟨p⟩ := PathConnectedSpace.joined (1 : ℝ) 0
  obtain ⟨g, hg, he⟩ := exists_path_interpolant p S.finite_toSet (Pruefer.isOpen_region _) hT
  refine ⟨g, hs _ (fun x hx ↦ ?_), T.finite_toSet.subset fun a ha ↦ ?_⟩
  · rw [hg _ hx]
    exact mem_of_mem_nhds (hb x)
  exact Pruefer.edge_mem_region.mp
    (show Pruefer.edge a 0 ∈ Pruefer.region (T : Set A) from by_contra fun hn ↦ ha (he _ hn))

theorem tightness_lower : #A ≤ tightness (Space A) := by
  obtain ⟨B, hb, hc, hh⟩ :=
    (tightness_le_iff (aleph0_le_tightness _)).mp le_rfl _ _ (one_mem A)
  refine countable_cover_bound (aleph0_le_tightness _) hc
    (fun g : B ↦ support A g.val) (fun g ↦ (hb g.property).countable) fun a ↦ ?_
  let V := {g : Space A | g.toFun (Pruefer.edge a 0) ≠ 0}
  obtain ⟨g, hg, hm⟩ := mem_closure_iff.mp hh V
    (isOpen_ne_fun (continuous_eval _) continuous_const) one_ne_zero
  exact ⟨⟨g, hm⟩, hg⟩

theorem tightness_eq : tightness (Space A) = max ℵ₀ #A :=
  le_antisymm ((tightness_le_networkWeight _).trans (network_upper A))
    (max_le (aleph0_le_tightness _) (tightness_lower A))

end TopologyByExample.PrueferFunction
