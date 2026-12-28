/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteHitting.Bounds
public import TopologyByExample.Forcing.IndependentSplitting.Extension
public import TopologyByExample.Forcing.ProperPreservation.Splitting
public import TopologyByExample.Forcing.ProperPreservation.Tests
import TopologyByExample.Forcing.LaverHitting.Decision

/-!
# Passing tests at one forcing step

A decision table for an infinite set need only give unboundedly many
possibilities below members of the actual generic. Give every natural number
to each condition below which the possibilities are bounded. This preserves
monotonicity and the evaluation, and allows the one-step preservation
hypothesis to be applied.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.FiniteHitting

open Forcing Forcing.TransitiveModel

open IndependentSplitting Forcing.ProperPreservation Forcing.RowHitting

variable {U V : Set ZFSet.{u}} [TransitiveModel U] [TransitiveModel V]
  {H : Set ZFSet.{u}} {Q : ForcingPoset U} {R F A D p q i : ZFSet.{u}}

/-- Each tail has a possible member below `p`. -/
private def UnboundedAt (Q : ForcingPoset U) (D p : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, m ∈ i ∧ ∃ q ∈ Q.P,
    ZFSet.pair q p ∈ Q.le ∧ ZFSet.pair q i ∈ D

private def filled (Q : ForcingPoset U) (D : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun p i ↦ ZFSet.pair p i ∈ D ∨ ¬UnboundedAt Q D p) Q.P ZFSet.omega

private theorem filled_mem (Q : ForcingPoset U) (hD : D ∈ U) : filled Q D ∈ U := by
  have hP := Q.P_mem
  have hl := Q.le_mem
  exact pairSep_mem (by unfold UnboundedAt; zfdef) hP omega_mem

private theorem mem_filled : ZFSet.pair p i ∈ filled Q D ↔
    p ∈ Q.P ∧ i ∈ ZFSet.omega ∧ (ZFSet.pair p i ∈ D ∨ ¬UnboundedAt Q D p) :=
  pair_mem_pairSep

private theorem filled_table (Q : ForcingPoset U) (D : ZFSet.{u}) :
    SetTable Q tailRows (filled Q D) := by
  intro p hp m hm
  by_cases h : UnboundedAt Q D p
  · obtain ⟨i, hi, hmi, q, hq, hqp, hqi⟩ := h m hm
    exact ⟨i, hi, mem_tailRows.mpr ⟨hm, hi, hmi⟩, q, hq, hqp,
      mem_filled.mpr ⟨hq, hi, .inl hqi⟩⟩
  · have h' := ZFSet.omega_succ hm
    exact ⟨_, h', mem_tailRows.mpr ⟨hm, h', ZFSet.mem_insert _ _⟩, p, hp, Q.le_refl p hp,
      mem_filled.mpr ⟨hp, h', .inr h⟩⟩

private theorem filled_mono (ht : IsTable Q.P Q.le H (aleph1In U) A D)
    (hq : q ∈ Q.P) (hqp : Q.Le q p) (h : ZFSet.pair p i ∈ filled Q D) :
    ZFSet.pair q i ∈ filled Q D := by
  obtain ⟨hp, hi, h⟩ := mem_filled.mp h
  refine mem_filled.mpr ⟨hq, hi, h.imp (ht.mono _ hp _ hq _ hqp) fun hn h' ↦ hn fun m hm ↦ ?_⟩
  obtain ⟨j, hj, hmj, r, hr, hrq, hrj⟩ := h' m hm
  exact ⟨j, hj, hmj, r, hr, Q.le_trans hrq hqp, hrj⟩

private theorem of_mem_filled (he : IsGenExt U V Q.P Q.le H)
    (ht : IsTable Q.P Q.le H (aleph1In U) A D) (hi : IsInfiniteSubOmega A)
    (hp : p ∈ H) (h : ZFSet.pair p i ∈ filled Q D) : i ∈ A := by
  obtain ⟨-, hiω, h' | h'⟩ := mem_filled.mp h
  · exact (ht.mem_iff _ (omega_subset_aleph1In hiω)).mpr ⟨p, hp, h'⟩
  · refine (h' fun m hm ↦ ?_).elim
    obtain ⟨j, hj, hmj⟩ := hi.2 m hm
    obtain ⟨q, hq, hqj⟩ := (ht.mem_iff _ (omega_subset_aleph1In (hi.1 hj))).mp hj
    obtain ⟨r, hr, hrp, hrq⟩ := he.directed _ hp _ hq
    exact ⟨j, hi.1 hj, hmj, r, he.subset _ hr, hrp,
      ht.mono _ (he.subset _ hq) _ (he.subset _ hr) _ hrq hqj⟩

/-- An infinite set in the extension has a countable family of ground tests. Every old set
meeting all the infinite tests meets the new set. -/
theorem one_step_tests (he : IsGenExt U V Q.P Q.le H)
    (hq : HasTests U Q tailRows ∅) (hA : A ∈ V) (hi : IsInfiniteSubOmega A) :
    ∃ I ∈ U, IsCountableIn U I ∧ ∃ T ∈ U, ∀ B ∈ U,
      (∀ a ∈ I, IsInfiniteSubOmega (natSection T a) → ∃ i ∈ natSection T a, i ∈ B) →
        ∃ i ∈ A, i ∈ B := by
  obtain ⟨D, hD, ht⟩ := he.exists_table hA
  have hd := filled_mem Q hD
  obtain ⟨I, hI, hc, T, hT, hu⟩ := hq _ hd (filled_table Q D)
  refine ⟨I, hI, hc, T, hT, fun B hBU hB ↦ ?_⟩
  by_contra hn
  obtain ⟨p, hp, hav⟩ := he.exists_avoiding
    (Φ := fun p ↦ ∃ i ∈ B, ZFSet.pair p i ∈ filled Q D) (by zfdef) fun p hp h' ↦ by
      obtain ⟨i, hiB, hpi⟩ := h'
      exact hn ⟨i, of_mem_filled he ht hi hp hpi, hiB⟩
  obtain ⟨q, hq, r, hr, hrp, hrq⟩ := hu B hBU (closedUnder_empty B)
    (fun a ha hm ↦ hB a ha (meetsSet_tailRows.mp hm)) _ (he.subset _ hp)
  obtain ⟨-, i, hiB, hqi⟩ := ZFSet.mem_sep.mp hq
  exact hav r hr hrp ⟨i, hiB, filled_mono ht hr hrq hqi⟩

/-- One step preserving the sets which meet countably many tail-row tests
preserves the existence of tests from the fixed enumeration. -/
theorem Tested.step (h : Tested U R F) (he : IsGenExt U V Q.P Q.le H)
    (hq : HasTests U Q tailRows ∅) : Tested V R F := by
  refine ⟨he.subset_model h.reals, he.subset_model h.enum, fun A hA hi ↦ ?_⟩
  obtain ⟨I, hI, hc, T, hT, hu⟩ := one_step_tests he hq hA hi
  obtain ⟨η, hη, hb⟩ := h.uniform hI hc (W := natSection T) (by unfold natSection sectionIn; zfdef)
  rw [he.aleph1_eq]
  refine ⟨η, hη, fun B hB hP ↦ ?_⟩
  have hBU := trans h.reals hB
  exact hu _ hBU fun a ha hm ↦ hb a ha hm B hB hP

end TopologyByExample.FiniteHitting
