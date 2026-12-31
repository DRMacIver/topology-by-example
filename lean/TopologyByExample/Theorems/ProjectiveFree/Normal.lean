/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveFree.BinaryCodes

/-!
# Normality and splitting after binary projection

Projection preserves restrictions and extensions. Integer splitting
still gives both immediate binary successors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveFree

open SuslinLine

open OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {f : Ω → Row} {E : Encoding}

/-- Projected letters have the two required values. -/
theorem binary (x : nodes E f) (i : OmegaOne) (hi : i < height x) :
    x.val i = -1 ∨ x.val i = 1 := by
  obtain ⟨u,rfl⟩ := onto E f x
  rw [height_node] at hi
  change project E f u i = -1 ∨ project E f u i = 1
  rw [entry hi]
  unfold Encoding.letter
  split
  · exact Or.inr rfl
  exact Or.inl rfl

/-- Padding starts precisely at the height of the node. -/
theorem zero (x : nodes E f) (i : OmegaOne) (hi : height x ≤ i) : x.val i = 0 := by
  obtain ⟨u,rfl⟩ := onto E f x
  rw [height_node] at hi
  exact padding hi

variable (hf : Free f)

include hf

/-- Initial segments of projected nodes remain in the tree. -/
theorem initial (x : nodes E f) (a : OmegaOne) (ha : a ≤ height x) :
    ∃ s, height s = a ∧ IsPrefix height s x := by
  obtain ⟨u,rfl⟩ := onto E f x
  rw [height_node] at ha
  have hl := levels.symm_apply_le.mpr ha
  obtain ⟨m,hm⟩ := hf.mono (inTree_row u.1 u.2) hl
  exact ⟨node E f (levels.symm a,m),(height_node E _ _).trans (levels.apply_symm_apply a),
    node_prefix ⟨hl,hm⟩⟩

/-- There are extensions at every higher level. -/
theorem normal (x : nodes E f) (a : OmegaOne) (ha : height x ≤ a) :
    ∃ s, height s = a ∧ IsPrefix height x s := by
  rcases ha.eq_or_lt with h | h
  · exact ⟨x,h,le_rfl,fun _ _ ↦ rfl⟩
  obtain ⟨u,rfl⟩ := onto E f x
  rw [height_node] at h
  have hl := levels.lt_symm_apply.mpr h
  obtain ⟨n,hn⟩ := hf.extend _ _ hl u.2
  exact ⟨node E f (levels.symm a,n),(height_node E _ _).trans (levels.apply_symm_apply a),
    node_prefix ⟨hl.le,hn⟩⟩

/-- Integer successors supply each immediate binary successor. -/
theorem split (x : nodes E f) (e : ℤ) (he : e = -1 ∨ e = 1) :
    ∃ s, height s = Order.succ (height x) ∧ IsPrefix height x s ∧ s.val (height x) = e := by
  obtain ⟨u,rfl⟩ := onto E f x
  obtain ⟨k,hk⟩ := E.realize he
  obtain ⟨a,n,ha,hp,hv⟩ := hf.split u.1 u.2 k
  have h := node_prefix (E := E) (f := f) (u := u) (v := (a,n)) ⟨ha.le,hp⟩
  have hu : height (node E f u) < height (node E f (a,n)) := by
    rw [height_node,height_node]
    exact levels.strictMono ha
  obtain ⟨s,hs,ht⟩ := initial hf _ _ (Order.succ_le_of_lt hu)
  have hlt := (Order.lt_succ _).trans_eq hs.symm
  refine ⟨s,hs,⟨hlt.le,fun i hi ↦ (h.2 i hi).trans (ht.2 i (hi.trans hlt)).symm⟩,?_⟩
  rw [ht.2 _ hlt,height_node]
  change project E f (a,n) (levels u.1) = e
  rw [entry (levels.strictMono ha)]
  simpa only [levels.symm_apply_apply,hv] using hk

end TopologyByExample.ProjectiveFree
