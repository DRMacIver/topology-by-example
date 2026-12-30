/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Axis.Punctiform
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DispersionPoint
import Mathlib.Tactic.NormNum

/-!
# Cuts and a countable dispersion set on the midpoint axis

Every interior position cuts the axis, but neither endpoint does.
Removing all rational positions leaves a totally disconnected set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Axis

open Midpoint

variable {E J : Set ℝ}

/-- Traces of intervals of real positions are connected. -/
theorem trace (h : Thin E) (hj : IsPreconnected J) :
    IsPreconnected ((pos (E := E)) ⁻¹' J) := by
  have := hj.ordConnected
  have hc : IsPreconnected (J ∩ interval) :=
    (inferInstance : OrdConnected (J ∩ interval)).isPreconnected
  rw [← IsInducing.subtypeVal.isPreconnected_image]
  have he : Subtype.val '' (pos (E := E) ⁻¹' J) = line E (J ∩ interval) := by
    refine Subset.antisymm ?_ ?_
    · rintro _ ⟨p, hp, rfl⟩
      exact ⟨p.property.1, mem_axis.mpr ⟨⟨hp, position p.property⟩, level p.property⟩⟩
    intro p hp
    have hp' : p ∈ line E interval :=
      ⟨hp.1, mem_axis.mpr ⟨(position hp).2, level hp⟩⟩
    exact ⟨⟨p, hp'⟩, (position hp).1, rfl⟩
  rw [he]
  exact Midpoint.connected h hc inter_subset_right

/-- No endpoint is a cut point. -/
theorem not_all_cut (h : Thin E) : ¬CutPointSpace (Points E) := by
  intro hc
  let p := atPos E (-1) (by simp)
  have he : ({p}ᶜ : Set (Points E)) = pos ⁻¹' Ioi (-1 : ℝ) := by
    ext q
    change q ≠ p ↔ -1 < pos q
    exact ⟨fun hn ↦ lt_of_le_of_ne (position q.property).1
      (fun he ↦ hn (injective_pos E he.symm)), fun hm he ↦ hm.ne (congrArg pos he.symm)⟩
  apply hc.cut p
  rw [he]
  exact trace h isPreconnected_Ioi

/-- Every interior point is a cut point. -/
theorem cut (p : Points E) (hp : pos p ∈ Ioo (-1 : ℝ) 1) :
    ¬IsPreconnected ({p}ᶜ : Set (Points E)) := by
  intro hc
  let a := atPos E (-1) (by simp)
  let b := atPos E 1 (by simp)
  have ha : a ∈ ({p}ᶜ : Set (Points E)) := fun e ↦ hp.1.ne (congrArg pos e)
  have hb : b ∈ ({p}ᶜ : Set (Points E)) := fun e ↦ hp.2.ne (congrArg pos (Eq.symm e))
  obtain ⟨q, hq, he⟩ := (hc.image _ (continuous_pos E).continuousOn).Icc_subset
    (mem_image_of_mem _ ha) (mem_image_of_mem _ hb) (show pos p ∈ Icc (pos a) (pos b)
      from ⟨hp.1.le, hp.2.le⟩)
  exact hq (injective_pos E he)

/-- The cut points are exactly the interior positions. -/
theorem cut_iff (h : Thin E) (p : Points E) :
    ¬IsPreconnected ({p}ᶜ : Set (Points E)) ↔ pos p ∈ Ioo (-1 : ℝ) 1 := by
  refine ⟨fun hn ↦ ?_, cut p⟩
  by_contra hp
  apply hn
  have hb := position p.property
  rcases eq_or_lt_of_le hb.1 with he | hl
  · have hs : ({p}ᶜ : Set (Points E)) = pos ⁻¹' Ioi (pos p) := by
      ext q
      change q ≠ p ↔ pos p < pos q
      exact ⟨fun hq ↦ lt_of_le_of_ne (he.symm.le.trans (position q.property).1)
        (fun e ↦ hq (injective_pos E e.symm)), fun hq e ↦ hq.ne (congrArg pos e.symm)⟩
    rw [hs]
    exact trace h isPreconnected_Ioi
  have he : pos p = 1 := le_antisymm hb.2 (not_lt.mp fun hr ↦ hp ⟨hl, hr⟩)
  have hs : ({p}ᶜ : Set (Points E)) = pos ⁻¹' Iio (pos p) := by
    ext q
    change q ≠ p ↔ pos q < pos p
    exact ⟨fun hq ↦ lt_of_le_of_ne ((position q.property).2.trans he.ge)
      (fun e ↦ hq (injective_pos E e)), fun hq e ↦ hq.ne (congrArg pos e)⟩
  rw [hs]
  exact trace h isPreconnected_Iio

theorem has_cut (h : Thin E) : HasCutPoint (Points E) where
  toPreconnectedSpace := (connected h).toPreconnectedSpace
  exists_point := ⟨atPos E 0 (by simp), cut _ (by
    change (0 : ℝ) ∈ Ioo (-1) 1
    norm_num)⟩

/-- The two halves give a partition into nontrivial connected sets. -/
theorem not_biconnected (h : Thin E) : ¬BiconnectedSpace (Points E) := by
  intro hc
  have hp := hc.partition_subsingleton _ _ (trace h (isPreconnected_Iic (a := 0)))
    (trace h (isPreconnected_Ioi (a := 0))) (Set.disjoint_left.mpr fun _ ha hb ↦
      not_lt_of_ge ha hb)
    (by rw [← preimage_union, Iic_union_Ioi, preimage_univ])
  rcases hp with hp | hp
  · have he := hp (x := atPos E (-1) (by simp)) (show (-1 : ℝ) ≤ 0 by norm_num)
      (y := atPos E 0 (by simp)) (show (0 : ℝ) ≤ 0 from le_rfl)
    exact (show (-1 : ℝ) ≠ 0 by norm_num) (congrArg pos he)
  have he := hp (x := atPos E 1 (by simp)) (show (0 : ℝ) < 1 from zero_lt_one)
    (y := atPos E (1/2) (by norm_num)) (show (0 : ℝ) < 1 / 2 by norm_num)
  exact (show (1 : ℝ) ≠ 1 / 2 by norm_num) (congrArg pos he)

/-- The points at rational positions form a countable dispersion set. -/
theorem dispersion (E : Set ℝ) : HasCountableDispersionSet (Points E) := by
  let D := (pos (E := E)) ⁻¹' range (fun q : ℚ ↦ (q : ℝ))
  refine ⟨D, (countable_range _).preimage (injective_pos E), ?_⟩
  intro K hs hc p hp q hq
  have hlt {a b : Points E} (ha : a ∈ K) (hb : b ∈ K) : ¬ pos a < pos b := by
    intro h
    obtain ⟨r, hr, hr'⟩ := exists_rat_btwn h
    obtain ⟨z, hz, hz'⟩ := (hc.image _ (continuous_pos E).continuousOn).Icc_subset
      (mem_image_of_mem _ ha) (mem_image_of_mem _ hb) ⟨hr.le, hr'.le⟩
    exact hs hz ⟨r, hz'.symm⟩
  exact injective_pos E (le_antisymm (le_of_not_gt (hlt hq hp)) (le_of_not_gt (hlt hp hq)))

/-- The properties of a midpoint axis that need only thin sites. -/
theorem properties (h : Thin E) :
    ConnectedSpace (Points E) ∧ StronglyChoquetSpace (Points E) ∧
      SubmetrizableSpace (Points E) ∧ FixedPointProperty (Points E) ∧
      (∀ p : Points E, ¬IsPreconnected ({p}ᶜ : Set (Points E)) ↔
        pos p ∈ Ioo (-1 : ℝ) 1) ∧ HasCountableDispersionSet (Points E) :=
  ⟨connected h, choquet E, submetric E, fixed h, cut_iff h, dispersion E⟩

end Axis

end TopologyByExample.LuzinResolution
