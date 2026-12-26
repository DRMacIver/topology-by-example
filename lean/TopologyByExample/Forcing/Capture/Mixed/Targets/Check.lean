/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Canonical.Recursion
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Destruction

/-!
# Uniform check names with varying greatest condition

The name of an old tree uses the top of the current pattern order.
Allowing the top as a parameter gives a single formula for all orders.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel TreePoset CaptureFormula CaptureIteration
open CaptureCanonical (definable)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n o p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- The check-name operation is uniform in the top condition. -/
theorem checked_any : Uniform.{u} fun _ _ ρ ↦ ρ 0 = check (ρ 1) (ρ 2) :=
  CaptureFormula.uniform_check

/-- The predicate of being a binary Souslin tree in the model of evaluation. -/
def souslinTest : Requirement.{u} where
  test V _ T _ _ _ := IsBinarySouslinTreeIn V T
  uniform := uniform_tree

/-- The pattern order forces that a given tree is still Souslin. -/
def Survives (V : Set ZFSet.{u}) (B L o T : ZFSet.{u}) :=
  souslinTest.Forced V B L o (check o T) (check o T) (check o T) (check o T)

/-- Survival is a single formula. -/
theorem uniform_survives : Uniform.{u} fun V _ ρ ↦ Survives V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have ht : Term.{u} fun _ _ ρ ↦ check (ρ 2) (ρ 3) := .checkName (.var 2) (.var 3)
  refine souslinTest.uniform.forced_terms (.var 0) (.var 1) (.var 2)
    (e := fun _ _ ρ ↦ let x := check (ρ 2) (ρ 3); Requirement.env x x x x) ?_
  rintro (_ | _ | _ | _) <;> exact ht

end TopologyByExample.Forcing.CaptureMarks
