/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Cartesian
public import TopologyByExample.Forcing.Logic.FunctionSpaces
public import TopologyByExample.Forcing.Logic.SetAlgebra

/-!
# Sets of functions in a membership model

A function space can be separated from the powerset of a rectangle.
Two is obtained by taking two successors. These constructions require
neither a choice principle nor a recursion theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


variable {A B R S : M.Domain}

theorem Two.unique [M.Has .extensionality] (h : M.Two A) (k : M.Two B) : A = B := by
  obtain ⟨z, hz, o, ho, ha⟩ := h
  obtain ⟨x, hx, y, hy, hb⟩ := k
  rw [hx.unique hz] at hy
  rw [hy.unique ho] at hb
  exact ha.unique hb

theorem FunctionSpace.unique [M.Has .extensionality]
    (h : M.FunctionSpace A B R) (k : M.FunctionSpace A B S) : R = S :=
  ext fun f => (h f).trans (k f).symm

theorem Topology.Power.unique [M.Has .extensionality]
    (h : Topology.Power M A R) (k : Topology.Power M A S) : R = S :=
  ext fun f => (h f).trans (k f).symm

theorem exists_power [M.Has .powerset] (A : M.Domain) : ∃ R, Topology.Power M A R :=
  ⟨_, power_spec A⟩

variable (M) in
/-- The second von Neumann ordinal. -/
def two [M.Has .separation] [M.Has .pairing] [M.Has .union] : M.Domain :=
  let o := M.insert M.empty M.empty
  M.insert o o

theorem two_spec [M.Has .separation] [M.Has .pairing] [M.Has .union] : M.Two M.two :=
  ⟨_, isZero_empty, _, next_insert M.empty, next_insert _⟩

theorem exists_two [M.Has .separation] [M.Has .pairing] [M.Has .union] : ∃ b, M.Two b :=
  ⟨_, two_spec⟩

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

variable (M) in
/-- The set of graphs of all internal functions from A to B. -/
def functions (A B : M.Domain) : M.Domain :=
  M.cut (M.power (product A B)) fun f => M.Maps A B f

@[simp] theorem mem_functions : R ∈ M.functions A B ↔ M.Maps A B R :=
  mem_cut.trans ⟨fun h => h.2, fun h => ⟨mem_power.mpr
    (h.subset_product (subset_refl A)), h⟩⟩

theorem functions_spec (A B : M.Domain) : M.FunctionSpace A B (M.functions A B) :=
  fun _ => mem_functions

theorem exists_functions (A B : M.Domain) : ∃ R, M.FunctionSpace A B R :=
  ⟨_, functions_spec A B⟩

end TopologyByExample.Forcing.MembershipModel
