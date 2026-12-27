/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.TaggedRowsOrdinals
public import TopologyByExample.Spaces.TaggedRowsBasic

/-!
# Reading countable assignments and captured patterns

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.TaggedRows

open _root_.TopologyByExample.Forcing.ThinBranch

open CohenSymmetry TopologyByExample.TaggedRows

variable {A J : Type} {D I : ZFSet.{0}} (d : Coding A D) (e : Coding J I)

theorem small_imp {F : ZFSet.{0}} (hf : Small Set.univ ZFSet.omega I D F) (a : A) :
    {i | ZFSet.pair (d.enc a) (e.enc i) ∈ F}.Countable := by
  obtain ⟨S, -, hs, hc, ht⟩ := hf _ (d.mem a)
  exact (counted e hs hc).mono fun i h ↦ ht _ (e.mem i) h

theorem small_coded {F : A → Set J} (h : ∀ a, (F a).Countable) :
    Small Set.univ ZFSet.omega I D (encode d e fun a i ↦ i ∈ F a) := by
  intro x hx
  obtain ⟨a, rfl⟩ := d.onto _ hx
  refine ⟨e.image (F a), Set.mem_univ _, e.image_sub _, (count_iff e _).mpr (h a), ?_⟩
  intro y hy h
  obtain ⟨i, rfl⟩ := e.onto _ hy
  exact e.mem_image.mpr ((mem_encode d e _ _ _).mp h)

variable [LinearOrder J] (he : ∀ i j, e.enc i ∈ e.enc j ↔ i < j)
  {W : ZFSet.{0}} {s : A → Set J} (hw : ∀ a i, ZFSet.pair (d.enc a) (e.enc i) ∈ W ↔ i ∈ s a)
include he hw

theorem capture_iff : Capture Set.univ ZFSet.omega I D W ↔ Captures s := by
  constructor
  · intro h F hf
    obtain ⟨R, -, hr, hcr, S, -, hs, hcs, ht, hm⟩ :=
      h _ (Set.mem_univ _) (small_coded d e hf)
    refine ⟨d.pre R, counted d hr hcr, e.pre S, counted e hs hcs,
      fun r h i hi ↦ ht _ h _ (e.mem i) ((mem_encode d e _ _ _).mpr hi), fun a ↦ ?_⟩
    obtain ⟨x, hx, y, hy, h⟩ := hm _ (d.mem a)
    obtain ⟨r, rfl⟩ := d.onto _ (hr hx)
    obtain ⟨j, rfl⟩ := e.onto _ hy
    refine ⟨r, hx, j, fun i hi ↦ ?_⟩
    rw [← hw, ← hw, ← he]
    exact h _ hi
  intro h F _ hf
  obtain ⟨R, hr, S, hs, ht, hm⟩ := h _ (small_imp d e hf)
  refine ⟨d.image R, Set.mem_univ _, d.image_sub _, (count_iff d _).mpr hr,
    e.image S, Set.mem_univ _, e.image_sub _, (count_iff e _).mpr hs, ?_, ?_⟩
  · intro x hx y hy hh
    obtain ⟨r, rfl⟩ := d.onto _ (d.image_sub _ hx)
    obtain ⟨i, rfl⟩ := e.onto _ hy
    exact e.mem_image.mpr (ht _ (d.mem_image.mp hx) hh)
  intro x hx
  obtain ⟨a, rfl⟩ := d.onto _ hx
  obtain ⟨r, hr, j, h⟩ := hm a
  refine ⟨_, d.mem_image.mpr hr, _, e.mem j, fun y hy ↦ ?_⟩
  obtain ⟨i, rfl⟩ := e.onto _ (e.image_sub _ hy)
  rw [hw, hw, he]
  exact h i (e.mem_image.mp hy)

end TopologyByExample.Forcing.TaggedRows
