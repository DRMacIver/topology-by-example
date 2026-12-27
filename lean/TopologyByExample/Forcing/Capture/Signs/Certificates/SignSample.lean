/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.CodeList
public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.RationalSeries

/-!
# Countably many samples for a finite sign request

A sample records the positions of the moving variables and a finite
rational approximation of each series. One enumeration works for all
parameters. The samples are codes for sets of letters, so no choice of
an individual point in a positive set is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open Capture.Trace PartitionForcing Language Walsh

/-- Positions and finite rational series for the two parts of a sign request. -/
abbrev SignSample (n p : ℕ) :=
  Finset (Fin n × ℕ) × Finset (Fin p × RationalCode ℕ)

namespace SignSample

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}
  {n p d : ℕ} {C ε : ℝ}

/-- The proposed positions of the variables. -/
def positions (a : SignSample n p) := lookup 0 a.1

/-- The proposed series. -/
def fields (a : SignSample n p) (j : Fin p) := coefficients (lookup ∅ a.2 j)

/-- The sample has the same positions and approximates all fields. -/
def Fits (a : SignSample n p) (x : Fin n → ℕ) (F : Fin p → Series ℕ) (ε : ℝ) :=
  a.positions = x ∧ ∀ j, Trims (F j) (a.fields j) ε

/-- Samples cover every bounded collection of input data. -/
theorem exists_fit (x : Fin n → ℕ) {F : Fin p → Series ℕ}
    (hf : ∀ j, Weight (F j) d C) (he : 0 < ε) :
    ∃ a : SignSample n p, a.Fits x F ε := by
  choose g hg using fun j ↦ (hf j).exists_trim he
  refine ⟨⟨Finset.univ.image fun i ↦ (i, x i), Finset.univ.image fun j ↦ (j, g j)⟩,
    funext fun i ↦ lookup_graph 0 x i, fun j ↦ ?_⟩
  simpa only [fields, lookup_graph] using hg j

/-- Arithmetic enumeration indexed by the model naturals. -/
theorem listing (D : Frame V S X B) (n p : ℕ) :
    ∃ e : ZFSet.{u} → SignSample n p,
      (∀ a, ∃ i ∈ ZFSet.omega, e i = a) ∧ (language D).Fn fun _ _ j ↦ e (zfNat j) := by
  obtain ⟨g, hg, ht⟩ := code_list D ((∅, ∅) : SignSample n p)
  refine ⟨fun i ↦ g (Function.invFun zfNat i), fun a ↦ ?_, ?_⟩
  · obtain ⟨n, rfl⟩ := hg a
    exact ⟨_, zfNat_mem_omega n, congrArg g (Function.leftInverse_invFun zfNat_injective n)⟩
  have hl : ∀ j, Function.invFun zfNat.{u} (zfNat j) = j :=
    Function.leftInverse_invFun zfNat_injective
  simpa only [hl] using ht

end SignSample

end TopologyByExample.Forcing.CaptureSmall
