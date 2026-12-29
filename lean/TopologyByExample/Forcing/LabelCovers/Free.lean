/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Filters
public import TopologyByExample.Forcing.LabelCovers.Properties
public import TopologyByExample.Forcing.LabelCovers.Poset
import TopologyByExample.Forcing.Boolean.Event
import TopologyByExample.Forcing.LabelCovers.Ccc
import TopologyByExample.Forcing.LabelCovers.Free.Cone
import TopologyByExample.Forcing.RandomSouslin.Cross

/-!
# Unbounded free sets from the filter axiom

For the order of finite free sets, the singleton conditions are indexed
by all countable ordinals. The countable chain condition gives a cone
where it is dense to contain a vertex above any specified ordinal. A
filter meeting these dense sets has an unbounded free union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

open ForcingPoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B H R : ZFSet.{u}}

private theorem free_cone (hR : R ∈ V) (hc : HasCCC V (poset hR)) :
    ∃ p ∈ (poset hR).P, ∀ r, (poset hR).Le r p → ∀ j ∈ aleph1In V,
      ∃ s, (poset hR).Le s r ∧ ∃ i ∈ s, j ∈ i := by
  have hm := pairSep_mem (P := fun i q ↦ i ∈ q) (by zfdef) aleph1In_mem (poset hR).P_mem
  obtain ⟨p, hp, he⟩ := hc.exists_below_cofinal hm (by
    intro j hj
    have hi := succ_mem_aleph1 hj
    have hq := singleton_mem_poset (hR := hR) hi
    exact ⟨_, hi, _, hq, ZFSet.mem_insert _ _,
      pair_mem_pairSep.mpr ⟨hi, hq, ZFSet.mem_singleton.mpr rfl⟩⟩)
  refine ⟨p, hp, fun r hr j hj ↦ ?_⟩
  obtain ⟨i, _, hji, q, _, hq, s, hs, hs'⟩ := he r hr j hj
  exact ⟨s, hs, i, (le_iff.mp hs').2.2 (pair_mem_pairSep.mp hq).2.2, hji⟩

/-- The filter axiom for the preserving orders gives unbounded free sets for
all block relations if their orders preserve the tests. -/
theorem freeBlocksIn_of_filters
    (hk : ∀ R, ∀ hR : R ∈ V, Blocks V R → Keeps (poset hR) B H)
    (h : Filters V B H) : FreeBlocksIn V := by
  intro R hR _ hb
  have hc := ccc hR hb
  obtain ⟨p, hp, he⟩ := free_cone hR hc
  let Q := (poset hR).below hp
  have hs : Q.P ⊆ (poset hR).P := fun _ h ↦ ((mem_below hp).mp h).mem_left
  have hq := hasInjectionIn_trans Q.P_mem (poset hR).P_mem aleph1In_mem
    (hasInjectionIn_of_subset Q.P_mem hs) (small_poset hR)
  let Δ := ZFSet.pairSep (fun j q ↦ ∃ i ∈ q, j ∈ i) (aleph1In V) Q.P
  have hd : Δ ∈ V := pairSep_mem (by zfdef) aleph1In_mem Q.P_mem
  obtain ⟨F, hF, hf, _, _, hdir, hmeet⟩ :=
    h Q hq (hc.below hp) ((hk R hR hb).below hp) Δ hd (by
      intro j hj r hr
      have hrp := (mem_below hp).mp hr
      obtain ⟨s, hsr, hi⟩ := he r hrp j hj
      have hle := (below_le hp).mpr ⟨hsr, hrp⟩
      exact ⟨s, hle, pair_mem_pairSep.mpr ⟨hj, hle.mem_left, hi⟩⟩)
  refine ⟨_, sUnion_mem hF, ?_, ?_, ?_⟩
  · intro i hi
    obtain ⟨q, hq', hqi⟩ := ZFSet.mem_sUnion.mp hi
    exact subset_of_mem_finSubsetsIn aleph1In_mem (mem_poset.mp (hs (hf hq'))).1 hqi
  · intro j hj
    obtain ⟨q, hq', h⟩ := hmeet j hj
    obtain ⟨i, hi, hji⟩ := (pair_mem_pairSep.mp h).2.2
    exact ⟨i, ZFSet.mem_sUnion.mpr ⟨q, hq', hi⟩, hji⟩
  intro i hi j hj hij
  obtain ⟨q, hq', hi⟩ := ZFSet.mem_sUnion.mp hi
  obtain ⟨r, hr, hj⟩ := ZFSet.mem_sUnion.mp hj
  obtain ⟨s, hsf, hsq, hsr⟩ := hdir q hq' r hr
  exact (mem_poset.mp (hs (hf hsf))).2 i ((le_iff.mp ((below_le hp).mp hsq).1).2.2 hi)
    j ((le_iff.mp ((below_le hp).mp hsr).1).2.2 hj) hij

end TopologyByExample.Forcing.LabelCovers
