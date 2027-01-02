/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Subspace
import TopologyByExample.Forcing.Internal.Map
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Cardinals.CountableGeneration

/-!
# Passing properties to subspaces

An open set in a closed subspace has a canonical lift, obtained by
adjoining the complement. The same lifting proof handles arbitrary
and countable covers. Neither argument uses a form of Choice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {S : Space M}

/-- Hausdorffness passes to all subspaces in the model. -/
theorem Hausdorff.subspace (h : Hausdorff S.carrier S.opens) (Y : S.Part) :
    Hausdorff Y.val Y.traces := by
  intro x hx y hy hne
  obtain ⟨U, hu, hxu, V, hv, hyv, hd⟩ := h x (Y.subset hx) y (Y.subset hy) hne
  exact ⟨_, Y.trace_open hu, ZFSet.mem_inter.mpr ⟨hxu, hx⟩,
    _, Y.trace_open hv, ZFSet.mem_inter.mpr ⟨hyv, hy⟩,
    fun z h₁ h₂ ↦ hd z (ZFSet.mem_inter.mp h₁).1 (ZFSet.mem_inter.mp h₂).1⟩

/-- Complete normality passes to all subspaces in the model. -/
theorem CompletelyNormal.subspace (h : CompletelyNormal M S.carrier S.opens) (Y : S.Part) :
    CompletelyNormal M Y.val Y.traces := by
  intro A ha B hb hd he
  obtain ⟨ham, has⟩ := (mem_powersetIn Y.mem).mp ha
  obtain ⟨hbm, hbs⟩ := (mem_powersetIn Y.mem).mp hb
  obtain ⟨U, hu, V, hv, hau, hbv, huv⟩ := h A
    ((mem_powersetIn S.carrier_mem).mpr ⟨ham, fun _ hx ↦ Y.subset (has hx)⟩) B
    ((mem_powersetIn S.carrier_mem).mpr ⟨hbm, fun _ hx ↦ Y.subset (hbs hx)⟩)
    (fun x hx h' ↦ hd x hx ((Y.adherent_iff has (hbs hx)).mpr h'))
    (fun x hx h' ↦ he x hx ((Y.adherent_iff hbs (has hx)).mpr h'))
  exact ⟨_, Y.trace_open hu, _, Y.trace_open hv,
    fun _ hx ↦ ZFSet.mem_inter.mpr ⟨hau hx, has hx⟩,
    fun _ hx ↦ ZFSet.mem_inter.mpr ⟨hbv hx, hbs hx⟩,
    fun x h₁ h₂ ↦ huv x (ZFSet.mem_inter.mp h₁).1 (ZFSet.mem_inter.mp h₂).1⟩

/-- Extend an open subset of a closed subspace in a canonical way. -/
theorem Space.Part.IsClosed.lift_open {Y : S.Part} (hy : Y.IsClosed) {W : ZFSet.{u}}
    (hw : W ∈ Y.traces) :
    W ∪ Yᶜ.val ∈ S.opens := by
  obtain ⟨U, hu, rfl⟩ := Y.mem_traces.mp hw
  have he : U ∩ Y.val ∪ Yᶜ.val = U ∪ Yᶜ.val := by
    ext x
    simp only [ZFSet.mem_union, ZFSet.mem_inter]
    refine ⟨fun h ↦ h.imp_left And.left, fun h ↦ ?_⟩
    rcases h with hx | hx
    · by_cases hd : x ∈ Y.val
      · exact .inl ⟨hx, hd⟩
      exact .inr (ZFSet.mem_sdiff.mpr ⟨S.topology.subset hu hx, hd⟩)
    · exact .inr hx
  rw [he]
  exact S.union_open hu hy

