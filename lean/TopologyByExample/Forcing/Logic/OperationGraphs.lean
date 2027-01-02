/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.FiniteInduction
public import TopologyByExample.Forcing.Logic.Cartesian

/-!
# Using internal operations in a comprehension

A theorem named `op.graph_iff` identifies an ordinary relation
with the graph of an operation. This lets `set_definable` introduce
the necessary quantified variables. The graph characterization
requires the same local model axioms as the operation and its
uniqueness proof.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


/-- Inserting an element into an arbitrary set. -/
def Inserts (M : MembershipModel.{u}) (a b c : M.Domain) : Prop :=
  ∀ x, x ∈ c ↔ x = a ∨ x ∈ b

derive_membership Inserts

/-- The set containing just a. -/
def Singleton (M : MembershipModel.{u}) (a b : M.Domain) : Prop :=
  ∀ x, x ∈ b ↔ x = a

derive_membership Singleton

/-- A set with the specified elements, allowing a = b. -/
def Unordered (M : MembershipModel.{u}) (a b c : M.Domain) : Prop :=
  ∀ x, x ∈ c ↔ x = a ∨ x = b

derive_membership Unordered

variable [M.Has .extensionality] {a b c : M.Domain}

theorem cut.graph_iff [M.Has .separation] {P : M.Domain → Prop} (hd : M.ClassDef P) :
    (∀ y, M.mem y b ↔ M.mem y a ∧ P y) ↔ b = M.cut a P hd :=
  ⟨fun h => ext fun _ => (h _).trans mem_cut.symm, fun h => h.symm ▸ fun _ => mem_cut⟩

theorem power.graph_iff [M.Has .powerset] : Topology.Power M a b ↔ b = M.power a :=
  ⟨fun h => h.eq_power, fun h => h.symm ▸ power_spec a⟩

theorem sUnion.graph_iff [M.Has .union] : M.UnionOf a b ↔ b = M.sUnion a :=
  ⟨fun h => ext fun _ => (h _).trans mem_sUnion.symm, fun h => h.symm ▸ fun _ => mem_sUnion⟩

variable [M.Has .pairing]

theorem single.graph_iff : M.Singleton a b ↔ b = M.single a :=
  ⟨fun h => ext fun _ => (h _).trans (mem_single _ _).symm, fun h => h.symm ▸ mem_single _⟩

theorem upair.graph_iff : M.Unordered a b c ↔ c = M.upair a b :=
  ⟨fun h => ext fun _ => (h _).trans (mem_upair _ _ _).symm, fun h => h.symm ▸ mem_upair _ _⟩

theorem pair.graph_iff : M.Ordered a b c ↔ c = M.pair a b := ordered_iff

variable [M.Has .union]

theorem insert.graph_iff : M.Inserts a b c ↔ c = M.insert a b :=
  ⟨fun h => ext fun _ => (h _).trans mem_insert.symm, fun h => h.symm ▸ fun _ => mem_insert⟩

theorem join.graph_iff : M.IsJoin a b c ↔ c = M.join a b :=
  ⟨fun h => h.eq, fun h => h.symm ▸ isJoin a b⟩

variable [M.Has .powerset] [M.Has .separation]

theorem product.graph_iff : M.Product a b c ↔ c = M.product a b :=
  ⟨fun h => ext fun _ => (h _).trans mem_product.symm, fun h => h.symm ▸ fun _ => mem_product⟩

end TopologyByExample.Forcing.MembershipModel
