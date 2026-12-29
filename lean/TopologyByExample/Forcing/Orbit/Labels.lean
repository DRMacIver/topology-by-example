/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitProduct.Action
public import TopologyByExample.Forcing.OrbitTree.Basic

/-!
# The permutations at the individual stages

The first coordinate sees the full change of the branch. Each later
coordinate sees just its effect outside a prescribed set of ordinals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {R D π N z j e C A p q i α β g h : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V W
local notation "κ" => aleph2In V

/-- At stage zero permute the tree conditions, and otherwise permute the factors. -/
@[expose] def labels (V : Set ZFSet.{u}) [TransitiveModel V]
    (π e C β g : ZFSet.{u}) : ZFSet.{u} := open Classical in
  if β = ∅ then apply π g else
    OrbitProduct.shift (aleph1In V) (finSubsetsIn V (aleph1In V)) e (g \ apply C β)

theorem labels_zero (π e C g : ZFSet.{u}) : labels V π e C ∅ g = apply π g := by
  simp [labels]

theorem labels_later (hb : β ≠ ∅) (π e C g : ZFSet.{u}) :
    labels V π e C β g = OrbitProduct.shift W Γ e (g \ apply C β) := by
  simp [labels, hb]

theorem off_mem (hg : g ∈ Γ) (X : ZFSet.{u}) : g \ X ∈ Γ :=
  mem_finSubsetsIn_of_subset aleph1In_mem hg fun _ h ↦ (ZFSet.mem_sdiff.mp h).1

/-- Data determining the label permutations. -/
structure Layout (V : Set ZFSet.{u}) [TransitiveModel V] (R D π N z j e C : ZFSet.{u}) : Prop where
  start : OrbitTree.Start V R D π N z j
  codes : OrbitProduct.Codes V e
  sets : C ∈ V

namespace Layout

variable (l : Layout V R D π N z j e C)

include l in
theorem func (hg : g ∈ Γ) (β : ZFSet.{u}) : ZFSet.IsFunc W W (labels V π e C β g) := by
  by_cases hb : β = ∅
  · rw [hb, labels_zero]
    exact l.start.func g hg
  rw [labels_later hb]
  exact l.codes.func (off_mem hg _)

include l in
theorem top (hg : g ∈ Γ) (β : ZFSet.{u}) : apply (labels V π e C β g) ∅ = ∅ := by
  by_cases hb : β = ∅
  · rw [hb, labels_zero]
    exact l.start.top g hg
  rw [labels_later hb]
  exact l.codes.top (off_mem hg _)

theorem off_empty (hs : g ⊆ h) : g \ h = ∅ :=
  (ZFSet.eq_empty _).mpr fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).2 (hs (ZFSet.mem_sdiff.mp hx).1)

include l in
theorem fixed (hb : β ≠ ∅) (hs : g ⊆ apply C β) (hi : i ∈ W) :
    apply (labels V π e C β g) i = i := by
  rw [labels_later hb, off_empty hs]
  exact l.codes.id hi

include l in
theorem id (β : ZFSet.{u}) (hi : i ∈ W) : apply (labels V π e C β ∅) i = i := by
  by_cases hb : β = ∅
  · rw [hb, labels_zero]
    exact l.start.id i hi
  exact l.fixed hb (ZFSet.empty_subset _) hi

include l in
theorem mul (hg : g ∈ Γ) (hh : h ∈ Γ) (β : ZFSet.{u}) (hi : i ∈ W) :
    apply (labels V π e C β g) (apply (labels V π e C β h) i) =
      apply (labels V π e C β (add g h)) i := by
  by_cases hb : β = ∅
  · simp only [hb, labels_zero]
    exact l.start.mul g hg h hh i hi
  simp only [labels_later hb, add_sdiff]
  exact l.codes.mul (off_mem hg _) (off_mem hh _) hi

end Layout

end TopologyByExample.Forcing.Orbit
