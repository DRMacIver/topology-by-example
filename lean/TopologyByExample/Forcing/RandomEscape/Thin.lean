/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.CohenSymmetry.Bounds
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# Thinning predense relations in ccc forcing

For each input take a maximal antichain in the downward closure of the
conditions giving an answer. Choose a weaker answering condition for each
member of the antichain. The resulting countable sets still witness
predensity, and we can choose them simultaneously in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M] (P : ForcingPoset M) {U : ZFSet.{u}}

private def Answers (U m r : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair m k) r ∈ U

private theorem answers_delta (hU : U ∈ M) (m r : ℕ) :
    Delta0Pred M (fun ρ ↦ Answers U (ρ m) (ρ r)) := by
  have h : Delta0Pred M (fun ρ ↦ ∃ k ∈ ZFSet.omega, ∃ x ∈ dom U,
      x = ZFSet.pair (ρ m) k ∧ ZFSet.pair x (ρ r) ∈ U) :=
    Delta0Pred.bex_const trans omega_mem (Delta0Pred.bex_const trans (dom_mem hU)
      ((Delta0Pred.isPair trans nonempty (m + 2) 1 0).and
        (Delta0Pred.pair_mem_const trans nonempty hU 0 (r + 2))))
  refine h.of_iff fun _ _ ↦ ⟨?_, ?_⟩
  · rintro ⟨k, hk, _, _, rfl, hkr⟩
    exact ⟨k, hk, hkr⟩
  · rintro ⟨k, hk, hkr⟩
    exact ⟨k, hk, _, mem_dom.mpr ⟨_, hkr⟩, rfl, hkr⟩

private def Covers (U m S : ZFSet.{u}) : Prop :=
  ∀ p ∈ P.P, ∃ r ∈ S, P.Compat p r ∧ Answers U m r

private theorem thin_row (hccc : HasCCC M P) (hU : U ∈ M) {m : ZFSet.{u}}
    (hm : m ∈ ZFSet.omega) (h : Covers P U m P.P) :
    ∃ S ∈ cntSubsetsIn M P.P, Covers P U m S := by
  let R (q r : ZFSet.{u}) := P.Le q r ∧ Answers U m r
  have hR : Definable2 M R :=
    ((P.delta0_le 0 1).and ((answers_delta hU 0 2).spec (trans omega_mem hm))).toDefinable
  let D := ZFSet.sep (fun q ↦ ∃ r ∈ P.P, R q r) P.P
  have hD : D ∈ M := by
    have hd : Definable1 M (fun q ↦ ∃ r ∈ P.P, R q r) :=
      DefinablePred.bex_const trans P.P_mem (hR.reindex (fun | 0 => 1 | _ => 0))
    exact sep_mem_of_definable hd P.P_mem
  obtain ⟨A, hA, hAD, hmax⟩ := exists_max_antichain_in_subset P hD ZFSet.sep_subset
  obtain ⟨ha, hant⟩ := (mem_antichainsIn P).mp hA
  obtain ⟨f, hf, hff, hsel⟩ := exists_selector_of_definable ha P.P_mem hR
    (fun _ hq ↦ (ZFSet.mem_sep.mp (hAD hq)).2)
  refine ⟨ran f, (mem_cntSubsetsIn P.P_mem).mpr ⟨ran_mem hf, ?_, ?_⟩, ?_⟩
  · intro r hr
    obtain ⟨t, htr⟩ := mem_ran.mp hr
    exact (ZFSet.pair_mem_prod.mp (hff.1 htr)).2
  · exact isCountableIn_of_hasInjectionIn (ran_mem hf) ha
      (hasInjectionIn_ran_of_func ha hf hff) (hccc A ha hant)
  · intro p hp
    obtain ⟨r, hr, ⟨q, hq, hqp, hqr⟩, hans⟩ := h p hp
    obtain ⟨t, ht, w, hw, hwq, hwt⟩ :=
      hmax q (ZFSet.mem_sep.mpr ⟨hq, r, hr, hqr, hans⟩)
    obtain ⟨hle, htans⟩ := hsel t ht
    exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hff ht⟩,
      ⟨w, hw, hwq.trans hqp, hwt.trans hle⟩, htans⟩

