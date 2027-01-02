/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SetAlgebra
public import TopologyByExample.Forcing.Logic.Laws

/-!
# Comprehensions with nested operations

Proofs use the graph characterizations without adding
operations to the first-order language.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

variable (a b : M.Domain)

example : M.ClassDef fun x => M.single x ∈ a := by set_definable
example : M.ClassDef fun x => M.pair x b ∈ a := by set_definable
example : M.RelDef fun x y => M.power x ⊆ M.power y := by set_definable
example : M.RelDef fun x y => M.insert x b = M.join (M.single y) a := by set_definable
example : M.ClassDef fun x => ∀ t ∈ x, M.pair t x ∈ M.product x a := by set_definable
example : M.RelDef fun x y => ∃ p ∈ M.power x, M.sUnion p = M.upair x y := by set_definable

example : M.ClassDef fun x => M.cut a (fun z => z ∈ x) ∈ b := by set_definable
example : M.RelDef fun x y => M.cut x (fun z => y ⊆ z) = a := by set_definable

example : M.ClassDef fun x => M.cut x (fun z => M.pair z x ∈ a) ∈ M.power b := by
  set_definable

example : M.ClassDef fun x => M.cut x (fun z => M.cut z (fun y => y ∈ x) ⊆ a) ∈ b := by
  set_definable

example : M.TernaryDef fun i x y => M.pair i x ∈ y := by set_definable

example : M.RelDef fun i x => (M.cut a fun y => y ∈ i) ⊆ x := by
  let trim := fun i => M.cut a fun y => y ∈ i
  let p := fun i (x : M.Domain) => trim i ⊆ x
  change M.RelDef p
  set_definable

open scoped SetNotation

example : M.ClassDef fun x => x \ a ⊆ x ∩ b := by set_definable
example : M.RelDef fun x y => x ∪ y ⊆ ({x, y} : M.Domain) := by set_definable
example : M.RelDef fun x y => ({x} : M.Domain) ∈ y := by set_definable
example (x y : M.Domain) : x ∈ ({x, y} : M.Domain) ∧ x ∉ (∅ : M.Domain) := by simp

section

omit [M.Has .pairing] [M.Has .union] [M.Has .powerset] in
theorem diff_empty (a : M.Domain) : a \ ∅ = a := by
  apply ext
  intro x
  exact mem_diff.trans ⟨And.left, fun h => ⟨h, not_mem_empty⟩⟩

derive_law diff_empty

example : diff_empty.assumptions = [.extensionality, .separation] := rfl

omit [M.Has .pairing] [M.Has .union] [M.Has .separation] in
theorem pow_eq (h : Topology.Power M a b) : b = M.power a := h.eq_power

derive_law pow_eq
example : pow_eq.assumptions = [.extensionality, .powerset] := rfl

omit [M.Has .pairing] [M.Has .union] [M.Has .powerset] in
theorem subset_cut (a : M.Domain) : M.cut a (fun x => x ∈ a) = a :=
  ext fun _ => mem_cut.trans ⟨And.left, fun h => ⟨h, h⟩⟩

derive_law subset_cut
example : subset_cut.assumptions = [.extensionality, .separation] := rfl

end

end TopologyByExample.Forcing.MembershipModel
