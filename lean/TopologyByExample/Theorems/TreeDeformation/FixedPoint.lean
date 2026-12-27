/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TreeDeformation.Nerve
public import TopologyByExample.Theorems.TreeDeformation.Proper
public import TopologyByExample.Theorems.TreeDeformation.Invariant
public import TopologyByExample.Theorems.PathToArc
import Mathlib.Tactic.Linarith

/-!
# Fixed points for deformations of tree-like continua

We prove the path-component theorem and the deformation corollary of
C. L. Hagopian, The fixed-point property for deformations of tree-like continua,
Fundamenta Mathematicae 155 (1998), Theorem 1.2 and Corollary 1.3.
The argument uses short directed steps and a Baire category bound on folding,
with integer potentials and minimal closed sets providing a trapping argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.TreeDeformation

open scoped unitInterval

lemma tracks_of_no_fixed_point {X : Type*} [MetricSpace X] [CompactSpace X] [Nonempty X]
    {f : X → X} (hf : Continuous f) (hj : ∀ x, Joined x (f x)) (hn : ∀ x, f x ≠ x) :
    Nonempty (Motion X) := by
  have hi (x : X) : ∃ p : Path x (f x), Injective p := by
    obtain ⟨p⟩ := hj x
    obtain ⟨q, hq, -⟩ := PathLoopErasure.path_contains_injective p (hn x).symm
    exact ⟨q, hq⟩
  choose p hp using hi
  have hdist : Continuous fun x => dist x (f x) := continuous_id.dist hf
  obtain ⟨y, -, hy⟩ := isCompact_univ.exists_isMinOn univ_nonempty hdist.continuousOn
  have hd : 0 < dist y (f y) := dist_pos.mpr (hn y).symm
  refine ⟨⟨f, hf, dist y (f y) / 21, by linarith, ?_, fun x => p x,
    fun x => (p x).continuous, hp, fun x => (p x).source, fun x => (p x).target⟩⟩
  intro x
  have h : dist y (f y) ≤ dist x (f x) := hy (mem_univ x)
  linarith

variable {X : Type*} [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X]
    [CompactSpace X] [Nonempty X]

/-- The splitting property suffices for fixed points of maps preserving path components. -/
theorem fixedPoint_of_split (hs : Split X) {f : X → X}
    (hf : Continuous f) (hj : ∀ x, Joined x (f x)) : ∃ x, f x = x := by
  let := TopologicalSpace.metrizableSpaceMetric X
  by_contra! hn
  obtain ⟨M⟩ := tracks_of_no_fixed_point hf hj hn
  obtain ⟨S, hS⟩ := M.exists_minimal
  obtain ⟨C, hne, hproper⟩ := Motion.proper_trap hs hS
  exact hproper fun _ hx => (hS.le_of_le (C.stable hs hS.prop hne) inter_subset_left hx).2

variable [PreconnectedSpace X]

/-- A continuous self-map preserving path components of a tree-like compactum
has a fixed point. -/
theorem fixedPoint (ht : TreeLike.HasTreeRefinements X) {f : X → X}
    (hf : Continuous f) (hj : ∀ x, Joined x (f x)) : ∃ x, f x = x :=
  fixedPoint_of_split (split_of_tree ht) hf hj

/-- A deformation of a tree-like continuum has a fixed point. -/
theorem deformation (ht : TreeLike.HasTreeRefinements X) {H : X × I → X}
    (hc : Continuous H) (h₀ : ∀ x, H (x, 0) = x) : ∃ x, H (x, 1) = x := by
  apply fixedPoint ht (f := fun x => H (x, 1)) (hc.comp (continuous_id.prodMk continuous_const))
  intro x
  exact ⟨⟨⟨fun t => H (x, t), hc.comp (continuous_const.prodMk continuous_id)⟩, h₀ x, rfl⟩⟩

end TopologyByExample.TreeDeformation
