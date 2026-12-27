/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.SubspaceCells

/-!
# Extending a finite subspace by one vector

A finite obstacle excludes finitely many possibilities for the new vector.
This permits perturbing each finite subspace in a prescribed neighbourhood,
including perturbations that keep a specified obstacle disjoint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

namespace Window

/-- Add one vector to the span. -/
def step (T : Window) (x : V) : Window :=
  ⟨enlarge T.val x, (T.property.union (T.property.image (· + x))).subset (by
    rintro y (hy | hy)
    · exact .inl hy
    · exact .inr ⟨y + x, hy, by simp [add_assoc, ZModModule.add_self]⟩)⟩

theorem mem_step (T : Window) (x : V) : x ∈ (T.step x).val :=
  .inr (by rw [ZModModule.add_self]; exact T.val.zero_mem)

theorem le_step (T : Window) (x : V) : T.val ≤ (T.step x).val :=
  fun _ hy ↦ .inl hy

theorem step_le {T : Window} {x : V} {W : Flat} (ht : T.val ≤ W) (hx : x ∈ W) :
    (T.step x).val ≤ W := by
  rintro y (hy | hy)
  · exact ht hy
  · exact (W.add_mem_iff_left hx).mp (ht hy)

/-- The finite set of vectors to avoid when adding to the sample. -/
def barrier (T : Window) (B : Set V) : Set V :=
  (T.val : Set V) ∪ (B + (T.val : Set V))

theorem barrier_finite (T : Window) {B : Set V} (hf : B.Finite) :
    (T.barrier B).Finite := T.property.union (hf.add T.property)

theorem step_disjoint {T : Window} {x : V} {B : Set V}
    (hd : Disjoint (T.val : Set V) B) (hx : x ∉ T.barrier B) :
    Disjoint ((T.step x).val : Set V) B := by
  apply disjoint_left.mpr
  rintro y (hy | hy) hm
  · exact disjoint_left.mp hd hy hm
  · exact hx (.inr ⟨y, hm, y + x, hy, by
      change y + (y + x) = x
      rw [← add_assoc, ZModModule.add_self, zero_add]⟩)

end Window

theorem cell_pair {W : Flat} {D : Set V} (hw : (W : Set V).Infinite)
    (hf : D.Finite) {U : Set (cell W D)} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ f ∈ Subtype.val '' U, ∃ g ∈ Subtype.val '' U, f ≠ g := by
  classical
  obtain ⟨T, B, ht, _, hb, hd, hs⟩ := cell_basis hf ho hn
  obtain ⟨x, hx, hx'⟩ := hw.exists_notMem_finite (T.barrier_finite hb)
  refine ⟨_, hs T.val le_rfl ht hd, _,
    hs _ (T.le_step x) (Window.step_le ht hx) (Window.step_disjoint hd hx'), fun he ↦ ?_⟩
  have h := (fullCode_iff _ _).mpr (T.mem_step x)
  rw [← he, fullCode_iff] at h
  exact hx' (.inl h)

end TopologyByExample.ConnectedCuts.Boolean
