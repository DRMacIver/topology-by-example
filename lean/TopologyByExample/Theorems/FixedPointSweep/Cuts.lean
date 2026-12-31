/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.TilingGrid
import Mathlib.Data.Set.Finite.Lemmas
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.Linarith

/-!
# Finite sets of coordinate cuts

A cut through the working interval is itself a zero-dimensional
piece. The other points belong to the interiors of the consecutive
intervals between cuts. Products give the elementary rectangles.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

/-- Coordinate cuts including the ends of the working interval. -/
structure Cuts where
  /-- Positions at which a cut is made. -/
  pos : Set ℝ
  /-- Only finitely many cuts are needed. -/
  finite : pos.Finite
  /-- Left endpoint. -/
  left : -(1 / 4 : ℝ) ∈ pos
  /-- Right endpoint. -/
  right : (1 / 4 : ℝ) ∈ pos

namespace Cuts

variable {m : ℕ} {F : Cuts} {A B C : Panel m} {x : V m}

/-- Each endpoint is a cut. -/
def Aligned (F : Cuts) (A : Panel m) : Prop := ∀ i, A.lo i ∈ F.pos ∧ A.hi i ∈ F.pos

/-- An aligned box with no additional cut in any open coordinate interval. -/
def Elementary (F : Cuts) (A : Panel m) : Prop :=
  F.Aligned A ∧ ∀ i, ∀ t ∈ F.pos, t ≤ A.lo i ∨ A.hi i ≤ t

theorem finite_aligned (F : Cuts) (m : ℕ) : {A : Panel m | F.Aligned A}.Finite := by
  let U := {x : V m | ∀ i, x i ∈ F.pos}
  have hf : U.Finite := Set.Finite.pi' (fun _ ↦ F.finite)
  let f (A : Panel m) := (A.lo, A.hi)
  have hi : Injective f := fun _ _ h ↦ Panel.ext (congrArg Prod.fst h) (congrArg Prod.snd h)
  apply ((hf.prod hf).preimage hi.injOn).subset
  exact fun A h ↦ ⟨fun i ↦ (h i).1, fun i ↦ (h i).2⟩

theorem interval (F : Cuts) {t : ℝ} (hl : -(1 / 4 : ℝ) ≤ t) (hu : t ≤ 1 / 4) :
    ∃ a b, a ≤ t ∧ t ≤ b ∧ a ∈ F.pos ∧ b ∈ F.pos ∧
      (a < b → a < t ∧ t < b) ∧ ∀ c ∈ F.pos, c ≤ a ∨ b ≤ c := by
  obtain ⟨a, ⟨ha, hat⟩, hmax⟩ := Set.exists_max_image (F.pos ∩ Iic t) id
    (F.finite.inter_of_left _) ⟨_, F.left, hl⟩
  obtain ⟨b, ⟨hb, htb⟩, hmin⟩ := Set.exists_min_image (F.pos ∩ Ici t) id
    (F.finite.inter_of_left _) ⟨_, F.right, hu⟩
  refine ⟨a, b, hat, htb, ha, hb, fun h ↦ ?_, fun c hc ↦ ?_⟩
  · exact ⟨lt_of_not_ge fun ht ↦ h.not_ge (hmin a ⟨ha, ht⟩),
      lt_of_not_ge fun ht ↦ h.not_ge (hmax b ⟨hb, ht⟩)⟩
  · exact (le_total c t).imp (fun ht ↦ hmax c ⟨hc, ht⟩) (fun ht ↦ hmin c ⟨hc, ht⟩)

theorem cover (F : Cuts) (hx : x ∈ cube m) : ∃ A, F.Elementary A ∧ x ∈ A.core := by
  have hh := mem_cube.mp hx
  choose a b h using fun i ↦ F.interval (hh i).1 (hh i).2
  let A : Panel m := ⟨a, b, fun i ↦ (h i).1.trans (h i).2.1⟩
  exact ⟨A, ⟨fun i ↦ ⟨(h i).2.2.1, (h i).2.2.2.1⟩, fun i ↦ (h i).2.2.2.2.2⟩,
    ⟨fun i ↦ (h i).1, fun i ↦ (h i).2.1⟩,
    fun i hi ↦ (h i).2.2.2.2.1 (Panel.mem_axes.mp hi)⟩

end Cuts

end TopologyByExample.FixedPointIndex.Sweep