private theorem lift_cover {Y : S.Part} (hy : Y.IsClosed) {𝒰 : ZFSet.{u}}
    (h𝒰 : 𝒰 ∈ powersetIn M Y.traces) (hcov : Covers Y.val 𝒰) :
    ∃ 𝒱 ∈ powersetIn M S.opens, Covers S.carrier 𝒱 ∧
      (IsCountableIn M 𝒰 → IsCountableIn M 𝒱) ∧
      ((∃ 𝒲 ∈ finSubsetsIn M 𝒱, Covers S.carrier 𝒲) → ∃ ℱ ∈ finSubsetsIn M 𝒰, Covers Y.val ℱ) := by
  obtain ⟨hm, hs⟩ := (mem_powersetIn Y.traces_mem).mp h𝒰
  obtain ⟨f, hf⟩ := Map.graphOf hm S.opens_mem (· ∪ Yᶜ.val) (fun _ hw ↦ hy.lift_open (hs hw))
  let 𝒱 := insert Yᶜ.val (ran f.graph)
  have h𝒱 : 𝒱 ∈ powersetIn M S.opens := by
    refine (mem_powersetIn S.opens_mem).mpr ⟨insert_mem Yᶜ.mem f.ran_mem, fun W hw ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hw with rfl | hw
    · exact hy
    · exact f.ran_subset hw
  refine ⟨𝒱, h𝒱, ?_, fun hc ↦ isCountableIn_insert Yᶜ.mem f.ran_mem
    (f.countable_ran hm hc), ?_⟩
  · intro x hx
    by_cases hxy : x ∈ Y.val
    · obtain ⟨W, hw, hxw⟩ := hcov _ hxy
      exact ⟨_, ZFSet.mem_insert_of_mem _ (f.mem_ran.mpr ⟨W, hw, (hf W hw).symm⟩),
        ZFSet.mem_union.mpr (.inl hxw)⟩
    · exact ⟨Yᶜ.val, ZFSet.mem_insert _ _, ZFSet.mem_sdiff.mpr ⟨hx, hxy⟩⟩
  rintro ⟨𝒲, hw, hcw⟩
  obtain ⟨hws, hwf⟩ := (mem_finSubsetsIn_iff (trans (powersetIn_mem S.opens_mem) h𝒱)).mp hw
  let ℱ := ZFSet.sep (fun U ↦ ∃ V ∈ 𝒲, V ∩ Y.val = U) 𝒰
  refine ⟨ℱ, mem_finSubsetsIn_of_finite hm ?_ ZFSet.sep_subset, fun x hx ↦ ?_⟩
  · exact (hwf.image (· ∩ Y.val)).subset fun _ hu ↦ (ZFSet.mem_sep.mp hu).2
  · obtain ⟨V, hv, hxv⟩ := hcw x (Y.subset hx)
    rcases ZFSet.mem_insert_iff.mp (hws hv) with rfl | hvl
    · exact ((ZFSet.mem_sdiff.mp hxv).2 hx).elim
    obtain ⟨U, hu, he⟩ := f.mem_ran.mp hvl
    have eq : V ∩ Y.val = U := by
      rw [he, hf U hu]
      ext y
      rw [ZFSet.mem_inter, ZFSet.mem_union]
      refine ⟨fun h ↦ h.1.resolve_right (fun k ↦ (ZFSet.mem_sdiff.mp k).2 h.2), fun h ↦ ?_⟩
      exact ⟨.inl h, Y.traces_topology.subset (hs hu) h⟩
    exact ⟨U, ZFSet.mem_sep.mpr ⟨hu, V, hv, eq⟩, eq ▸ ZFSet.mem_inter.mpr ⟨hxv, hx⟩⟩

/-- Each closed subspace of a compact space is compact in the model. -/
theorem Compact.closed_subspace (h : Compact M S.carrier S.opens) {Y : S.Part}
    (hy : Y.IsClosed) : Compact M Y.val Y.traces := by
  intro 𝒰 hu hc
  obtain ⟨V, hv, hcov, _, back⟩ := lift_cover hy hu hc
  exact back (h V hv hcov)

/-- Canonical lifts preserve countability without any choice of representatives. -/
theorem CountablyCompact.closed_subspace (h : CountablyCompact M S.carrier S.opens)
    {Y : S.Part} (hy : Y.IsClosed) : CountablyCompact M Y.val Y.traces := by
  intro 𝒰 hu hc hcov
  obtain ⟨V, hv, hcov', small, back⟩ := lift_cover hy hu hcov
  exact back (h V hv (small hc) hcov')

end TopologyByExample.Forcing.Internal
