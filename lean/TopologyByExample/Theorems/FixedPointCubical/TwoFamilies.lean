/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Reach
public import TopologyByExample.Theorems.FixedPointCubical.Cut

/-!
# Connectivity after avoiding two separated families

On each face choose a local potential from one of two prescriptions.
The simple mesh turns compatible local differences into a global
potential, allowing a connectivity test for the common clear edges.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Set

namespace Steps

variable {α : Type*} {s : Steps α} {q : Marks α} {C D : Set (Seg s q)} {x y z : α}

/-- All sides of this face belong to the selected family. -/
def AllSides (C : Set (Seg s q)) (f : Chosen q) : Prop :=
  ∀ e : Seg s q, s.onEdge e.val f.val → e ∈ C

theorem Agree.inter (h : Agree C x y) (h' : Agree D x y) (hg : s.Genuine q)
    (hs : s.Simple q) (hf : ∀ f, AllSides C f ∨ AllSides D f) : Agree (C ∩ D) x y := by
  classical
  intro p hp
  let u (f : Chosen q) : α → Bit := if AllSides C f then 0 else p
  have hz (e : Seg s q) (he : e ∈ C) (he' : e ∈ D) :
      s.grad p e.val.1 e.val.2 = 0 := by
    change p (s.start q e).val + p (s.stop q e).val = 0
    rw [hp e ⟨he, he'⟩, bit_double]
  have ha (e : Seg s q) (f : Chosen q) (he : s.onEdge e.val f.val) :
      (e ∈ C → s.grad (u f) e.val.1 e.val.2 = 0) ∧
      (e ∈ D → s.grad (u f) e.val.1 e.val.2 = s.grad p e.val.1 e.val.2) := by
    by_cases hc : AllSides C f
    · have hzero : s.grad (u f) e.val.1 e.val.2 = 0 := by simp [u, hc, grad, diff]
      exact ⟨fun _ ↦ hzero, fun hd ↦ hzero.trans (hz _ (hc _ he) hd).symm⟩
    have hd := (hf f).resolve_left hc e he
    rw [show u f = p from ite_eq_right hc]
    exact ⟨fun h ↦ hz e h hd, fun _ ↦ rfl⟩
  have hm : s.Compatible q u := by
    intro f g a he he'
    let e : Seg s q := ⟨a, edge_iff.mpr ⟨f, he⟩⟩
    rcases hf f with hc | hd
    · exact ((ha e f he).1 (hc _ he)).trans ((ha e g he').1 (hc _ he)).symm
    exact ((ha e f he).2 (hd _ he)).trans ((ha e g he').2 (hd _ he)).symm
  obtain ⟨b, hb⟩ := hm.exact hg hs
  have hc : Respects C b := by
    intro e he
    obtain ⟨f, hi⟩ := edge_iff.mp e.property
    exact bit_eq_of_add ((hb f _ hi).symm.trans ((ha e f hi).1 he))
  have hd : Respects D (b + p) := by
    intro e he
    obtain ⟨f, hi⟩ := edge_iff.mp e.property
    apply bit_eq_of_add
    simp only [Pi.add_apply]
    rw [add_add_add_comm]
    change s.grad b e.val.1 e.val.2 + s.grad p e.val.1 e.val.2 = 0
    rw [← hb f _ hi, (ha e f hi).2 he, bit_double]
  have hh := h' _ hd
  simp only [Pi.add_apply, h _ hc] at hh
  exact add_left_cancel hh

end Steps

end TopologyByExample.FixedPointIndex.Cubical
