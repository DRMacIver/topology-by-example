/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CrossingBasis
public import TopologyByExample.Theorems.CellLike.ValuesDescent

/-!
# Descent of the next realization

The surviving family restricts to the chosen basis in the
second factor. Its simple family equals the family computed
by transgression comparison, since the restriction detects
equality. This gives the free module basis for the next
realization.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

theorem act_snd_injective {S : SSet.{0}} (s : Simplex 0 ⟶ S) (X : SSet.{0}) :
    Injective (act (snd S X)) := by
  intro x y h
  have he := congrArg (act (lift (toPoint X ≫ s) (𝟙 X))) h
  rwa [← act_comp, ← act_comp, lift_snd, act_id, act_id] at he

namespace Generators.Crossing

variable {S B E : SSet.{0}} {P : Generators} {k : S ⟶ B} {f : E ⟶ B}
  {A : P.Values B} (C : Crossing f A k) (hp : P.Starts 2)

variable (hs : Covers k)

/-- The chosen lifts of the linear basis of the surviving part. -/
def linear : Family E A.surviving.Index where
  deg i := i.1
  val i := cl (C.survivor hp hs i).b
  pure i := (C.survivor hp hs i).extension.pure.on_cl

theorem linear_pull : (C.linear hp hs).pull C.rho =
    A.surviving.classes.pull (snd S P.loop.space) :=
  Family.ext (fun _ ↦ rfl) fun i ↦ (C.survivor hp hs i).along

theorem linear_block : (C.linear hp hs).pull C.rho =
    A.surviving.family (P.loop.universal.pull (snd S P.loop.space)) :=
  C.linear_pull hp hs

theorem linear_simple (hi : Injective (act C.rho)) :
    (C.linear hp hs).simple = (C.lifts hp hs).classes := by
  have he : (C.linear hp hs).simple.pull C.rho = (C.lifts hp hs).classes.pull C.rho := by
    rw [← Family.simple_pull, C.linear_pull, Family.simple_pull]
    exact Family.ext (fun _ ↦ rfl) fun s ↦ (C.lifts_along hp hs s).symm
  exact Family.ext (fun _ ↦ rfl) fun i ↦ hi (congrArg (fun W ↦ W.val i) he)

theorem linear_independent (s : Simplex 0 ⟶ S) (n : ℕ) :
    (C.linear hp hs).Independent n := by
  apply Family.independent_of_pull (g := C.rho)
  rw [C.linear_block]
  exact A.surviving.independent _ ((act_snd_injective s _).comp (P.loop.universal_injective n))

end Generators.Crossing

end TopologyByExample.CellLike
