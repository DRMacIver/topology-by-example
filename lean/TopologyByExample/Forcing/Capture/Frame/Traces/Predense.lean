/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Start.Positive
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Countable coverage from positive refinements

Given a family of Borel tests, suppose each positive Borel set
meets some test in a positive set. A countable subfamily then
covers all distinct tuples avoiding a countable set of vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureStart CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X m A : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A countable family of witnesses suffices modulo the ideal of exceptional tuples. -/
theorem TraceCCC.countable_cover (hc : TraceCCC V X) (hx : X ∈ V)
    (hm : m ∈ ZFSet.omega) (ha : A ∈ V) (hd : Definable2 V R)
    (hb : ∀ S ∈ A, Test V X m fun t ↦ R t S)
    (h : ∀ B ∈ borel V X m, Positive V X m B → ∃ S ∈ A,
      Positive V X m (ZFSet.sep (fun t ↦ t ∈ B ∧ R t S) (tuples V X m))) :
    ∃ L ∈ V, L ⊆ A ∧ IsCountableIn V L ∧ ∃ D ∈ V, D ⊆ X ∧ IsCountableIn V D ∧
      ∀ t ∈ tuples V X m, Distinct m t → Avoids m t D → ∃ S ∈ L, R t S := by
  have hmv := trans (omega_mem (M := V)) hm
  by_cases hp : Positive V X m (tuples V X m)
  · let P := positiveOrder hx hmv hp
    let W (B S : ZFSet.{u}) := ∀ t ∈ B, R t S
    have hw : Definable2 V W := by unfold W; zfdef [hd]
    have hu : ZFSet.sep (fun B ↦ ∃ S ∈ A, W B S) P.P ∈ V :=
      sep_mem_of_definable (by zfdef [hw]) P.P_mem
    obtain ⟨U, hU, hs, hmax⟩ := exists_max_antichain_in_subset P hu ZFSet.sep_subset
    obtain ⟨hu', hanti⟩ := (mem_antichainsIn P).mp hU
    have huc := positiveOrder_ccc hx hm hp hc _ hu' hanti
    obtain ⟨f, hf, hff, hcov⟩ := exists_selector_of_definable hu' ha hw
      (fun _ h ↦ (ZFSet.mem_sep.mp (hs h)).2)
    have sub : ran f ⊆ A := by
      intro S hS
      obtain ⟨B, he⟩ := mem_ran.mp hS
      exact (ZFSet.pair_mem_prod.mp (hff.1 he)).2
    have hL := isCountableIn_ran hu' huc hf hff
    refine ⟨_, ran_mem hf, sub, hL, ?_⟩
    let B := ZFSet.sep (fun t ↦ ¬ ∃ S ∈ ran f, R t S) (tuples V X m)
    have hB : B ∈ borel V X m :=
      (Test.ex hx hmv (ran_mem hf) hL (R := fun S t ↦ R t S) (by zfdef [hd])
        (fun _ h ↦ hb _ (sub h))).not hx hmv
    have hsmall : ¬ Positive V X m B := by
      intro hpos
      obtain ⟨S, hS, hmeet⟩ := h _ hB hpos
      have ht := (Test.of_borel hx hmv hB).and (hb _ hS) hx hmv
      have hq := mem_positives.mpr ⟨ht, hmeet⟩
      obtain ⟨p, hp', hcompat⟩ := hmax _ (ZFSet.mem_sep.mpr
        ⟨hq, S, hS, fun _ h ↦ (ZFSet.mem_sep.mp h).2.2⟩)
      have hpos' := (positiveOrder_compat hq (hanti.1 hp')).mp hcompat
      obtain ⟨t, _, _, _, hboth⟩ := hpos' _ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
      obtain ⟨ht', htp⟩ := ZFSet.mem_inter.mp hboth
      exact (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp ht').2.1).2
        ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hff hp'⟩, hcov _ hp' _ htp⟩
    unfold Positive at hsmall
    push Not at hsmall
    obtain ⟨D, hD, hsD, hcD, he⟩ := hsmall
    exact ⟨_, hD, hsD, hcD, fun _ ht hd ha ↦ by
      by_contra hn
      exact he _ ht hd ha (ZFSet.mem_sep.mpr ⟨ht, hn⟩)⟩
  unfold Positive at hp
  push Not at hp
  obtain ⟨D, hD, hsD, hcD, he⟩ := hp
  exact ⟨_, empty_mem V, ZFSet.empty_subset _, isCountableIn_empty, _, hD, hsD, hcD,
    fun _ ht hd ha ↦ (he _ ht hd ha ht).elim⟩

end TopologyByExample.Forcing.CaptureTraces
