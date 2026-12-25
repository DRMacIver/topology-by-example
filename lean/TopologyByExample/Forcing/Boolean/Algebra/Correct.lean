/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Algebra.Basic
public import TopologyByExample.Forcing.Boolean.Retraction
public import Mathlib.CategoryTheory.CommSq

/-!
# Correct squares of complete embeddings

Following Brendle, a square is correct when conditions whose
projections to the common base are compatible remain compatible
in the common target. This is equivalent to an equation between
the projection maps, and persists under pasting.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open CategoryTheory BooleanForcing

namespace ForcingAlgebra

variable {A B C D E F : ForcingAlgebra.{u}}

/-- A commuting square in which compatible demands on the base can
be satisfied together. The two horizontal arrows are `i` and `l`. -/
structure Correct (i : A ⟶ B) (j : A ⟶ C) (k : B ⟶ D) (l : C ⟶ D) : Prop
    extends CommSq i j k l where
  /-- Test compatibility after projecting both conditions. -/
  meet : ∀ {b c}, retract (hom i) b ⊓ retract (hom j) c ≠ ⊥ → hom k b ⊓ hom l c ≠ ⊥

namespace Correct

variable {i : A ⟶ B} {j : A ⟶ C} {k : B ⟶ D} {l : C ⟶ D}

theorem flip (h : Correct i j k l) : Correct j i l k := by
  refine ⟨⟨h.w.symm⟩, fun hh => ?_⟩
  rw [inf_comm]
  exact h.meet (by rwa [inf_comm])

theorem base_iff {b : B} {c : C} :
    retract (hom i) b ⊓ retract (hom j) c ≠ ⊥ ↔
      b ⊓ hom i (retract (hom j) c) ≠ ⊥ := by
  rw [inf_comm b, compatible_iff, inf_comm]

/-- Projection commutes with the horizontal inclusions. -/
theorem project (h : Correct i j k l) (c : C) :
    retract (hom k) (hom l c) = hom i (retract (hom j) c) := by
  apply le_antisymm
  · rw [retract_le_iff, ← comp_apply, h.w, comp_apply]
    exact OrderHomClass.mono (hom l) (le_retract _ c)
  · rw [← disjoint_compl_right_iff, disjoint_iff, inf_comm]
    by_contra hn
    have ht := h.meet (base_iff.mpr hn)
    rw [compatible_iff, compl_inf_eq_bot] at ht
    exact ht rfl

theorem of_project (h : CommSq i j k l)
    (hp : ∀ c, retract (hom k) (hom l c) = hom i (retract (hom j) c)) :
    Correct i j k l := by
  refine ⟨h, fun hb => ?_⟩
  rw [compatible_iff, hp]
  exact base_iff.mp hb

theorem meet_iff (h : Correct i j k l) {b : B} {c : C} :
    hom k b ⊓ hom l c ≠ ⊥ ↔ retract (hom i) b ⊓ retract (hom j) c ≠ ⊥ := by
  rw [compatible_iff, h.project, base_iff]

theorem horizontal {m : B ⟶ E} {n : E ⟶ F} {p : D ⟶ F}
    (h : Correct i j k l) (g : Correct m k n p) :
    Correct (i ≫ m) j n (l ≫ p) := by
  apply of_project
  · constructor
    rw [Category.assoc, g.w, ← Category.assoc, h.w, Category.assoc]
  · intro c
    rw [comp_apply, g.project, h.project, comp_apply]

theorem vertical {m : C ⟶ E} {n : D ⟶ F} {p : E ⟶ F}
    (h : Correct i j k l) (g : Correct l m n p) :
    Correct i (j ≫ m) (k ≫ n) p :=
  (h.flip.horizontal g.flip).flip

end Correct

end ForcingAlgebra

end TopologyByExample.Forcing
