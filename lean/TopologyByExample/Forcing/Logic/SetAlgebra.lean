/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.OperationGraphs

/-!
# Internal set operations and optional notation

Open the SetNotation scope to use union, intersection, difference,
singleton, pair braces and the empty set. The operations carry their
own existence assumptions. Extensionality is needed for graph
characterizations, not to form the sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


variable {x y a b c : M.Domain}

theorem single_injective [M.Has .pairing] (e : M.single x = M.single y) : x = y :=
  (M.mem_single y x).mp (e ▸ (M.mem_single x x).mpr rfl)

section

variable [M.Has .separation]

/-- Choose the empty set supplied by Separation. -/
def empty (M : MembershipModel.{u}) [M.Has .separation] : M.Domain :=
  M.cut (Classical.choice M.nonempty) fun x => x ≠ x

@[simp] theorem not_mem_empty : x ∉ M.empty := fun h => (mem_cut.mp h).2 rfl

theorem isZero_empty : M.IsZero M.empty := fun _ => not_mem_empty

/-- Intersection of two sets. -/
def meet (M : MembershipModel.{u}) [M.Has .separation] (a b : M.Domain) : M.Domain :=
  M.cut a fun x => x ∈ b

@[simp] theorem mem_meet : x ∈ M.meet a b ↔ x ∈ a ∧ x ∈ b := mem_cut

/-- Relative complement. -/
def diff (M : MembershipModel.{u}) [M.Has .separation] (a b : M.Domain) : M.Domain :=
  M.cut a fun x => x ∉ b

@[simp] theorem mem_diff : x ∈ M.diff a b ↔ x ∈ a ∧ x ∉ b := mem_cut

theorem single_ne_empty [M.Has .pairing] : M.single x ≠ M.empty :=
  fun e => not_mem_empty (e ▸ (M.mem_single x x).mpr rfl)

theorem pair_ne_empty [M.Has .pairing] : M.pair x y ≠ M.empty :=
  fun e => by
    have h : M.single x ∈ M.pair x y :=
      (M.mem_upair (M.single x) (M.upair x y) (M.single x)).mpr (.inl rfl)
    exact not_mem_empty (e ▸ h)

variable [M.Has .extensionality]

theorem empty.graph_iff : M.IsZero a ↔ a = M.empty :=
  ⟨fun h => h.unique isZero_empty, fun e => e.symm ▸ isZero_empty⟩

theorem meet.graph_iff : Topology.Intersection M a b c ↔ c = M.meet a b :=
  ⟨fun h => ext fun _ => (h _).trans mem_meet.symm, fun h => h.symm ▸ fun _ => mem_meet⟩

theorem diff.graph_iff :
    Topology.Difference M a b c ↔ c = M.diff a b :=
  ⟨fun h => ext fun _ => (h _).trans mem_diff.symm, fun h => h.symm ▸ fun _ => mem_diff⟩

end

namespace SetNotation

/-- The empty set obtained by Separation. -/
scoped instance [M.Has .separation] : EmptyCollection M.Domain := ⟨M.empty⟩
/-- Binary intersection formed by Separation. -/
scoped instance [M.Has .separation] : Inter M.Domain := ⟨M.meet⟩
/-- Relative complement in the model. -/
scoped instance [M.Has .separation] : SDiff M.Domain := ⟨M.diff⟩
/-- Binary union formed using Pairing and Union. -/
scoped instance [M.Has .pairing] [M.Has .union] : Union M.Domain := ⟨M.join⟩
/-- A singleton formed using Pairing. -/
scoped instance [M.Has .pairing] : _root_.Singleton M.Domain M.Domain := ⟨M.single⟩
/-- Adjoin one element by binary union with a singleton. -/
scoped instance [M.Has .pairing] [M.Has .union] : Insert M.Domain M.Domain := ⟨M.insert⟩

@[simp] theorem mem_union [M.Has .pairing] [M.Has .union] : x ∈ a ∪ b ↔ x ∈ a ∨ x ∈ b :=
  mem_join

@[simp] theorem mem_inter [M.Has .separation] : x ∈ a ∩ b ↔ x ∈ a ∧ x ∈ b := mem_meet
@[simp] theorem mem_sdiff [M.Has .separation] : x ∈ a \ b ↔ x ∈ a ∧ x ∉ b := mem_diff

@[simp] theorem mem_singleton [M.Has .pairing] : x ∈ ({y} : M.Domain) ↔ x = y :=
  M.mem_single _ _

@[simp] theorem mem_insert_iff [M.Has .pairing] [M.Has .union] :
    x ∈ Insert.insert y a ↔ x = y ∨ x ∈ a := mem_insert

@[simp] theorem notMem_empty [M.Has .separation] : x ∉ (∅ : M.Domain) := not_mem_empty

end SetNotation

end TopologyByExample.Forcing.MembershipModel
