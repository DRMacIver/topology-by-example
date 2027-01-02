/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SetDefinable
public import TopologyByExample.Forcing.Logic.Operations

/-!
# Working with sets in a membership model

A set constructed by Separation carries a proof of first-order definability.
The tactic filling that argument only takes parameters in the model.
Selecting a representative of a specified extension is a metatheoretic
operation. In an extensional structure the representative is unique.
There is no internal choice function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


variable {a b c x y z : M.Domain} {P : M.Domain → Prop}

/-- A representative of a class known to be a set. -/
def Rep.set (h : M.Rep P) : M.Domain := Classical.choose h

theorem Rep.mem (h : M.Rep P) : x ∈ h.set ↔ P x := Classical.choose_spec h x

theorem eq_of_subsets [M.Has .extensionality] (h : a ⊆ b) (k : b ⊆ a) : a = b :=
  ext fun x => ⟨h x, k x⟩

theorem subset_trans (h : a ⊆ b) (k : b ⊆ c) : a ⊆ c := fun x hx => k x (h x hx)

theorem subset_refl (a : M.Domain) : a ⊆ a := fun _ h => h

theorem IsZero.subset (h : M.IsZero a) (b : M.Domain) : a ⊆ b := fun x hx => (h x hx).elim

variable (M) in
/-- Restrict a class to a set. -/
def cut [M.Has .separation] (a : M.Domain) (P : M.Domain → Prop)
    (hd : M.ClassDef P := by set_definable) : M.Domain :=
  (separate a hd).set

@[simp] theorem mem_cut [M.Has .separation] {hd : M.ClassDef P} :
    x ∈ M.cut a P hd ↔ x ∈ a ∧ P x := (separate a hd).mem

theorem cut_subset [M.Has .separation] (a : M.Domain) (P : M.Domain → Prop)
    (hd : M.ClassDef P := by set_definable) : M.cut a P hd ⊆ a :=
  fun _ hx => (mem_cut.mp hx).1

variable (M) in
/-- The power set as computed in M. -/
def power [M.Has .powerset] (a : M.Domain) : M.Domain :=
  (powerset_exists a).set

@[simp] theorem mem_power [M.Has .powerset] : x ∈ M.power a ↔ x ⊆ a :=
  (powerset_exists a).mem

theorem power_spec [M.Has .powerset] (a : M.Domain) : Topology.Power M a (M.power a) :=
  fun _ => mem_power

theorem Topology.Power.eq_power [M.Has .extensionality] [M.Has .powerset]
    (h : Topology.Power M a b) : b = M.power a :=
  ext fun x => (h x).trans mem_power.symm

variable (M) in
/-- The union of the elements of a. -/
def sUnion [M.Has .union] (a : M.Domain) : M.Domain :=
  (union_exists a).set

@[simp] theorem mem_sUnion [M.Has .union] : x ∈ M.sUnion a ↔ ∃ y ∈ a, x ∈ y :=
  (union_exists a).mem

variable (M) in
/-- Binary union. -/
def join [M.Has .pairing] [M.Has .union] (a b : M.Domain) : M.Domain :=
  (binary_union a b).set

@[simp] theorem mem_join [M.Has .pairing] [M.Has .union] : x ∈ M.join a b ↔ x ∈ a ∨ x ∈ b :=
  (binary_union a b).mem

variable (M) in
/-- Adjoin one element. -/
def insert [M.Has .pairing] [M.Has .union] (x a : M.Domain) : M.Domain :=
  M.join (M.single x) a

@[simp] theorem mem_insert [M.Has .pairing] [M.Has .union] :
    x ∈ M.insert y a ↔ x = y ∨ x ∈ a :=
  mem_join.trans (or_congr (mem_single y x) Iff.rfl)

theorem next_insert [M.Has .pairing] [M.Has .union] (x : M.Domain) :
    M.Next x (M.insert x x) := fun _ => mem_insert

theorem Next.mem (h : M.Next x y) : x ∈ y := (h _).mpr (.inl rfl)

theorem Next.subset (h : M.Next x y) : x ⊆ y := fun _ hx => (h _).mpr (.inr hx)

theorem Next.cases (h : M.Next x y) (hz : z ∈ y) : z = x ∨ z ∈ x := (h z).mp hz

end TopologyByExample.Forcing.MembershipModel
