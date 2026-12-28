/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermDense
public import Mathlib.Logic.Equiv.Prod

/-!
# Simultaneous transpositions

Use one distinguished point per block. Swapping this point with a
chosen one in its block records a whole function by one permutation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Equiv

namespace Data

variable {J K : Type} (d : Data) (e : J × K ≃ d.I) (a : K)

/-- Swap a fixed symbol with a prescribed symbol on each block. -/
def blocks (f : J → K) : Perm d.I := by
  classical
  exact e.symm.trans ((prodCongrRight fun j ↦ swap a (f j)).trans e)

theorem blocks_apply [DecidableEq K] (f : J → K) (j : J) (t : K) :
    d.blocks e a f (e (j, t)) = e (j, swap a (f j) t) := by
  simp only [blocks, trans_apply, symm_apply_apply, prodCongrRight_apply]
  congr 4
  exact Subsingleton.elim _ _

/-- Sample a permutation at the distinguished points. -/
def sample (g : Perm d.I) (j : J) : K := (e.symm (g (e (j, a)))).2

@[simp] theorem sample_blocks (f : J → K) : d.sample e a (d.blocks e a f) = f := by
  classical
  funext j
  simp [sample, blocks_apply]

theorem blocks_countable {f : J → K} (h : {j | f j ≠ a}.Countable) :
    (moved (d.blocks e a f)).Countable := by
  classical
  refine ((h.image (fun j ↦ e (j, a))).union (h.image (fun j ↦ e (j, f j)))).mono ?_
  intro i hi
  obtain ⟨⟨j, t⟩, rfl⟩ := e.surjective i
  change d.blocks e a f (e (j, t)) ≠ _ at hi
  rw [blocks_apply] at hi
  have hj : f j ≠ a := by
    intro he
    exact hi (by simp [he])
  rcases eq_or_eq_of_swap_apply_ne_self
      (show swap a (f j) t ≠ t from fun h ↦ hi (by rw [h])) with rfl | ht
  · exact Or.inl ⟨j, hj, rfl⟩
  · exact Or.inr ⟨j, hj, by rw [ht]⟩

theorem sample_countable {g : Perm d.I} (h : (moved g).Countable) :
    {j | d.sample e a g j ≠ a}.Countable := by
  have hr : ((fun x ↦ (e.symm x).1) '' moved g).Countable := h.image _
  apply hr.mono
  intro j hj
  refine ⟨e (j, a), ?_, by simp⟩
  intro he
  exact hj (by simp [sample, he])

end Data

end TopologyByExample.PointwisePerm
