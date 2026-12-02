/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferCorridorNative

/-!
# Boundary limits in the native strip chart

Convergence to the upper edge under the original blowdown is equivalent to
convergence of longitude and escape of real height to positive infinity. The
central vertical line misses every earlier ladder-band support.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- Escape in the real height coordinate is precisely approach to the original upper edge. -/
theorem tendsto_height_of_nativeHeight {A : Type*} {l : Filter A}
    {r : A → Ioo (0 : ℝ) 1} (hr : Tendsto (fun i ↦ nativeHeight (r i)) l atTop) :
    Tendsto (fun i ↦ (r i : ℝ)) l (𝓝 1) := by
  apply tendsto_order.mpr
  constructor
  · intro b hb
    obtain ⟨s, hs, hs1⟩ := exists_between (max_lt hb zero_lt_one)
    have hs0 : 0 < s := (le_max_right b 0).trans_lt hs
    have hbs : b < s := (le_max_left b 0).trans_lt hs
    filter_upwards [hr.eventually_ge_atTop (nativeHeight ⟨s, hs0, hs1⟩)] with i hi
    exact hbs.trans_le (show s ≤ (r i : ℝ) from nativeHeight.le_iff_le.mp hi)
  · intro b hb
    exact Eventually.of_forall fun i ↦ (r i).property.2.trans hb

/-- Native longitude and height limits follow from a blowdown limit on the upper edge. -/
theorem native_limits_of_blowdown {a : PositiveIndex} {q : NativeHorizontal a}
    {A : Type*} {l : Filter A} {u : A → NativeStrip a}
    (hu : Tendsto (fun i ↦ blowdown (nativeStripInOld a (u i)).val) l
      (𝓝 (q.val, (⟨1, zero_lt_one, le_rfl⟩ : Ioc (0 : ℝ) 1)))) :
    Tendsto (fun i ↦ (nativeStripChart a (u i)).1) l (𝓝 (nativeLongitude a q)) ∧
      Tendsto (fun i ↦ (nativeStripChart a (u i)).2) l atTop := by
  have hx0 := continuous_fst.continuousAt.tendsto.comp hu
  have hx : Tendsto (fun i ↦ (u i).1) l (𝓝 q) := tendsto_subtype_rng.mpr hx0
  have hy : Tendsto (fun i ↦ ((u i).2 : ℝ)) l (𝓝 1) :=
    continuous_subtypeVal.continuousAt.tendsto.comp
      (continuous_snd.continuousAt.tendsto.comp hu)
  exact ⟨(nativeLongitude a).toHomeomorph.continuous.continuousAt.tendsto.comp hx,
    tendsto_nativeHeight hy⟩

/-- Coordinate longitude convergence and height escape recover the original blowdown limit. -/
theorem blowdown_tendsto_of_native_limits {a : PositiveIndex} {q : NativeHorizontal a}
    {A : Type*} {l : Filter A} {u : A → NativeStrip a}
    (hx : Tendsto (fun i ↦ (nativeStripChart a (u i)).1) l (𝓝 (nativeLongitude a q)))
    (hy : Tendsto (fun i ↦ (nativeStripChart a (u i)).2) l atTop) :
    Tendsto (fun i ↦ blowdown (nativeStripInOld a (u i)).val) l
      (𝓝 (q.val, (⟨1, zero_lt_one, le_rfl⟩ : Ioc (0 : ℝ) 1))) := by
  have hx' : Tendsto (fun i ↦ (u i).1) l (𝓝 q) := by
    have h := (nativeLongitude a).toHomeomorph.symm.continuous.continuousAt.tendsto.comp hx
    change Tendsto (fun i ↦ (nativeLongitude a).symm (nativeLongitude a (u i).1)) l
      (𝓝 ((nativeLongitude a).symm (nativeLongitude a q))) at h
    simpa only [OrderIso.symm_apply_apply] using h
  have hy' : Tendsto (fun i ↦ ((u i).2 : ℝ)) l (𝓝 1) := tendsto_height_of_nativeHeight hy
  exact (continuous_subtypeVal.continuousAt.tendsto.comp hx').prodMk_nhds
    (tendsto_subtype_rng.mpr hy')

/-- The original central vertical line in the old stage. -/
def nativeCentralLine (a : PositiveIndex) (r : Ioo (0 : ℝ) 1) : old a.val :=
  nativeStripInOld a (nativeCut a, r)

/-- The central vertical line misses all earlier ladder supports. -/
theorem nativeCentralLine_not_mem_oldBand (G : ClubGuessingStarSequence) (a : LimitStage)
    (r : Ioo (0 : ℝ) 1) (n : ℕ) :
    nativeCentralLine (positiveLimit G a) r ∉ oldBand G a n := by
  intro h
  have hlt : cut a.val < bandMid G a (n + 1) := h.1.2
  have hgt : bandMid G a (n + 1) < cut a.val :=
    (bandMid_lt_ladder_cut G a (n + 1)).trans (strictMono_cut ((G.ladder a).below (n + 2)))
  exact lt_asymm hlt hgt

/-- Every motion fixed off the ladder supports fixes the central incoming line pointwise. -/
theorem fixed_nativeCentralLine (G : ClubGuessingStarSequence) (a : LimitStage)
    {H : old a.val → old a.val} (hfix : EqOn H id (⋃ n, oldBand G a n)ᶜ)
    (r : Ioo (0 : ℝ) 1) :
    H (nativeCentralLine (positiveLimit G a) r) = nativeCentralLine (positiveLimit G a) r := by
  apply hfix
  intro h
  obtain ⟨n, hn⟩ := mem_iUnion.mp h
  exact nativeCentralLine_not_mem_oldBand G a r n hn

end TopologyByExample.GoodManifold
