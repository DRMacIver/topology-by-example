/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Build.Avoid
public import TopologyByExample.Forcing.LabelCovers.Build.Cylinder
import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# Reserving parts of old differences

Before choosing a new distinguished set, reserve a non-null part of each
non-null difference between an earlier set and a finite union of earlier ones.
One additional avoidance request per difference suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {f T a r : ZFSet.{u}}

/-- Each term of the sequence is a non-null part of the given set when possible. -/
def Reserves (T f : ZFSet.{u}) : Prop :=
  ¬ Null T → ∀ k ∈ ZFSet.omega, apply f k ⊆ T ∧ ¬ Null (apply f k)

theorem def_reserves : Definable2 V Reserves := by
  unfold Reserves
  zfdef [def_null]

theorem Code.reserve (h : Code V T) : ∃ f ∈ jobs V, Reserves T f := by
  have hm := h.mem
  obtain ⟨f, hf, hh, he⟩ := exists_selector_of_definable (M := V) omega_mem codes_mem
    (P := fun k U ↦ Tiny (fine k) U ∧ (¬ Null T → U ⊆ T ∧ ¬ Null U))
    (by unfold fine; zfdef [def_tiny, def_null]) (by
      intro k hk
      by_cases ht : Null T
      · exact ⟨∅, mem_codes.mpr code_bot, null_empty _ (fine_mem hk), fun h ↦ (h ht).elim⟩
      obtain ⟨U, hu, hs, hn, he⟩ := h.shrink ht (fine_mem hk)
      exact ⟨U, hu, he, fun _ ↦ ⟨hs, hn⟩⟩)
  exact ⟨f, mem_jobs.mpr ⟨hf, hh, fun k hk ↦ (he k hk).1⟩, fun hn k hk ↦ (he k hk).2 hn⟩

theorem Reserves.spare {S : ZFSet.{u}} (h : Reserves T f) (he : Escapes f S) (hp : ¬ Null T) :
    ¬ Null (T \ S) := by
  obtain ⟨k, hk, hh⟩ := he
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨hs, hn⟩ := h hp _ (zfNat_mem_omega i)
  have hm := hh _ (zfNat_mem_omega i) fun h ↦ (lt_irrefl i) (zfNat_mem_iff.mp h)
  intro ht
  refine hn ((ht.union hm).mono fun s hx ↦ ?_)
  have h' := hs hx
  simp only [ZFSet.mem_union, ZFSet.mem_sdiff, ZFSet.mem_inter]
  tauto

theorem reserve_family (ha : a ∈ aleph1In V) (hr : r ∈ V) (hf : ZFSet.IsFunc a (codes V) r) :
    ∃ A ∈ V, IsCountableIn V A ∧ A ⊆ jobs V ∧
      ∀ i ∈ a, ∀ F ∈ finSubsetsIn V a, ∃ f ∈ A, Reserves (apply r i \ join r F) f := by
  have hm := trans aleph1In_mem ha
  have hc := isCountableIn_of_mem_aleph1In ha
  have hu := finSubsetsIn_mem hm
  have hb : rndBinSeqs ∈ V := rndBinSeqs_mem
  obtain ⟨u, hU, huf, hue⟩ := exists_selector_of_definable (prod_mem hm hu) jobs_mem
    (P := fun p f ↦ ∀ i ∈ a, ∀ F ∈ finSubsetsIn V a, p = ZFSet.pair i F →
      Reserves (apply r i \ join r F) f)
    (by simp only [join, diff_eq]; zfdef [def_reserves]) (by
      intro p hp
      obtain ⟨i, hi, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
      have hfi := ((mem_finSubsetsIn hm).mp hF).2.2
      have hv (x) (hx : x ∈ a) := mem_codes.mp (apply_mem_codomain hf hx)
      have hj := code_join hfi fun j hj ↦ hv j (subset_of_mem_finSubsetsIn hm hF hj)
      obtain ⟨f, hfm, he⟩ := ((hv i hi).diff hj).reserve
      refine ⟨f, hfm, fun j _ G _ heq ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact he)
  have huc := isCountableIn_ran (prod_mem hm hu)
    (isCountableIn_prod hm hu hc (isCountableIn_finSubsetsIn hm hc)) hU huf
  refine ⟨_, ran_mem hU, huc, ?_, fun i hi F hF ↦ ?_⟩
  · intro f h
    obtain ⟨p, hp⟩ := mem_ran.mp h
    exact (ZFSet.pair_mem_prod.mp (huf.1 hp)).2
  have hp := ZFSet.pair_mem_prod.mpr ⟨hi, hF⟩
  exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc huf)
    ((dom_eq_of_isFunc huf).symm ▸ hp)⟩, hue _ hp i hi F hF rfl⟩

end TopologyByExample.Forcing.LabelCovers.Build
