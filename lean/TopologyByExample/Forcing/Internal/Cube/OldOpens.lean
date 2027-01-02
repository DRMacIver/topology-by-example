/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.Transfer
import TopologyByExample.Forcing.FormulaMeta.InModel

/-!
# Why the old cube topology needs rebuilding

A new subset `y` of the coordinates picks an internal family of old positive cylinders
in the extension. Its union determines `y` by testing singleton points. Thus the old
topology is no longer closed under unions, even if restricted to the old carrier.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

variable {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N]
  {I i y : ZFSet.{u}}

theorem singleton_point (hI : I ∈ M) (hi : i ∈ I) : {i} ∈ powersetIn M I :=
  (mem_powersetIn hI).mpr ⟨singleton_mem (trans hI hi),
    fun _ hj ↦ ZFSet.mem_singleton.mp hj ▸ hi⟩

/-- The positive open set at one coordinate. -/
def positive (M : Set ZFSet.{u}) [TransitiveZF M] (I i : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ i ∈ z) (powersetIn M I)

theorem positive_open (hI : I ∈ M) (hi : i ∈ I) : positive M I i ∈ opens M I := by
  refine (mem_opens hI).mpr ⟨⟨by unfold positive; in_model,
    ZFSet.sep_subset⟩, fun z hz ↦ ⟨{i}, singleton_mem_finSubsetsIn hI hi, fun w hw he ↦
      ZFSet.mem_sep.mpr ⟨hw, (he i (ZFSet.mem_singleton.mpr rfl)).mpr (ZFSet.mem_sep.mp hz).2⟩⟩⟩

/-- Select the old positive cylinders at the coordinates of `y` in an extension. -/
def selected (M : Set ZFSet.{u}) [TransitiveZF M] (I y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun U ↦ ∃ i ∈ y, ∀ z ∈ powersetIn M I, z ∈ U ↔ i ∈ z) (opens M I)

theorem selected_mem (h : M ⊆ N) (hI : I ∈ M) (hy : y ∈ N) :
    selected M I y ∈ powersetIn N (opens M I) := by
  unfold selected
  exact (mem_powersetIn (h (opens_mem hI))).mpr
    ⟨by in_model [h (powersetIn_mem hI), h (opens_mem hI)], ZFSet.sep_subset⟩

/-- Recover the selecting set by testing singletons against the union. -/
theorem decode_selected (hI : I ∈ M) (hy : y ⊆ I) :
    ZFSet.sep (fun i ↦ ({i} : ZFSet.{u}) ∈ ZFSet.sUnion (selected M I y)) I = y := by
  apply ZFSet.ext
  intro i
  rw [ZFSet.mem_sep, ZFSet.mem_sUnion]
  constructor
  · rintro ⟨hi, U, hU, h⟩
    obtain ⟨-, j, hj, he⟩ := ZFSet.mem_sep.mp hU
    exact ZFSet.mem_singleton.mp ((he _ (singleton_point hI hi)).mp h) ▸ hj
  · intro hi
    exact ⟨hy hi, positive M I i, ZFSet.mem_sep.mpr ⟨positive_open hI (hy hi), i, hi,
      fun z hz ↦ ZFSet.mem_sep.trans (and_iff_right hz)⟩, ZFSet.mem_sep.mpr
        ⟨singleton_point hI (hy hi), ZFSet.mem_singleton.mpr rfl⟩⟩

/-- Explicit failure of closure under a new internal union of old open sets. -/
theorem new_union (h : M ⊆ N) (hI : I ∈ M) (hy : y ∈ powersetIn N I) (hn : y ∉ M) :
    selected M I y ∈ powersetIn N (opens M I) ∧ ZFSet.sUnion (selected M I y) ∉ M := by
  obtain ⟨hy, hs⟩ := (mem_powersetIn (h hI)).mp hy
  refine ⟨selected_mem h hI hy, fun hu ↦ hn ?_⟩
  rw [← decode_selected hI hs]
  in_model

/-- If the old topology still works on the old points, there are no new points. -/
theorem points_eq_of_old_topology (h : M ⊆ N) (hI : I ∈ M)
    (ht : Internal.IsTopology N (powersetIn M I) (opens M I)) :
    powersetIn N I = powersetIn M I := by
  apply ZFSet.ext
  intro y
  refine ⟨fun hy ↦ (mem_powersetIn hI).mpr ⟨?_, ((mem_powersetIn (h hI)).mp hy).2⟩,
    fun hy ↦ points_mono h hI hy⟩
  by_contra hn
  obtain ⟨hs, hu⟩ := new_union h hI hy hn
  exact hu (trans (opens_mem hI) (ht.sUnion hs))

end TopologyByExample.Forcing.InternalCube
