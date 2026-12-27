/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointFilter

/-!
# The first two levels of a filter tree

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.IdealPoint

open FilterTree

namespace System

variable {D : Type} (I : System D) (F : Filter D)

/-- The root and its immediate successors. -/
def first (x : I.Domain) : Tree F := Option.toList x

/-- Collapse every nonempty branch to its first node. -/
def collapse (x : Tree F) : I.Domain := List.getLast? x

theorem left_inverse : LeftInverse (I.collapse F) (I.first F) := by
  intro x
  cases x <;> rfl

theorem collapse_cone (d : D) {x : Tree F} (hx : x ∈ cone (FilterTree.ext d [])) :
    I.collapse F x = I.point d := by
  obtain ⟨l, rfl⟩ := hx
  exact List.getLast?_append_cons l d []

variable (h : ∀ A, I.Small A ↔ Aᶜ ∈ F)
include h

theorem continuous_first : Continuous (I.first F) := by
  apply continuous_def.mpr
  intro U hu
  apply I.isOpen_iff.mpr
  intro hp
  apply (h _).mpr
  have hn : ([] : Tree F) ∈ U := hp
  filter_upwards [FilterTree.isOpen_iff.mp hu [] hn] with d hd
  exact fun he ↦ he (hd (self_mem_cone _))

theorem continuous_collapse : Continuous (I.collapse F) := by
  apply continuous_def.mpr
  intro U hu
  apply FilterTree.isOpen_iff.mpr
  intro x hx
  by_cases hz : x = ([] : Tree F)
  · subst x
    have hs := (h _).mp (I.isOpen_iff.mp hu hx)
    filter_upwards [hs] with d hd y hy
    exact show I.collapse F y ∈ U by rw [I.collapse_cone F d hy]; exact not_not.mp hd
  obtain ⟨d, hd⟩ := exists_ext (s := ([] : Tree F)) (t := x) List.nil_suffix hz
  exact Eventually.of_forall fun a y hy ↦ by
    have hy' := cone_subset hd (cone_subset (ext_mem_cone a x) hy)
    change I.collapse F y ∈ U
    rw [I.collapse_cone F d hy', ← I.collapse_cone F d hd]
    exact hx

theorem embedding : IsEmbedding (I.first F) :=
  (I.left_inverse F).isEmbedding (I.continuous_collapse F h) (I.continuous_first F h)

end System

end TopologyByExample.IdealPoint
