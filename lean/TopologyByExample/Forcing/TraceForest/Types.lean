/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceForest.Gaps
public import TopologyByExample.Forcing.HechlerSouslin.Colour
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Combinatorics.Club

/-!
# Countably many traces for a restricted forest

A high vertex related to any point of a countable set has a predecessor
between the cut above the set and the prescribed bound. This predecessor
has the same trace on the set. One further representative accommodates
the empty trace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceForest

open TransitiveModel

open CoherentTree HechlerSouslin

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T F C δ γ y c : ZFSet.{u}}

local notation "O" => aleph1In V
local notation "D" => trim O T F

private theorem joined_iff (ht : IndexTree V O T) (hcy : c ∈ y) :
    Joined T y c ↔ ZFSet.pair c y ∈ T :=
  ⟨fun h ↦ h.resolve_left fun he ↦ ZFSet.mem_asymm hcy (edge_lt ht he), Or.inr⟩

private theorem early_type (ht : IndexTree V O T) (hf : ZFSet.IsFunc O O F)
    (hd : δ ∈ O) (hg : γ ∈ O) (hdg : δ ∈ γ) (hfg : apply F δ ∈ γ)
    (hb : C ⊆ δ) (hy : y ∈ O) (hc : ∃ c ∈ C, Joined D y c) :
    ∃ z ∈ γ, ∀ c ∈ C, Joined D y c ↔ Joined D z c := by
  by_cases he : y ∈ γ
  · exact ⟨_, he, fun _ _ ↦ Iff.rfl⟩
  have hg' := (isOrdinal_aleph1In.mem hg).isTransitive
  have hgy := ((isOrdinal_aleph1In.mem hy).mem_or_subset
    (isOrdinal_aleph1In.mem hg)).resolve_left he
  have hdy := hgy hdg
  have hnt : y ∉ apply F δ := fun h ↦ he (hg' _ hfg h)
  have h := trim_tree ht hf
  obtain ⟨a, ha, hja⟩ := hc
  have had := hb ha
  have hay := (joined_iff h ((isOrdinal_aleph1In.mem hy).mem_trans had hdy)).mp hja
  obtain ⟨z, hz, hdz, hzf, hzy⟩ := (pair_mem_pairSep.mp hay).2.2.2 δ hd
    ((isOrdinal_aleph1In.mem hd).isTransitive _ had) hdy hnt
  have hzy' := trim_up hay hz ((isOrdinal_aleph1In.mem hz).mem_trans had hdz) hzy
  refine ⟨_, hg' _ hfg hzf, fun c hc ↦ ?_⟩
  have hcd := hb hc
  have hcy := (isOrdinal_aleph1In.mem hy).mem_trans hcd hdy
  have hcz := (isOrdinal_aleph1In.mem hz).mem_trans hcd hdz
  have hco := isOrdinal_aleph1In.isTransitive _ hd hcd
  rw [joined_iff h hcy, joined_iff h hcz]
  exact ⟨fun h' ↦ earlier h hco hz hy hcz h' hzy',
    fun h' ↦ h.trans _ hco _ hz _ hy h' hzy'⟩

theorem trim_traces (ht : IndexTree V O T) (hf : ZFSet.IsFunc O O F)
    (hm : T ∈ V) (hg : F ∈ V) :
    HasCountableTraces V (colourPoset V O D aleph1In_mem (trim_mem aleph1In_mem hm hg)) := by
  refine hasCountableTraces_of_types fun C hc hs hco ↦ ?_
  obtain ⟨δ, hd, hb⟩ := exists_bound_of_isCountableIn_aleph1 hc hs hco
  obtain ⟨γ, hγ, hdγ, hfγ⟩ := exists_mem_aleph1In_above hd (apply_mem_codomain hf hd)
  have hy : ∃ y ∈ O, (∃ z ∈ O, ∀ c ∈ C, ¬ Joined D z c) → ∀ c ∈ C, ¬ Joined D y c := by
    by_cases h : ∃ z ∈ O, ∀ c ∈ C, ¬ Joined D z c
    · obtain ⟨z, hz, he⟩ := h
      exact ⟨z, hz, fun _ ↦ he⟩
    exact ⟨δ, hd, fun he ↦ (h he).elim⟩
  obtain ⟨y, hy, hn⟩ := hy
  have hym := trans aleph1In_mem hy
  have hγm := trans aleph1In_mem hγ
  refine ⟨_, insert_mem hym hγm, fun z hz ↦ ?_,
    isCountableIn_insert hym hγm (isCountableIn_of_mem_aleph1In hγ), fun x hx ↦ ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact hy
    exact isOrdinal_aleph1In.isTransitive _ hγ hz
  by_cases he : ∃ c ∈ C, Joined D x c
  · obtain ⟨z, hz, h⟩ := early_type ht hf hd hγ hdγ hfγ (fun _ ↦ hb _) hx he
    exact ⟨_, ZFSet.mem_insert_of_mem _ hz, h⟩
  push Not at he
  exact ⟨_, ZFSet.mem_insert _ _, fun c hc ↦ iff_of_false (he c hc) (hn ⟨x, hx, he⟩ c hc)⟩

end TopologyByExample.Forcing.TraceForest
