/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Basic
public import TopologyByExample.Theorems.CoreCube.Rows

/-!
# Separation of points in the marked construction

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

namespace Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

instance [T0Space A.B] [T0Space S] [T0Space T] : T0Space (Space A S T) := by
  refine (t0Space_iff_inseparable _).mpr fun x y h ↦ ?_
  have hxy := h.specializes
  have hyx := h.symm.specializes
  cases x with
  | row r i =>
    obtain ⟨j, rfl, hij⟩ := above_row hxy
    have hji := row_specializes.mp hyx
    congr 1
    cases i <;> cases j <;> simp_all only [Below, Option.some.injEq]
    omega
  | left s =>
    obtain ⟨t, rfl, hst⟩ := above_left hxy
    exact congrArg left (hst.antisymm (closed_left.isInducing.specializes_iff.mp hyx)).eq
  | right s =>
    obtain ⟨t, rfl, hst⟩ := above_right hxy
    exact congrArg right (hst.antisymm (closed_right.isInducing.specializes_iff.mp hyx)).eq
  | base b =>
    cases y with
    | base c =>
      exact congrArg base ((base_specializes.mp hxy).antisymm (base_specializes.mp hyx)).eq
    | row r i =>
      obtain ⟨_, he, _⟩ := above_row hyx
      cases he
    | left s =>
      obtain ⟨_, he, _⟩ := above_left hyx
      cases he
    | right t =>
      obtain ⟨_, he, _⟩ := above_right hyx
      cases he

end Space

end TopologyByExample.CoreCube
