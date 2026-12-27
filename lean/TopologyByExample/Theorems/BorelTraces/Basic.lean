/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Pairing
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic

/-!
# Third-level Borel sets and their traces

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BorelTraces

open Set Topology TopologicalSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A countable union of Gδ sets. -/
def SigmaThree (A : Set X) : Prop :=
  ∃ U : ℕ → Set X, (∀ n, IsGδ (U n)) ∧ A = ⋃ n, U n

variable {A : Set X}

/-- Every Gδ is a countable union of Gδ sets. -/
theorem SigmaThree.of_isGδ (h : IsGδ A) : SigmaThree A :=
  ⟨fun _ ↦ A, fun _ ↦ h, (iUnion_const _).symm⟩

/-- Continuous inverse images preserve the class. -/
theorem SigmaThree.preimage (h : SigmaThree A) {f : Y → X} (hf : Continuous f) :
    SigmaThree (f ⁻¹' A) := by
  obtain ⟨U, hU, rfl⟩ := h
  exact ⟨fun n ↦ f ⁻¹' U n, fun n ↦ (hU n).preimage hf, preimage_iUnion⟩

/-- A double union can be indexed by a single natural number. -/
theorem SigmaThree.iUnion {U : ℕ → Set X} (h : ∀ n, SigmaThree (U n)) :
    SigmaThree (⋃ n, U n) := by
  choose V hV e using h
  refine ⟨fun n ↦ V n.unpair.1 n.unpair.2, fun n ↦ hV _ _, ?_⟩
  rw [Set.iUnion_unpair]
  exact congrArg (fun W : ℕ → Set X ↦ ⋃ n, W n) (funext e)

/-- The third additive class consists of Borel sets. -/
theorem SigmaThree.measurableSet [MeasurableSpace X] [OpensMeasurableSpace X]
    (h : SigmaThree A) : MeasurableSet A := by
  obtain ⟨U, hU, rfl⟩ := h
  exact MeasurableSet.iUnion fun n ↦ (hU n).measurableSet

/-- On the indicated set, complements in the third additive class have
representatives in the same class. -/
def CollapseOn (S : Set X) : Prop :=
  ∀ A : Set X, SigmaThree A → ∃ B, SigmaThree B ∧ ∀ x ∈ S, x ∈ B ↔ x ∉ A

/-- An inverse image of a set in the third additive class. -/
def Trace (f : Y → X) (D : Set Y) : Prop :=
  ∃ A, SigmaThree A ∧ f ⁻¹' A = D

variable {f : Y → X} {D : Set Y}

/-- An inducing map represents all open sets by open sets. -/
theorem Trace.of_isOpen (hf : IsInducing f) (h : IsOpen D) : Trace f D := by
  obtain ⟨A, hA, e⟩ := hf.isOpen_iff.mp h
  exact ⟨A, .of_isGδ hA.isGδ, e⟩

omit [TopologicalSpace Y] in
/-- Under collapse on the range, the traces are closed under complements. -/
theorem Trace.compl {S : Set X} (h : Trace f D) (hS : CollapseOn S) (hf : range f ⊆ S) :
    Trace f Dᶜ := by
  obtain ⟨A, ha, rfl⟩ := h
  obtain ⟨B, hb, e⟩ := hS A ha
  exact ⟨B, hb, Set.ext fun y ↦ e (f y) (hf (mem_range_self y))⟩

omit [TopologicalSpace Y] in
/-- Traces are closed under countable unions. -/
theorem Trace.iUnion {U : ℕ → Set Y} (h : ∀ n, Trace f (U n)) :
    Trace f (⋃ n, U n) := by
  choose V hV e using h
  refine ⟨⋃ n, V n, .iUnion hV, ?_⟩
  rw [preimage_iUnion]
  exact congrArg (fun W : ℕ → Set Y ↦ ⋃ n, W n) (funext e)

/-- A continuous map pulls a trace back to the same class on its domain. -/
theorem Trace.sigmaThree (hf : Continuous f) (h : Trace f D) : SigmaThree D := by
  obtain ⟨A, ha, rfl⟩ := h
  exact ha.preimage hf

end TopologyByExample.BorelTraces
