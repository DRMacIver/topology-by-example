/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Crossing
public import TopologyByExample.Theorems.CellLike.PassageCorrection
public import TopologyByExample.Theorems.CellLike.OperationLifts
public import TopologyByExample.Theorems.CellLike.PassageFamilies

/-!
# The transgressive and surviving families

Apply the cochain formulas to a basis adapted to the looped
kernel. For an element coming from the kernel the passage is
corrected by a base primitive. For a complementary element
we retain the transgression.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Generators.Crossing

variable {S B E : SSet.{0}} {P : Generators} {k : S ⟶ B} {f : E ⟶ B}
  {A : P.Values B} (C : Crossing f A k) (hp : P.Starts 2)

/-- Transgression associated to a complementary vector. -/
def killed (i : A.killed.Index) : Passage C.ext.charts C.rho
    (A.killed.classes.deg i) (A.transgressions.val i) (A.killed.classes.val i) := by
  have h := C.pass hp (A.killedLift i)
  rw [A.down_killed] at h
  exact h

/-- Transgressions from the complement in the looped system. -/
def transgressive : Transgressive C.ext.charts A.killed.Index :=
  Passage.family (U := A.killed.classes) (a := A.transgressions.val) (C.killed hp)
    (A.killed.vec_starts hp.loop)

theorem transgressive_base : (C.transgressive hp).base = A.transgressions :=
  Passage.family_base (U := A.killed.classes) (a := A.transgressions.val) (C.killed hp)
    (A.killed.vec_starts hp.loop) (fun _ ↦ rfl) (fun _ ↦ rfl)

theorem transgressive_fibre : (C.transgressive hp).fibre = A.killed.classes :=
  Passage.family_fibre (U := A.killed.classes) (a := A.transgressions.val) (C.killed hp)
    (A.killed.vec_starts hp.loop)

variable (hs : Covers k)

include hp hs in
theorem survivor_exists (i : A.surviving.Index) :
    Nonempty (ClosedPass C.ext.charts C.rho i.1 (A.surviving.classes.val i)) := by
  obtain ⟨g, _⟩ := Classifier.zero_map P.loop.deg True S
  have h := (C.pass hp (A.survivingLift i)).correction C.proj g hs
    (A.surviving_zero i) (A.surviving.vec_starts hp.loop i)
  rw [A.down_surviving] at h
  exact h

/-- Closed extensions on the chosen basis of the looped kernel. -/
def survivor (i : A.surviving.Index) :
    ClosedPass C.ext.charts C.rho (A.surviving.classes.deg i)
      (A.surviving.classes.val i) :=
  (C.survivor_exists hp hs i).some

/-- Closed extension for a squarefree product of survivors. -/
def term (s : Finset A.surviving.Index) :
    ClosedPass C.ext.charts C.rho (A.surviving.classes.simple.deg s)
      (A.surviving.classes.simple.val s) :=
  (ClosedPass.monomial (U := A.surviving.classes) (C.survivor hp hs) s).some

/-- Chosen family of lifts. -/
def lifts : Lifts C.ext.charts A.surviving.classes.simple :=
  ClosedPass.lifts (U := A.surviving.classes.simple) (C.term hp hs)

theorem lifts_closed : (C.lifts hp hs).Closed := fun s ↦ (C.term hp hs s).closed

theorem lifts_along (s : Finset A.surviving.Index) :
    act C.rho ((C.lifts hp hs).classes.val s) =
      act (snd S P.loop.space) (A.surviving.classes.simple.val s) := by
  have he : (C.lifts hp hs).classes.val s = cl (C.term hp hs s).b := rfl
  rw [he]
  exact (C.term hp hs s).along

end Generators.Crossing

end TopologyByExample.CellLike
