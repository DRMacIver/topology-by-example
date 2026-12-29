/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Bars
public import TopologyByExample.Theorems.FixedPointCubical.Adjustment
public import TopologyByExample.Theorems.FixedPointCubical.ClearAll

/-!
# Edges cleared by supported slides

Protect previously cleared edges by subtracting their compact union
from the support. Moving a new edge off the obstruction is equivalent
to moving the obstruction away by the inverse change.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Steps
open scoped Topology

variable {S O U V B : Set Pt} {a b x y : Pt} {h r t u : ℝ} {i j k : Axis}

namespace Tiling

variable (A : Tiling S h) {C D : Set A.E} {e d : A.E} {p q : A.N}

/-- A region allowing moves everywhere on the wall except at the anchors. -/
structure Room (O : Set Pt) (p q : A.N) : Prop where
  open_region : IsOpen O
  left : A.pt p ∉ O
  right : A.pt q ∉ O
  covers : ∀ x ∈ S, x ≠ A.pt p → x ≠ A.pt q → x ∈ O

/-- The region left after protecting all edges in the given family. -/
def free (O : Set Pt) (C : Set A.E) := O \ A.graph C

/-- Each designated edge misses the forbidden compactum. -/
def Clear (B : Set Pt) (C : Set A.E) : Prop := ∀ e ∈ C, A.bar e ⊆ Bᶜ

/-- The indicated edges can be cleared by one ambient change of the wall. -/
def Possible (O B : Set Pt) (C : Set A.E) : Prop :=
  ∃ g : Pt ≃ₜ Pt, Slide O S g ∧ A.Clear (g '' B) C

theorem slide_fixed {g : Pt ≃ₜ Pt} (hg : Slide O S g) (hx : x ∉ O) (hb : x ∉ B) :
    x ∉ g '' B := by
  rintro ⟨y, hy, he⟩
  exact hb (g.injective (he.trans (hg.support.fix hx).symm) ▸ hy)

theorem possibles (hp : A.Possible O B D) (hc : C ⊆ D) : A.Possible O B C := by
  obtain ⟨g, hg, hd⟩ := hp
  exact ⟨g, hg, fun e he ↦ hd e (hc he)⟩

theorem open_free (ho : IsOpen O) (C : Set A.E) : IsOpen (A.free O C) :=
  ho.sdiff (A.graph_compact C).isClosed

theorem cleared {g u : Pt ≃ₜ Pt} (hg : Slide O S g) (hc : A.Clear (g '' B) C)
    (hu : Slide (A.free O C) S u) (ht : MapsTo u (A.bar e) (g '' B)ᶜ) :
    A.Possible O B (insert e C) := by
  refine ⟨g.trans u.symm, hg.trans (hu.symm.mono sdiff_subset), fun d hd x hx ↦ ?_⟩
  have he : u x ∉ g '' B := by
    rcases mem_insert_iff.mp hd with h | h
    · subst d
      exact ht hx
    have hx' : x ∈ A.graph C := mem_biUnion h hx
    rw [hu.support.fix (show x ∉ A.free O C from fun h ↦ h.2 hx')]
    exact hc _ h hx
  rintro ⟨y, hy, rfl⟩
  rw [Homeomorph.trans_apply, u.apply_symm_apply] at he
  exact he (mem_image_of_mem _ hy)

theorem reached (hc : A.Clear B C) {v : A.N} (hn : A.pt p ∉ B)
    (hv : Agree C p.val v.val) : A.pt v ∉ B := by
  classical
  let f (w : A.Sites) : Bit := if w.val ∈ B then 1 else 0
  have hf : Respects C f := by
    intro e he
    have hl : A.pt (A.foot e) ∉ B := hc _ he (A.bar_left _)
    have hr : A.pt (A.head e) ∉ B := hc _ he (A.bar_right _)
    change (if A.pt (A.foot e) ∈ B then (1 : Bit) else 0) =
      (if A.pt (A.head e) ∈ B then 1 else 0)
    rw [ite_eq_right hl, ite_eq_right hr]
  intro ht
  have he := hv f hf
  change (if A.pt p ∈ B then (1 : Bit) else 0) = (if A.pt v ∈ B then 1 else 0) at he
  rw [ite_eq_right hn, ite_eq_left ht] at he
  exact zero_ne_one he

end Tiling

end TopologyByExample.FixedPointIndex.Cubical
