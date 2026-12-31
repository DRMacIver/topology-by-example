/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Basic
import TopologyByExample.Forcing.Combinatorics.Centred

/-!
# Limits of centred families in binary cubes

Each coordinate of the limit records whether the ultrafilter contains the set of points
with that coordinate. Only finite intersections are needed to check convergence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {b K E F : ZFSet.{u}}

private theorem filter_limit (hb : b ∈ V) (hK : K ∈ V) (hF : DecidesOn V K F) :
    ∃ x ∈ powersetIn V b, ∀ U ∈ basic V b, Hits x U → ZFSet.sep (fun y ↦ Hits y U) K ∈ F := by
  let R (i : ZFSet.{u}) := ∃ D ∈ F, ∀ y ∈ K, y ∈ D ↔ i ∈ y
  let x := ZFSet.sep R b
  have hf := hF.mem
  have hx : x ∈ V := sep_mem_of_definable (by unfold R; zfdef) hb
  refine ⟨x, (mem_powersetIn hb).mpr ⟨hx, ZFSet.sep_subset⟩, ?_⟩
  intro U hU hu
  have hD (i) (hi : i ∈ fst U) : ∃ D ∈ F, ∀ y ∈ D, i ∈ y ↔ i ∈ x := by
    by_cases hm : i ∈ x
    · obtain ⟨D, hd, he⟩ := (ZFSet.mem_sep.mp hm).2
      exact ⟨D, hd, fun y hy ↦ iff_of_true ((he y (hF.sub _ hd hy)).mp hy) hm⟩
    have hib := basic_support hb hU hi
    have hiv := trans hb hib
    let D := ZFSet.sep (fun y ↦ i ∈ y) K
    have hd : D ∈ V := sep_mem_of_definable (by zfdef) hK
    have hh : D ∉ F := fun hd ↦ hm (ZFSet.mem_sep.mpr ⟨hib, _, hd, fun y hy ↦
      ZFSet.mem_sep.trans (and_iff_right hy)⟩)
    refine ⟨_, (hF.decides D hd ZFSet.sep_subset).resolve_left hh, ?_⟩
    intro y hy
    obtain ⟨hy, hn⟩ := ZFSet.mem_sdiff.mp hy
    exact iff_of_false (fun h ↦ hn (ZFSet.mem_sep.mpr ⟨hy, h⟩)) hm
  choose! D hd he using hD
  have hUV := trans (basic_mem hb) hU
  have hd' : ZFSet.sep (fun y ↦ Hits y U) K ∈ V :=
    sep_mem_of_definable (by zfdef [definable_hits]) hK
  refine hF.mem_of_finite ((finite_of_mem_finSubsetsIn hb (mem_basic hU).2.1).image D)
    (by rintro _ ⟨i, hi, rfl⟩; exact hd i hi) hd' ZFSet.sep_subset ?_
  intro y hy hs
  exact ZFSet.mem_sep.mpr ⟨hy, hu.congr fun i hi ↦ he i hi y (hs _ ⟨i, hi, rfl⟩)⟩

/-- A point adherent to every member of a definable centred family. -/
theorem Closed.clusterFor (h : Closed V b K) (hb : b ∈ V) (hK : K ∈ V)
    (hE : E ∈ V) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 V R)
    (hf : ∀ S : Set ZFSet.{u}, S.Finite → (∀ i ∈ S, i ∈ E) → ∃ x ∈ K, ∀ i ∈ S, R i x) :
    ∃ x ∈ K, ∀ U ∈ basic V b, Hits x U → ∀ i ∈ E, ∃ y ∈ K, Hits y U ∧ R i y := by
  let G := ZFSet.sep (fun D ↦ ∃ i ∈ E, ∀ y ∈ K, y ∈ D ↔ R i y) (powersetIn V K)
  have hg : G ∈ V := sep_mem_of_definable (by zfdef [hd]) (powersetIn_mem hK)
  have hg' (D) (hD : D ∈ G) : D ⊆ K := ((mem_powersetIn hK).mp (ZFSet.mem_sep.mp hD).1).2
  have hc : CentredOn V K G := by
    intro L _ hL hl
    have hh (D) (hD : D ∈ L) : ∃ i ∈ E, ∀ y ∈ K, y ∈ D ↔ R i y :=
      (ZFSet.mem_sep.mp (hL hD)).2
    choose! i hi he using hh
    obtain ⟨x, hx, hu⟩ := hf _ (hl.finite.image i)
      (by rintro _ ⟨D, hD, rfl⟩; exact hi D hD)
    exact ⟨x, hx, fun D hD ↦ (he D hD x hx).mpr (hu _ ⟨D, hD, rfl⟩)⟩
  obtain ⟨F, hF, he⟩ := hc.exists_decides hK hg hg'
  obtain ⟨x, hx, hv⟩ := filter_limit hb hK hF
  refine ⟨x, h.2 x hx ?_, ?_⟩
  · intro U hU hu
    obtain ⟨y, hy, h⟩ := hF.centred.exists_common hF.mem (Set.finite_singleton _)
      fun _ he ↦ he ▸ hv U hU hu
    exact ⟨y, hy, (ZFSet.mem_sep.mp (h _ rfl)).2⟩
  intro U hU hu i hi
  have hiv := trans hE hi
  let D := ZFSet.sep (R i) K
  have hd' : D ∈ V := sep_mem_of_definable (by zfdef [hd]) hK
  have hD : D ∈ G := ZFSet.mem_sep.mpr ⟨(mem_powersetIn hK).mpr ⟨hd', ZFSet.sep_subset⟩,
    _, hi, fun y hy ↦ ZFSet.mem_sep.trans (and_iff_right hy)⟩
  obtain ⟨y, hy, hh⟩ := hF.centred.exists_common hF.mem
    ((Set.finite_singleton D).insert (ZFSet.sep (fun y ↦ Hits y U) K))
    fun _ hh ↦ hh.elim (· ▸ hv U hU hu) (fun h ↦ h ▸ he hD)
  exact ⟨y, hy, (ZFSet.mem_sep.mp (hh _ (.inl rfl))).2, (ZFSet.mem_sep.mp (hh _ (.inr rfl))).2⟩

end TopologyByExample.Forcing.SplittingLimit
