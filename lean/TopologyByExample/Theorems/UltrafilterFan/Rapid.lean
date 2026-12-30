/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UltrafilterFan.Finite
public import Mathlib.Order.OrderIsoNat
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Spaces.UltrafilterSelection

/-!
# Strong fan tightness and rapid P-points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterFan

noncomputable section

open SetTheory SingleUltrafilter UltrafilterSelection TreePiWeights

variable {U : Ultrafilter ℕ}

/-- Singletons selected from the rows give exactly the selection principle
on the ultrafilter. -/
theorem selects (ht : FanTightness .one (SingleUltrafilter U)) : Selects U := by
  intro A ha
  obtain ⟨B, hb, hs, hc⟩ := ht.out (point U) (fun n ↦ nat U '' A n)
    (fun n ↦ adheres.mpr (ha n))
  have pick (n : ℕ) : ∃ k ∈ A n, B n = {nat U k} := by
    obtain ⟨b, he⟩ := hs n
    obtain ⟨k, hk, hkb⟩ := hb n (show b ∈ B n by rw [he]; exact rfl)
    exact ⟨k, hk, hkb.symm ▸ he⟩
  choose x hx he using pick
  refine ⟨x, hx, adheres.mp (closure_mono ?_ hc)⟩
  refine iUnion_subset fun n ↦ ?_
  rw [he]
  exact singleton_subset_iff.mpr ⟨x n, mem_range_self n, rfl⟩

/-- The increasing enumeration of a member can dominate any prescribed
sequence. The inequality counts elements at or below each bound. -/
def Rapid (U : Ultrafilter ℕ) : Prop :=
  ∀ f : ℕ → ℕ, ∃ A ∈ U, ∀ n : ℕ, {a ∈ A | a ≤ f n}.ncard ≤ n

theorem rapid (hf : IsFreeUltrafilter U) (hs : Selects U) : Rapid U := by
  intro f
  let A (k : ℕ) := ⋂ i ≤ k, (Iic (f i))ᶜ
  have hm (k) : A k ∈ U := (Filter.biInter_mem (finite_Iic k)).mpr
    fun i _ ↦ hf (finite_Iic _).compl_mem_cofinite
  obtain ⟨x, hx, hu⟩ := hs A hm
  refine ⟨_, hu, fun n ↦ ?_⟩
  have hsub : {a ∈ range x | a ≤ f n} ⊆ x '' Iio n := by
    rintro _ ⟨⟨k, rfl⟩, hk⟩
    refine ⟨k, mem_Iio.mpr (lt_of_not_ge ?_), rfl⟩
    exact fun h ↦ mem_iInter₂.mp (hx k) n h (mem_Iic.mpr hk)
  exact (ncard_le_ncard hsub ((finite_Iio _).image x)).trans
    ((ncard_image_le (finite_Iio _)).trans_eq (ncard_Iio_nat _))

/-- Bound the exceptions to the pseudointersection row by row. Thin it
using rapidity and enumerate the remaining member in increasing order. -/
theorem selects_of_rapid (hp : IsPPointUltrafilter U) (hr : Rapid U) : Selects U := by
  intro A ha
  obtain ⟨B, hb, hfin⟩ := (pPoint_iff hp.1).mp hp A ha
  choose f hf using fun n ↦ (hfin n).bddAbove
  obtain ⟨C, hc, hs⟩ := hr f
  let D := B ∩ C
  have hd : D ∈ U := inter_mem hb hc
  have hi : D.Infinite := fun he ↦ notMem_of_finite hp.1 he hd
  have := hi.to_subtype
  let e := Nat.Subtype.orderIsoOfNat D
  let x (n : ℕ) := (e n).val
  have hx : StrictMono x := fun _ _ h ↦ e.strictMono h
  refine ⟨x, fun n ↦ ?_, mem_of_superset hd ?_⟩
  · by_contra hn
    have hle : x n ≤ f n := hf n ⟨(e n).property.1, hn⟩
    have ht : {a ∈ C | a ≤ f n}.Finite := (finite_Iic (f n)).subset fun _ h ↦ h.2
    have hlt := ncard_le_ncard_of_injOn (s := Iic n) (t := {a ∈ C | a ≤ f n}) x
      (fun i h ↦ ⟨(e i).property.2, (hx.monotone h).trans hle⟩) hx.injective.injOn ht
    rw [ncard_Iic_nat] at hlt
    exact (Nat.lt_succ_self n).not_ge (hlt.trans (hs n))
  · exact fun k hk ↦ ⟨e.symm ⟨k, hk⟩, by simp [x]⟩

theorem strong_iff (hf : IsFreeUltrafilter U) :
    FanTightness .one (SingleUltrafilter U) ↔ IsPPointUltrafilter U ∧ Rapid U := by
  constructor
  · exact fun ht ↦ ⟨(fan_iff hf).mp (FanTightness.of_strong ht), rapid hf (selects ht)⟩
  · exact fun h ↦ (selects_of_rapid h.1 h.2).strongFan

end

end TopologyByExample.UltrafilterFan
