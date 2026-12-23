/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureCanonical.Recursion
public import TopologyByExample.Forcing.CaptureMarks.Destruction
import all TopologyByExample.Forcing.Layer009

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

open CaptureCanonical (function rangeTerm rest)

private theorem checked_graph : Uniform.{u} fun _ _ ρ ↦ ρ 0 = ZFSet.prod (ρ 1) {ρ 2} := by
  refine by_members₂ (f := fun _ _ a b ↦ ZFSet.prod a {b})
    (fun _ _ _ ha _ hb ↦ prod_mem ha (singleton_mem hb)) ?_
  simp only [ZFSet.mem_prod, ZFSet.mem_singleton, exists_eq_left]
  uform

private theorem checked_approx : Uniform.{u} fun _ _ ρ ↦
    IsWfRecApprox (checkStep (ρ 1)) (ρ 0) := by
  unfold IsWfRecApprox ZFSet.IsTransitive checkStep
  uform [function, Term.domain, Term.value]
  exact ⟨fun _ _ ρ hρ ↦ prod_mem (ran_mem (restrict_mem (hρ 1) (hρ 0))) (singleton_mem (hρ 2)),
    app₃ (R := fun _ _ z x y ↦ z = ZFSet.prod x {y}) checked_graph (.var 0)
      (rangeTerm (rest (.var 2) (.var 1))) (.var 3)⟩

/-- The check-name operation is uniform in the top condition. -/
theorem checked_any : Uniform.{u} fun _ _ ρ ↦ ρ 0 = check (ρ 1) (ρ 2) := by
  have he : Uniform.{u} fun V _ ρ ↦ ∃ f ∈ V,
      IsWfRecApprox (checkStep (ρ 1)) f ∧ ρ 2 ∈ dom f ∧ ρ 0 = apply f (ρ 2) := by
    uform [Term.domain, Term.value]
    exact checked_approx.reindex (fun | 0 => 0 | _ => 2)
  refine he.of_iff fun V _ ρ hρ ↦ ?_
  refine ⟨fun ⟨f, _, hf, ha, hh⟩ ↦ hh.trans (hf.apply_eq ha), fun h ↦ ?_⟩
  obtain ⟨f, hf, ha, hx⟩ := exists_wfRecApprox_mem
    (fun _ _ _ hr ↦ prod_mem (ran_mem hr) (singleton_mem (hρ 1)))
    (definable3_checkStep (hρ 1)) (hρ 2)
  exact ⟨_, hf, ha, hx, h.trans (ha.apply_eq hx).symm⟩

/-- The predicate of being a binary Souslin tree in the model of evaluation. -/
def souslinTest : Requirement.{u} where
  test V _ T _ _ _ := IsBinarySouslinTreeIn V T
  uniform := uniform_tree

/-- The pattern order forces that a given tree is still Souslin. -/
def Survives (V : Set ZFSet.{u}) (B L o T : ZFSet.{u}) :=
  souslinTest.Forced V B L o (check o T) (check o T) (check o T) (check o T)

/-- Survival is a single formula. -/
theorem uniform_survives : Uniform.{u} fun V _ ρ ↦ Survives V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have he : Uniform.{u} fun V _ ρ ↦ ∃ x ∈ V, x = check (ρ 2) (ρ 3) ∧
      souslinTest.Forced V (ρ 0) (ρ 1) (ρ 2) x x x x :=
    ex ((checked_any.reindex (fun | 0 => 0 | 1 => 3 | _ => 4)).and
      (CaptureCanonical.forced souslinTest 1 2 3 0 0 0 0))
  exact he.of_iff fun _ _ _ hρ ↦ ⟨fun ⟨_, _, rfl, h⟩ ↦ h, fun h ↦
    ⟨_, check_mem (hρ 2) (hρ 3), rfl, h⟩⟩

end TopologyByExample.Forcing.CaptureMarks
