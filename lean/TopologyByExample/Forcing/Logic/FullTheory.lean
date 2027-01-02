/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.FullSets
public import TopologyByExample.Forcing.Logic.Schemas

/-!
# Validating a theory without Foundation

Every full universe satisfies the presentation with inductive Infinity
and Replacement. It also satisfies Collection and admits choice functions.
These conclusions do not inspect the well-foundedness of membership.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

namespace Full

variable (M : MembershipModel.{u + 1}) [Full M]

theorem extensionality : M.Holds zfcExtensionality :=
  Has.holds (a := .extensionality) _ rfl

theorem pairing : M.Holds zfcPairing :=
  Has.holds (a := .pairing) _ rfl

theorem unions : M.Holds zfcUnion :=
  (profile_union.mpr Full.union_exists) _ rfl

theorem power : M.Holds zfcPowerset :=
  (profile_powerset.mpr Full.powerset_exists) _ rfl

theorem infinity : M.Holds inductiveInfinity := by
  intro ρ
  let f : Nat → M.Domain := Nat.rec (empty M) (fun _ => succ M)
  let g := fun i : ULift.{u} Nat => f i.down
  refine ⟨range M g, ?_, ?_⟩
  · rw [eval_bex]
    refine ⟨empty M, (mem_range g _).mpr ⟨⟨0⟩, rfl⟩, ?_⟩
    rw [isEmpty, eval_ball]
    exact fun x hx => (not_mem_empty x hx).elim
  · simp only [eval_ball, eval_bex, isSucc, subset, eval_and, eval_or, eval_eq, eval_mem,
      cons_zero, cons_succ]
    intro x hx
    refine ⟨succ M x, ?_, (mem_succ _ _).mpr (.inl rfl),
      fun z hz => (mem_succ _ _).mpr (.inr hz), fun z => (mem_succ _ _).mp⟩
    obtain ⟨⟨n⟩, rfl⟩ := (mem_range g _).mp hx
    exact (mem_range g _).mpr ⟨⟨n + 1⟩, rfl⟩

theorem separates : M.Separates := fun a P _ => separate a P

theorem collects : M.Collects := fun a R _ => collect a R

theorem replaces : M.Replaces := fun a R _ => replace a R

theorem separation (φ : ZFFormula) (n : Nat) : M.Holds (zfcSeparation φ n) :=
  holds_separation (separates M) φ n

theorem collection (φ : ZFFormula) (n : Nat) : M.Holds (zfcCollection φ n) :=
  holds_collection (collects M) φ n

theorem replacement (φ : ZFFormula) (n : Nat) : M.Holds (functionalReplacement φ n) :=
  holds_replacement (replaces M) φ n

theorem models_withoutFoundation : M.Models AxiomSystem.zfWithoutFoundation.theory := by
  rw [models_iff]
  refine ⟨?_, fun _ h => False.elim h⟩
  intro a ha φ hφ
  cases a <;> simp only [AxiomSystem.zfWithoutFoundation] at ha
  · exact Eq.mpr (congrArg M.Holds hφ) (extensionality M)
  · exact Eq.mpr (congrArg M.Holds hφ) (pairing M)
  · exact Eq.mpr (congrArg M.Holds hφ) (unions M)
  · exact Eq.mpr (congrArg M.Holds hφ) (power M)
  · exact Eq.mpr (congrArg M.Holds hφ) (infinity M)
  · obtain ⟨ψ, n, _, rfl⟩ := hφ
    exact separation M ψ n
  · obtain ⟨ψ, n, _, rfl⟩ := hφ
    exact replacement M ψ n

/-- Both choice functions and Collection can be retained. -/
theorem models_withChoice :
    M.Models ((AxiomSystem.zfWithoutFoundation.add .choice).add .collection).theory := by
  rw [models_add, models_add]
  refine ⟨⟨models_withoutFoundation M, fun _ h => Eq.mpr (congrArg M.Holds h) (choice M)⟩, ?_⟩
  rintro φ ⟨ψ, n, _, rfl⟩
  exact collection M ψ n

end Full

end TopologyByExample.Forcing.MembershipModel