/-- A ground-model relation offering predense answers to every natural input contains
a countable ground-model subrelation offering predense answers to every input. -/
theorem thin_predense (hccc : HasCCC M P) (hU : U ∈ M)
    (h : ∀ m ∈ ZFSet.omega, ∀ p ∈ P.P, ∃ k ∈ ZFSet.omega, ∃ r ∈ P.P,
      ZFSet.pair (ZFSet.pair m k) r ∈ U ∧ P.Compat p r) :
    ∃ V ∈ M, V ⊆ U ∧ V ⊆ ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) P.P ∧
      IsCountableIn M V ∧ ∀ m ∈ ZFSet.omega, ∀ p ∈ P.P, ∃ k ∈ ZFSet.omega, ∃ r ∈ P.P,
        ZFSet.pair (ZFSet.pair m k) r ∈ V ∧ P.Compat p r := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hd : Definable2 M (Covers P U) :=
    (Delta0Pred.ball_const trans P.P_mem
      (Delta0Pred.bex trans 2 ((P.delta0_compat 1 0).and (answers_delta hU 2 0)))).toDefinable
  have hex (m) (hm : m ∈ ZFSet.omega) : ∃ S ∈ cntSubsetsIn M P.P, Covers P U m S := by
    refine thin_row P hccc hU hm fun p hp ↦ ?_
    obtain ⟨k, hk, r, hr, hmem, hpr⟩ := h m hm p hp
    exact ⟨r, hr, hpr, k, hk, hmem⟩
  obtain ⟨F, hF, hFf, hcov⟩ :=
    exists_selector_of_definable hω (cntSubsetsIn_mem P.P_mem) hd hex
  let B := ZFSet.sUnion (ran F)
  have hB : B ∈ M := sUnion_mem (ran_mem hF)
  have hrows (S) (hS : S ∈ ran F) : S ⊆ P.P ∧ IsCountableIn M S := by
    obtain ⟨m, hm⟩ := mem_ran.mp hS
    exact ((mem_cntSubsetsIn P.P_mem).mp (ZFSet.pair_mem_prod.mp (hFf.1 hm)).2).2
  have hsub : B ⊆ P.P := by
    intro r hr
    obtain ⟨S, hS, hrS⟩ := ZFSet.mem_sUnion.mp hr
    exact (hrows S hS).1 hrS
  have hc : IsCountableIn M B := isCountableIn_sUnion_of_isCountableIn (ran_mem hF)
    (hasInjectionIn_ran_of_func hω hF hFf) (fun S hS ↦ (hrows S hS).2)
  have hprod := prod_mem (prod_mem hω hω) hB
  have hV := inter_mem hU hprod
  refine ⟨_, hV, fun _ hx ↦ (ZFSet.mem_inter.mp hx).1, ?_, ?_, ?_⟩
  · intro x hx
    obtain ⟨y, hy, r, hr, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_inter.mp hx).2
    exact ZFSet.pair_mem_prod.mpr ⟨hy, hsub hr⟩
  · exact isCountableIn_of_subset hV hprod (fun _ hx ↦ (ZFSet.mem_inter.mp hx).2)
      (isCountableIn_prod (prod_mem hω hω) hB hasInjectionIn_omega_prod_omega hc)
  · intro m hm p hp
    obtain ⟨r, hr, hpr, k, hk, hmem⟩ := hcov m hm p hp
    have hrB : r ∈ B := ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hFf hm⟩,
      hr⟩
    exact ⟨k, hk, r, hsub hrB, ZFSet.mem_inter.mpr ⟨hmem,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hm, hk⟩, hrB⟩⟩, hpr⟩

end TopologyByExample.Forcing.RandomEscape
