/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.IdealChains.Lower
public import TopologyByExample.Forcing.IdealChains.Engine

/-!
# Runs with a common lower bound

Specialising to one transitive model, use all its available promises directly as
requests. The resulting sequence has a lower bound witnessing all our tasks and
adding no points of a prescribed avoidable set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomTrees.IdealChains

open TransitiveModel PPointLimit TreePoset


variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {θ U A W p B : ZFSet.{u}}

/-- Meeting a request if it is a dense subset of the order. -/
@[expose] def Meets (V : Set ZFSet.{u}) [TransitiveModel V] (D p : ZFSet.{u}) : Prop :=
  D ⊆ idealConds V → (idealPoset V).IsDense D → p ∈ D

theorem definable_meets : Definable2 V (Meets V) := by
  have hP := idealConds_mem (V := V)
  refine ((((PureDelta0.subset 0 2).imp ((PureDelta0.ball 2 (.bex 1
    (pureDelta0_condLe 0 1))).imp (PureDelta0.mem 1 0))).toDefinable2 (M := V) [idealConds V]
      (by simpa using hP)).of_iff ?_)
  intro ρ _
  change ((ρ 0 ⊆ idealConds V) → (∀ x ∈ idealConds V, ∃ d ∈ ρ 0, CondLe d x) → ρ 1 ∈ ρ 0) ↔ _
  constructor
  · intro h hs hd
    refine h hs fun x hx ↦ ?_
    obtain ⟨d, h, hdx⟩ := hd x hx
    exact ⟨d, h, (idealPoset_le_iff.mp hdx).2.2⟩
  · intro h hs hd
    refine h hs fun x hx ↦ ?_
    obtain ⟨d, h, hdx⟩ := hd x hx
    exact ⟨d, h, idealPoset_le_iff.mpr ⟨hs h, hx, hdx⟩⟩

theorem step_meets (h : Model V θ U) (hP : idealConds V ∈ U) :
    ∀ D ∈ U, ∀ p ∈ idealConds V ∩ U, ∀ B, Mask V U B →
      ∃ q ∈ idealConds V ∩ U, CondLe q p ∧ Avoids q p B ∧ Meets V D q := by
  intro D hD p hp B hB
  obtain ⟨hpc, hpU⟩ := ZFSet.mem_inter.mp hp
  by_cases hd : D ⊆ idealConds V ∧ (idealPoset V).IsDense D
  · obtain ⟨q, hq, hqU, hle, ha⟩ := hB.dense h hP hpc hpU hD hd.2
    exact ⟨q, ZFSet.mem_inter.mpr ⟨hd.1 hq, hqU⟩, hle, ha, fun _ _ ↦ hq⟩
  obtain ⟨x, S, rfl⟩ := exists_of_mem_idealConds hpc
  exact ⟨_, hp, condLe_pair.mpr ⟨fun _ h ↦ h, fun _ h ↦ h⟩,
    avoids_pair.mpr fun _ h _ ↦ h, fun h₁ h₂ ↦ (hd ⟨h₁, h₂⟩).elim⟩

/-- Meet countably many tasks while preserving the active promises in the limit. -/
theorem exists_limit (hU : Covered V U) (hA : A ∈ V) (hs : A ⊆ idealConds V) (hu : A ⊆ U)
    (hW : W ∈ V) (hWc : IsCountableIn V W)
    {H : ZFSet.{u} → ZFSet.{u} → Prop} (hH : Definable2 V H)
    (hstep : ∀ d ∈ W, ∀ p ∈ A, ∀ B, Mask V U B →
      ∃ q ∈ A, CondLe q p ∧ Avoids q p B ∧ H d q)
    (hp : p ∈ A) (hB : Mask V U B) :
    ∃ X Z, ZFSet.pair X Z ∈ idealConds V ∧ X ⊆ U ∧ CondLe (ZFSet.pair X Z) p ∧
      Avoids (ZFSet.pair X Z) p B ∧
      ∀ d ∈ W, ∃ r ∈ A, CondLe (ZFSet.pair X Z) r ∧ H d r := by
  let R (d p B : ZFSet.{u}) := ∃ F Y, d = ZFSet.pair F Y ∧
    ∃ x S, p = ZFSet.pair x S ∧ Protects V U F Y x B
  have hR : Definable3 V R := by
    have h := PureDelta0.bex_pair 0 (.bex_pair 3
      (pureDelta0_protect 7 8 9 10 3 2 1 6))
    exact (h.toDefinable3 (M := V)
      [aleph1In V, ctbl V (points V), finSubsetsIn V (points V), U]
      (by simp [aleph1In_mem, ctbl_mem points_mem, finSubsetsIn_mem points_mem, hU.mem])).of_iff
        fun _ _ ↦ Iff.rfl
  obtain ⟨L, hL, x, S, hl, h, rfl, -, hS, hb, hw, ht⟩ :=
    exists_sequence hU.mem hA hs hW hWc hU.mem hU.countable hH hR hstep hp hB
  obtain ⟨X, Z, hq, hX, hle, hx⟩ := exists_lower hU hL hl (fun n ↦ hs (h n))
    (fun n ↦ hu (h n)) hS fun F Y hd hFY a hh ↦ by
      obtain ⟨n, hn, h'⟩ := ht _ hd a
      obtain ⟨D, hD, hr⟩ := exists_mask hU.mem hU.countable (hs (h n)) hFY (hh n hn)
      obtain ⟨C, -, ⟨_, _, he, _, _, he', hr⟩, ha⟩ := h' ⟨D, hD, _, _, rfl, _, _, rfl, hr⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact ⟨n, C, hr, ha⟩
  refine ⟨X, Z, hq, hX, hle 0, avoids_pair.mpr fun z hz ↦ ?_, fun d hd ↦ ?_⟩
  · obtain ⟨n, hn⟩ := hx z hz
    exact hb n z hn
  · obtain ⟨n, hn⟩ := hw _ hd
    exact ⟨_, h n, hle n, hn⟩

end TopologyByExample.Forcing.RandomTrees.IdealChains
