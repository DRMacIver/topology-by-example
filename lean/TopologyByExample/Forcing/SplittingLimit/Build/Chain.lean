/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Bounds

/-!
# Coherent histories of states

The state at index a describes the levels through a+1. Its data and the data
at every later index agree below that height. Reading the diagonal of the
tables therefore recovers all the levels indexed by the history.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

/-- An increasing chain of successor states. -/
structure Chain (V : Set ZFSet.{u}) [TransitiveModel V] (k L : ZFSet.{u}) : Prop where
  km : k ∈ V
  ord : k.IsOrdinal
  mem : L ∈ V
  state : ∀ a ∈ k, State V (insert a a) (apply L a)
  inc : ∀ b ∈ k, ∀ a ∈ b, Continues (insert a a) (apply L a) (apply L b)

/-- The level at a is read from the table after the step at a. -/
def diagonal (V : Set ZFSet.{u}) [TransitiveModel V] (k L : ZFSet.{u}) :=
  chart k (levels V) (fun a ↦ apply (treeOf (apply L a)) a)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {k L a b c S : ZFSet.{u}}

theorem own_level (a : ZFSet.{u}) : a ∈ insert (insert a a) (insert a a) :=
  before_last (last a)

theorem successor_le (ha : a ∈ b) (hb : b.IsOrdinal) : insert a a ⊆ b := by
  intro c hc
  rcases ZFSet.mem_insert_iff.mp hc with rfl | hc
  · exact ha
  exact hb.subset_of_mem ha hc

theorem up_to_mono (ha : a.IsOrdinal) (hb : b.IsOrdinal) (hle : a ⊆ b) :
    insert a a ⊆ insert b b :=
  fun _ hc ↦ mem_up_to hb ((isOrdinal_insert_self ha).mem hc)
    (fun _ h ↦ hle (below_last ha hc h))

theorem below_of_le (ho : k.IsOrdinal) (ha : a.IsOrdinal) (hb : b ∈ k) (hl : a ⊆ b) :
    a ∈ k := by
  rcases (ha.subset_iff_eq_or_mem (ho.mem hb)).mp hl with rfl | ha
  · exact hb
  exact ho.subset_of_mem hb ha

namespace Chain

variable (h : Chain V k L)

include h

theorem le (ha : a ∈ k) (hb : b ∈ k) (hl : a ⊆ b) :
    Continues (insert a a) (apply L a) (apply L b) := by
  rcases ((h.ord.mem ha).subset_iff_eq_or_mem (h.ord.mem hb)).mp hl with rfl | ha
  · exact .refl _ _
  exact h.inc _ hb _ ha

theorem common (ha : a ∈ k) (hb : b ∈ k) : ∃ c ∈ k, a ⊆ c ∧ b ⊆ c := by
  rcases (h.ord.mem ha).subset_total (h.ord.mem hb) with hl | hl
  · exact ⟨_, hb, hl, fun _ hm ↦ hm⟩
  exact ⟨_, ha, fun _ hm ↦ hm, hl⟩

theorem frame (ha : a ∈ k) : Frame V (insert a a) (treeOf (apply L a)) :=
  (h.state a ha).work.frame

theorem small (ha : a ∈ k) : a ∈ aleph1In V :=
  below_small (h.frame ha).small (own_level a)

theorem dm : diagonal V k L ∈ V := by
  have hm := h.mem
  refine chart_mem h.km levels_mem ?_
  unfold treeOf
  zfdef

theorem at_index (ha : a ∈ k) :
    apply (diagonal V k L) a = apply (treeOf (apply L a)) a :=
  chart_apply ha (apply_mem_codomain (h.frame ha).graph (own_level a))

theorem same (ha : a ∈ k) (hb : b ∈ k) (hl : b ∈ insert (insert a a) (insert a a)) :
    apply (diagonal V k L) b = apply (treeOf (apply L a)) b := by
  rw [h.at_index hb]
  rcases (h.ord.mem ha).subset_total (h.ord.mem hb) with hab | hba
  · exact (h.le ha hb hab).agree.same b hl
  exact ((h.le hb ha hba).agree.same b (own_level b)).symm

theorem level (ha : a ∈ k) : apply (diagonal V k L) a ∈ levels V := by
  rw [h.at_index ha]
  exact apply_mem_codomain (h.frame ha).graph (own_level a)

theorem root (ha : ∅ ∈ k) : ∅ ∈ apply (diagonal V k L) ∅ := by
  rw [h.at_index ha]
  exact (h.frame ha).root

theorem closed (a) (ha : a ∈ k) : Closed V a (apply (diagonal V k L) a) := by
  rw [h.at_index ha]
  exact (h.frame ha).closed a (own_level a)

theorem down (a) (ha : a ∈ k) (b) (hb : b ∈ k) (hl : a ⊆ b) :
    ∀ x ∈ apply (diagonal V k L) b, x ∩ a ∈ apply (diagonal V k L) a := by
  have hm := before_last (mem_up_to (h.ord.mem hb) (h.ord.mem ha) hl)
  rw [h.at_index hb, h.same hb ha hm]
  exact (h.frame hb).down a hm b (own_level b) hl

theorem onto (a) (ha : a ∈ k) (b) (hb : b ∈ k) (hl : a ⊆ b) :
    ∀ x ∈ apply (diagonal V k L) a, ∃ y ∈ apply (diagonal V k L) b, y ∩ a = x := by
  have hm := before_last (mem_up_to (h.ord.mem hb) (h.ord.mem ha) hl)
  rw [h.at_index hb, h.same hb ha hm]
  exact (h.frame hb).onto a hm b (own_level b) hl

theorem continue_succ {a : ZFSet.{u}} (hs : k = insert a a) :
    ∃ S, State V k S ∧ ∀ b ∈ k, Continues (insert b b) (apply L b) S := by
  subst k
  refine ⟨_, h.state _ (last a), fun b hb ↦ h.le hb (last a) ?_⟩
  exact below_last (h.ord.mem (last a)) hb

end Chain

end TopologyByExample.Forcing.SplittingLimit.Build
