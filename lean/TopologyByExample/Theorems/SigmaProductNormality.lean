/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SigmaProductCantorCube
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Analysis.Real.Cardinality

/-!
# Finite supports in a Cantor cube

Unit vectors converge to the origin along the cofinite filter, preventing a countable
intersection of open sets from isolating it for an uncountable index set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube

variable {ι : Type*}

/-- On an uncountable set of indices the zero function is not a Gδ point. -/
theorem not_perfectlyNormalSpace [Uncountable ι] : ¬PerfectlyNormalSpace (SigmaProduct ι) := by
  classical
  intro h
  let z : SigmaProduct ι := ⟨fun _ ↦ false,by change {i : ι | false = true}.Finite; simp⟩
  have ht : Tendsto (single : ι → SigmaProduct ι) cofinite (𝓝 z) := by
    rw [tendsto_subtype_rng,tendsto_pi_nhds]
    intro i
    apply tendsto_nhds_of_eventually_eq
    filter_upwards [eventually_cofinite_ne i] with j hj
    simp [single_apply,z,hj.symm]
  obtain ⟨U,ho,he⟩ := (isClosed_singleton (x := z)).isGδ.eq_iInter_nat
  have hf (n) : {i : ι | single i ∉ U n}.Finite :=
    ht ((ho n).mem_nhds (mem_iInter.mp (he ▸ mem_singleton _) n))
  obtain ⟨i,hi⟩ := nonempty_compl.mpr (show (⋃ n, {i : ι | single i ∉ U n}) ≠ univ from
    fun h ↦ not_countable_univ (h ▸ countable_iUnion (fun n ↦ (hf n).countable)))
  have h : single i ∈ ({z} : Set (SigmaProduct ι)) := by
    rw [he]
    exact mem_iInter.mpr fun n ↦ by_contra fun hn ↦ hi (mem_iUnion.mpr ⟨n,hn⟩)
  have hh := congrArg (fun a : SigmaProduct ι ↦ a.val i) (show single i = z from h)
  simp [z,single_apply] at hh

/-- In particular, the finite-support cube on the power set of the reals
is not perfectly normal. -/
theorem not_perfectlyNormalSpace_powerset :
    ¬PerfectlyNormalSpace (SigmaProduct (Set ℝ)) := by
  have : Uncountable (Set ℝ) :=
    Function.Injective.uncountable (f := fun x : ℝ ↦ ({x} : Set ℝ)) singleton_injective
  exact not_perfectlyNormalSpace

end TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube
