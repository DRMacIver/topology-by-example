/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Predictions
public import TopologyByExample.Forcing.Bridge.BorelIn
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import all TopologyByExample.Forcing.Universe.Borel

/-!
# Keeping a candidate counterexample to Borel's conjecture

The same nested family can be used at every cut of an iteration preserving the first
uncountable ordinal. It suffices that, for each speed in the final model, a branch
capturing the family at that speed has appeared somewhere in the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

/-- An uncountable nested family of size at most the first uncountable cardinal. -/
structure Candidate (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) : Prop where
  /-- The family belongs to the model. -/
  mem : X ∈ V
  /-- Its members are reals. -/
  reals : X ⊆ omegaFunsIn V
  /-- The family has cardinality at most `ℵ₁`. -/
  small : HasInjectionIn V X (aleph1In V)
  /-- The family is uncountable. -/
  large : ¬ IsCountableIn V X
  /-- The entries are bounded by their indices. -/
  bounded : ∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i
  /-- Equality at a coordinate implies equality earlier. -/
  nested : ∀ x ∈ X, ∀ y ∈ X, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, i ⊆ j →
    apply x j = apply y j → apply x i = apply y i

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {X : ZFSet.{u}}

/-- Recode any family of `ℵ₁` reals as a candidate. The recoding map is internal. -/
theorem exists_candidate (hX : X ∈ V) (hs : X ⊆ omegaFunsIn V)
    (hc : HasInjectionIn V X (aleph1In V)) (hu : ¬ IsCountableIn V X) :
    ∃ C ∈ V, ZFSet.IsFunc X (omegaFunsIn V) C ∧ Candidate V (ran C) := by
  obtain ⟨-, -, C, hC, hf, -, hr, hrs, hrc, hru, hb, hn⟩ :=
    BorelIn.exists_nested_family hX hs hc hu
  refine ⟨C, hC, hf, hr, hrs, hrc, hru, fun x hx i hi ↦ ?_, hn⟩
  obtain ⟨a, rfl, -⟩ := BorelIn.exists_code_in (hrs hx)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
  rw [BorelIn.apply_code]
  exact zfNat_subset_iff.mpr (hb a hx n)

/-- The candidate persists between models with the same first uncountable ordinal. -/
theorem Candidate.mono (h : Candidate V X) (hVW : V ⊆ W) (he : aleph1In W = aleph1In V) :
    Candidate W X := by
  obtain ⟨p, hp, hpi⟩ := h.small
  refine ⟨hVW h.mem, fun x hx ↦ ?_, ⟨p, hVW hp, he.symm ▸ hpi⟩, ?_, h.bounded, h.nested⟩
  · obtain ⟨hx', hf⟩ := mem_omegaFunsIn.mp (h.reals hx)
    exact mem_omegaFunsIn.mpr ⟨hVW hx', hf⟩
  · obtain ⟨j, hj, hji⟩ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn h.mem omega_mem h.large
    change IsInjection (aleph1In V) X j at hji
    exact fun hc ↦ not_isCountableIn_aleph1In (M := W) (isCountableIn_of_hasInjectionIn
      aleph1In_mem (hVW h.mem) ⟨j, hVW hj, he.symm ▸ hji⟩ hc)

/-- A predictor at every speed refutes Borel's conjecture. -/
theorem Candidate.not_borelIn (h : Candidate V X)
    (hp : ∀ f ∈ omegaFunsIn V, ∃ g ∈ omegaFunsIn V, Predicts f X g) : ¬ BorelIn V := by
  intro hB
  refine h.large (hB X h.mem h.reals h.small h.bounded h.nested fun f hf ↦ ?_)
  obtain ⟨g, hg, hpred⟩ := hp f hf
  refine ⟨g, hg, g, hg, fun x hx k hk ↦ ?_⟩
  obtain ⟨i, hi, hki, he⟩ := hpred x hx k hk
  exact ⟨i, hi, hki, .inl he⟩

/-- It is enough to capture each speed with some choice of coding of the finite blocks. -/
theorem Candidate.not_borelIn_of_captures (h : Candidate V X)
    (hc : ∀ f ∈ omegaFunsIn V, ∃ e ∈ V, IsInjection (finSeqs ZFSet.omega) ZFSet.omega e ∧
      ∃ b ∈ omegaFunsIn V, Captures e f X b) : ¬ BorelIn V := by
  refine h.not_borelIn fun f hf ↦ ?_
  obtain ⟨_, he, hi, _, hb, hc⟩ := hc f hf
  exact hc.predicts he hi hb (mem_omegaFunsIn.mp hf).2 h.reals

end TopologyByExample.Forcing.Capture
