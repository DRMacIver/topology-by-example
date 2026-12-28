/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.CosetRing
public import Mathlib.Topology.Clopen
import Mathlib.Topology.Piecewise

/-!
# Cuts on a labelled endpoint space

An endpoint diagram consists of two maps from the nonzero vectors into
a space. A continuous binary function cuts a pair when it takes different
values at the two endpoints. We use the two-element field to record this
as addition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

variable {X : Type*} [TopologicalSpace X]

/-- The edge values induced by a potential on the endpoints. -/
def delta (p q : Coordinate → X) (f : X → Scalar) : Bits := fun i ↦ f (p i) + f (q i)

/-- Cuts realized by continuous binary potentials. -/
def cutSet (p q : Coordinate → X) : Set Bits :=
  {g | ∃ f : X → Scalar, Continuous f ∧ delta p q f = g}

/-- Only constant continuous potentials can fail to cut any edge. -/
def ConstantKernel (p q : Coordinate → X) : Prop :=
  ∀ f : X → Scalar, Continuous f → delta p q f = 0 → ∀ x y, f x = f y

open Classical in
/-- Characteristic function in the two-element field. -/
def label (U : Set X) (x : X) : Scalar := if x ∈ U then 1 else 0

omit [TopologicalSpace X] in
open Classical in
theorem label_apply (U : Set X) (x : X) : label U x = if x ∈ U then 1 else 0 := rfl

theorem label_continuous {U : Set X} (h : IsClopen U) : Continuous (label U) := by
  classical
  unfold label
  apply Continuous.if _ continuous_const continuous_const
  intro x hx
  exact (show x ∉ frontier U by rw [h.frontier_eq]; exact notMem_empty _) hx |>.elim

theorem label_repr {f : X → Scalar} (h : Continuous f) :
    ∃ U : Set X, IsClopen U ∧ f = label U := by
  classical
  refine ⟨f ⁻¹' {1}, (isClopen_discrete _).preimage h, ?_⟩
  funext x
  rw [label_apply, mem_preimage, mem_singleton_iff]
  rcases bit_cases (f x) with hf | hf <;> simp [hf]

/-- A clopen hitting exactly one endpoint of each pair. -/
def Orients (p q : Coordinate → X) (H : Set X) : Prop :=
  ∀ i, p i ∈ H ↔ q i ∉ H

variable {p q : Coordinate → X} {H : Set X}

omit [TopologicalSpace X] in
theorem Orients.compl (h : Orients p q H) : Orients p q Hᶜ :=
  fun i ↦ not_congr (h i)

theorem exists_orientation (h : (1 : Bits) ∈ cutSet p q) :
    ∃ H : Set X, IsClopen H ∧ Orients p q H := by
  obtain ⟨f, hc, hf⟩ := h
  obtain ⟨H, hH, rfl⟩ := label_repr hc
  refine ⟨H, hH, fun i ↦ ?_⟩
  have he : label H (p i) + label H (q i) = 1 := congrFun hf i
  rw [label_apply, label_apply] at he
  by_cases h₁ : p i ∈ H <;> by_cases h₂ : q i ∈ H <;>
    simp [h₁, h₂, ZModModule.add_self] at he ⊢

open Classical in
/-- The unique endpoint in the chosen half. -/
def Orients.port (h : Orients p q H) (i : Coordinate) : H :=
  if hp : p i ∈ H then ⟨p i, hp⟩ else ⟨q i, Classical.byContradiction fun hq ↦ hp ((h i).mpr hq)⟩

end TopologyByExample.ConnectedCuts.Boolean
