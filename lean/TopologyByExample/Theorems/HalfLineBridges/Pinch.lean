/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Interval
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.HalfLineBridges.Wrap
import Mathlib.Order.Interval.Set.IsoIoo
import Mathlib.Tactic.Linarith

/-!
# A fixed-point-free map into an open circle

Over a closed interval inside the open circle advance the angular
coordinate by a strictly positive amount smaller than one period.
Both endpoints go to the same interior point, to which everything
outside the interval is also sent.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace SmallArcs

open Circles Bands

attribute [local instance] Bands.two_pos

theorem no_return {u d : ℝ} (hd : d ∈ Ioo (0 : ℝ) 2) :
    ((u + d : ℝ) : Loop) ≠ (u : Loop) := by
  intro he
  have hne : u < u + d := lt_add_of_pos_right _ hd.1
  have ht : u + d ∈ Ico u (u + 2) := ⟨hne.le, by linarith [hd.2]⟩
  have hu : u ∈ Ico u (u + 2) := ⟨le_rfl, by linarith⟩
  exact hne.ne ((AddCircle.injOn_coe_Ico 2 u ht hu he).symm)

theorem turn {a b c : ℝ} (ha : a < c) (hb : c < b) :
    ∃ g : ℝ → Loop, Continuous g ∧ g a = strip c ∧ g b = strip c ∧
      ∀ t ∈ Icc a b, g t ≠ strip t := by
  let l := coord c - coord a
  let r := coord c + 2 - coord b
  have hl : 0 < l := sub_pos.mpr (increasing ha)
  have hr : r < 2 := by unfold r; linarith [increasing hb]
  have hlr : l < r := by unfold l r; linarith [across a b]
  let d := (stretch (ha.trans hb)).symm.trans (stretch hlr)
  have hda : d a = l := by
    have he := (stretch (ha.trans hb)).symm_apply_apply 0
    rw [stretch_start] at he
    simp only [d, OrderIso.trans_apply, he, stretch_start]
  have hdb : d b = r := by
    have he := (stretch (ha.trans hb)).symm_apply_apply 1
    rw [stretch_end] at he
    simp only [d, OrderIso.trans_apply, he, stretch_end]
  have hc : Continuous coord :=
    continuous_subtypeVal.comp (orderIsoIooNegOneOne ℝ).toHomeomorph.continuous
  have hm : Continuous ((↑) : ℝ → Loop) := AddCircle.continuous_mk' _
  refine ⟨fun t ↦ ((coord t + d t : ℝ) : Loop),
    hm.comp (hc.add d.toHomeomorph.continuous), ?_, ?_, ?_⟩
  · change ((coord a + d a : ℝ) : Loop) = strip c
    rw [hda, show coord a + l = coord c by unfold l; linarith]
    rfl
  · change ((coord b + d b : ℝ) : Loop) = strip c
    rw [hdb, show coord b + r = coord c + 2 by unfold r; linarith,
      AddCircle.coe_add_period]
    rfl
  intro t ht
  exact no_return ⟨hl.trans_le (hda.symm.trans_le (d.monotone ht.1)),
    lt_of_le_of_lt ((d.monotone ht.2).trans_eq hdb) hr⟩

theorem no_fixed_point {Y : Type} [TopologicalSpace Y] (hq : QuasiRegularSpace Y)
    {e : Loop → Y} (he : IsOpenEmbedding e) : ¬FixedPointProperty Y := by
  let f := e ∘ strip
  have hf : IsOpenEmbedding f := he.comp strip_embedding
  obtain ⟨a, b, hab, hc⟩ := closed_interval hq hf
  obtain ⟨c, ha, hb⟩ := exists_between hab
  obtain ⟨g, hg, hga, hgb, hg'⟩ := turn ha hb
  let k : Y → Y := fun _ ↦ f c
  have hp : Continuous (paste f a b (e ∘ g) k) :=
    paste_continuous hf hc (he.continuous.comp hg) continuous_const
      (congrArg e hga) (congrArg e hgb)
  intro _
  obtain ⟨y, hy⟩ := FixedPointProperty.out _ hp
  by_cases hm : y ∈ f '' Icc a b
  · obtain ⟨t, ht, rfl⟩ := hm
    rw [paste_at hf _ _ ht] at hy
    exact hg' t ht (he.injective hy)
  rw [paste_outside _ _ hm] at hy
  exact hm ⟨c, ⟨ha.le, hb.le⟩, hy⟩

end SmallArcs

end TopologyByExample.HalfLineBridges
