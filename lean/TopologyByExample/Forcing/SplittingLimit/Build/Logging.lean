/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Pages

/-!
# Registering the fixed and tree-selected tables

The fixed table needs no preliminary test because no point has split over its
own level. For a tree, choose any branch passing the tests with the countable
lists of compact exclusions. The two requests on each page are added together.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {a b H R Q J Z M N W C : ZFSet.{u}}

/-- The chosen branch, if one is needed, has all its requests on the list. -/
def Selected (V : Set ZFSet.{u}) [TransitiveModel V] (H J a b C N : ZFSet.{u}) : Prop :=
  ∃ Z ∈ V, ∃ W ∈ V, Z ⊆ apply H b ∧ IsCountableIn V Z ∧ IsCountableIn V W ∧
    (∀ D ∈ W, Closed V b D ∧ IsCountableIn V D) ∧
    ((∃ r ∈ paths V C, Ready V H J b a (output b C r) Z W) →
      ∃ r ∈ paths V C, Logged V H J b (output b C r) N)

theorem log_ready (h : Working V a H Q R) (hr : Register V a H Q J)
    (hb : b ∈ insert a a) (hz : Z ∈ V)
    (hw : ∀ F ∈ finSubsetsIn V R, exclusion V b F ∈ W)
    (hp : Ready V H J b a Z (forked H a b) W) :
    ∃ N, Addition V a H R N ∧ Logged V H J b Z N := by
  have hm := h.frame.at_mem hb
  have hc := isCountableIn_of_mem_aleph1In (below_small h.frame.small hb)
  have hh := h.frame.mem
  have hj := hr.mem
  obtain ⟨P, hP, hs⟩ := Addition.of_family hm hc
    (G := fun i ↦ pointRequest V H b (points H b Z i)) (by zfdef)
    (fun _ hi ↦ point_request_mem hh hm (points_mem hh hm hz (trans hm hi)))
    (fun i hi ↦ point_request_fresh h hb (points_mem hh hm hz (trans hm hi))
      ZFSet.sep_subset hw (hp _ hi).1)
  have hf : ∀ i ∈ b, Family J b (plates J b Z i) := by
    intro i _ j hjp
    have ht := mem_plates.mp hjp
    exact ⟨ht.1, (h.frame.ordinal hb).subset_of_mem ht.2.1⟩
  obtain ⟨L, hL, ht⟩ := Addition.of_family hm hc
    (G := fun i ↦ lowerRequest V H b (plates J b Z i)) (by zfdef)
    (fun _ hi ↦ lower_request_mem hh hm (plates_mem hj hm hz (trans hm hi)))
    (fun i hi ↦ lower_request_fresh h hr hb (plates_mem hj hm hz (trans hm hi))
      (hf i hi) (hp _ hi).2)
  exact ⟨P ∪ L, hP.union hL, fun i hi ↦
    ⟨ZFSet.mem_union.mpr (.inl (hs i hi)), ZFSet.mem_union.mpr (.inr (ht i hi))⟩⟩

theorem log_fixed (h : Working V a H Q R) (hr : Register V a H Q J) (hz : Z ∈ V) :
    ∃ N, Addition V a H R N ∧ Logged V H J a Z N := by
  obtain ⟨W, _, hw⟩ := exclusion_list h.frame h.act (last a)
  have hn : ∀ x ∈ forked H a a, False := fun _ ht ↦
    fork_self (fun _ ↦ h.frame.top_sub) (mem_forked.mp ht).2
  exact log_ready h hr (last a) hz hw (fun _ _ ↦
    ⟨fun _ ht ↦ (hn _ ht).elim, fun _ ht ↦ (hn _ ht).elim⟩)

theorem log_tree (h : Working V a H Q R) (hr : Register V a H Q J)
    (hb : b ∈ insert a a) (hc : C ∈ V) :
    ∃ N, Addition V a H R N ∧ Selected V H J a b C N := by
  obtain ⟨W, hex, hw⟩ := exclusion_list h.frame h.act hb
  obtain ⟨hm, hs, hzc, hwm, hwc, hd⟩ := hex
  by_cases ht : ∃ r ∈ paths V C, Ready V H J b a (output b C r) (forked H a b) W
  · obtain ⟨r, hpath, hp⟩ := ht
    have ho := output_mem (h.frame.at_mem hb) hc (trans (paths_mem hc) hpath)
    obtain ⟨N, hN, hlog⟩ := log_ready h hr hb ho hw hp
    exact ⟨N, hN, _, hm, _, hwm, hs, hzc, hwc, hd, fun _ ↦ ⟨r, hpath, hlog⟩⟩
  exact ⟨∅, .empty, _, hm, _, hwm, hs, hzc, hwc, hd, fun h ↦ (ht h).elim⟩

theorem Selected.mono (h : Selected V H J a b C N) (hs : N ⊆ M) : Selected V H J a b C M := by
  obtain ⟨Z, hz, W, hw, hsub, hc, hc', hD, hp⟩ := h
  refine ⟨Z, hz, W, hw, hsub, hc, hc', hD, fun ht ↦ ?_⟩
  obtain ⟨r, hr, h⟩ := hp ht
  exact ⟨r, hr, h.mono hs⟩

end TopologyByExample.Forcing.SplittingLimit.Build
