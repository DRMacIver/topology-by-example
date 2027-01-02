/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainQuasiTwinsOrder
import Mathlib.Tactic.Linarith

/-!
# Compactness, coherence and directed suprema for tagged products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology Set Filter TopologicalSpace

namespace TopologyByExample.QuasiTwins

variable {A : Set Label}

private theorem eventually_constant {X Y : Type*} [Finite Y] (u : Ultrafilter X) (g : X → Y) :
    ∃ y, ∀ᶠ x in (u : Filter X), g x = y := by
  obtain ⟨y, hy⟩ := (u.map g).eq_pure_of_finite
  refine ⟨y, ?_⟩
  have : {y} ∈ u.map g := hy.symm ▸ (show {y} ∈ (pure y : Ultrafilter Y) from rfl)
  exact Ultrafilter.mem_map.mp this

private structure Limit (u : Ultrafilter (Space A)) (x : Space A) : Prop where
  param : Tendsto Space.t (u : Filter (Space A)) (𝓝 x.t)
  letters : ∀ i, ∀ᶠ y in (u : Filter (Space A)), y.T i = x.T i
  tags : ∀ p, p ∈ x.R ↔ ∀ᶠ y in (u : Filter (Space A)), p ∈ y.R

private theorem exists_limit (u : Ultrafilter (Space A)) {r : ℝ} (hr : r < 1)
    (hb : ∀ᶠ x in (u : Filter (Space A)), x.t ≤ r) :
    ∃ x, Limit u x := by
  obtain ⟨t, ht, hu⟩ := isCompact_Icc.ultrafilter_le_nhds (s := Icc (0 : ℝ) r)
    (u.map Space.t) (le_principal_iff.mpr (show ∀ᶠ x in (u : Filter (Space A)), x.t ∈ Icc 0 r
      from hb.mono fun x hx ↦ ⟨x.low, hx⟩))
  rw [Ultrafilter.coe_map] at hu
  have hc : Tendsto Space.t (u : Filter (Space A)) (𝓝 t) := hu
  choose T hT using fun i ↦ eventually_constant u (fun y ↦ y.T i)
  let R := {p : A × Bool | ∀ᶠ y in (u : Filter (Space A)), p ∈ y.R}
  have hne (i) : (T i).Nonempty := by
    obtain ⟨y, hy⟩ := (hT i).exists
    exact hy ▸ y.nonempty i
  have hbound (i) : (T i).card ≤ cap i t := by
    let k := ⌊(i + 1 : ℝ) * t⌋₊
    have hlim : Tendsto (fun y : Space A ↦ (i + 1 : ℝ) * y.t) (u : Filter (Space A))
        (𝓝 ((i + 1 : ℝ) * t)) := tendsto_const_nhds.mul hc
    have hlt : (i + 1 : ℝ) * t < (k : ℝ) + 1 := Nat.lt_floor_add_one _
    obtain ⟨y, hy, hlt'⟩ := ((hT i).and (hlim.eventually (gt_mem_nhds hlt))).exists
    have he : ⌊(i + 1 : ℝ) * y.t⌋₊ ≤ k := by
      apply Nat.le_of_lt_succ
      rw [Nat.floor_lt (mul_nonneg (by positivity) y.low), Nat.cast_succ]
      exact hlt'
    rw [← hy]
    exact (y.bound i).trans (Nat.pow_le_pow_right (by omega) he)
  have hfits (p) (hp : p ∈ R) (i) : p.1.val i ∈ T i := by
    obtain ⟨y, hy, hp'⟩ := ((hT i).and hp).exists
    exact hy ▸ y.fits p hp' i
  choose col hcol using fun y : Space A ↦ y.mono
  obtain ⟨c, hcolor⟩ := eventually_constant u col
  have hm (p) (hp : p ∈ R) : p.2 = c := by
    obtain ⟨y, hy, hp'⟩ := (hcolor.and hp).exists
    exact (hcol y p hp').trans hy
  exact ⟨⟨t, T, R, ht.1, ht.2.trans_lt hr, hne, hbound, hfits, c, hm⟩, hc, hT, fun _ ↦ Iff.rfl⟩

private theorem Limit.converges {u : Ultrafilter (Space A)} {x : Space A} (h : Limit u x) :
    (u : Filter (Space A)) ≤ 𝓝 x := by
  intro U hu
  obtain ⟨r, n, F, hr, hf, hs⟩ := basic hu
  have hT : ∀ᶠ y in (u : Filter (Space A)), ∀ i < n, y.T i = x.T i :=
    (finite_Iio n).eventually_all.mpr fun i _ ↦ h.letters i
  have hR : ∀ᶠ y in (u : Filter (Space A)), ∀ p ∈ F, p ∉ y.R :=
    F.finite_toSet.eventually_all.mpr fun p hp ↦ Ultrafilter.compl_mem_iff_notMem.mpr
      (fun hm ↦ hf p hp ((h.tags p).mpr hm))
  filter_upwards [h.param.eventually (gt_mem_nhds hr), hT, hR] with y hy ht he
  exact hs ⟨hy, fun i hi ↦ (ht i hi).subset, he⟩

private theorem Limit.greatest {u : Ultrafilter (Space A)} {x y : Space A} (h : Limit u x)
    (hy : (u : Filter (Space A)) ≤ 𝓝 y) : SpecLE y x := by
  refine spec.mpr ⟨le_of_not_gt fun ht ↦ ?_, fun i ↦ ?_, fun p hp ↦ ?_⟩
  · obtain ⟨r, hr, hr'⟩ := exists_between ht
    obtain ⟨z, hz, hz'⟩ :=
      ((h.param.eventually (le_mem_nhds hr')).and (hy ((isOpen_lt r).mem_nhds hr))).exists
    exact (show z.t < r from hz').not_ge hz
  · obtain ⟨z, hz, hz'⟩ := ((h.letters i).and
      (hy ((isOpen_coord i (y.T i)).mem_nhds (Finset.Subset.refl _)))).exists
    exact hz ▸ (show z.T i ⊆ y.T i from hz')
  · by_contra hn
    obtain ⟨z, hz, hz'⟩ := (((h.tags p).mp hp).and (hy ((isOpen_omit p).mem_nhds hn))).exists
    exact hz' hz

/-- Every ultrafilter bounded away from the parameter value one has a
greatest limit in the specialisation order. -/
theorem greatest_limit (u : Ultrafilter (Space A)) {r : ℝ} (hr : r < 1)
    (hb : ∀ᶠ x in (u : Filter (Space A)), x.t ≤ r) :
    ∃ z : Space A, (u : Filter (Space A)) ≤ 𝓝 z ∧
      ∀ y, (u : Filter (Space A)) ≤ 𝓝 y → SpecLE y z := by
  obtain ⟨z, hz⟩ := exists_limit u hr hb
  exact ⟨z, hz.converges, fun _ ↦ hz.greatest⟩

private def box (x : Space A) (r : ℝ) (n : ℕ) (F : Finset (A × Bool)) : Set (Space A) :=
  {y | y.t ≤ r ∧ (∀ i < n, y.T i ⊆ x.T i) ∧ ∀ p ∈ F, p ∉ y.R}

private theorem compact_box (x : Space A) {r : ℝ} (hr : r < 1) (n : ℕ) (F : Finset (A × Bool)) :
    IsCompact (box x r n F) := by
  refine isCompact_iff_ultrafilter_le_nhds.mpr fun u hu ↦ ?_
  have he : ∀ᶠ y in (u : Filter (Space A)), y ∈ box x r n F := le_principal_iff.mp hu
  have hb := he.mono fun _ h ↦ h.1
  obtain ⟨y, hy⟩ := exists_limit u hr hb
  refine ⟨y, ⟨isClosed_Iic.mem_of_tendsto hy.param hb, fun i hi ↦ ?_, fun p hp h ↦ ?_⟩,
    hy.converges⟩
  · obtain ⟨z, hz, hz'⟩ := ((hy.letters i).and he).exists
    exact hz ▸ hz'.2.1 i hi
  · obtain ⟨z, hz, hz'⟩ := (((hy.tags p).mp h).and he).exists
    exact hz'.2.2 p hp hz

/-- Each level including all smaller parameter values is compact. -/
theorem compact_level {r : ℝ} (hr : r < 1) :
    IsCompact {x : Space A | x.t ≤ r} := by
  refine isCompact_iff_ultrafilter_le_nhds.mpr fun u hu ↦ ?_
  have hb : ∀ᶠ x in (u : Filter (Space A)), x.t ≤ r := le_principal_iff.mp hu
  obtain ⟨y, hy⟩ := exists_limit u hr hb
  exact ⟨y, isClosed_Iic.mem_of_tendsto hy.param hb, hy.converges⟩

/-- Compact neighbourhoods are obtained by closing the parameter interval. -/
theorem locallyCompactSpace : LocallyCompactSpace (Space A) where
  local_compact_nhds x U hu := by
    obtain ⟨r, n, F, hr, hf, hs⟩ := basic hu
    obtain ⟨s, hx, ht⟩ := exists_between (lt_min hr x.high)
    have hn := (isOpen_N x s n F).mem_nhds (show x ∈ N x s n F from
      ⟨hx, fun _ _ ↦ Finset.Subset.refl _, hf⟩)
    exact ⟨box x s n F, mem_of_superset hn (fun _ h ↦ ⟨h.1.le, h.2⟩),
      fun _ h ↦ hs ⟨h.1.trans_lt (lt_min_iff.mp ht).1, h.2⟩,
      compact_box x (lt_min_iff.mp ht).2 n F⟩

/-- The greatest limit belongs to both compact saturated sets. -/
theorem coherent : CoherentSpace (Space A) where
  isCompact_inter K L hk sk hl sl := by
    refine isCompact_iff_ultrafilter_le_nhds.mpr fun u hu ↦ ?_
    obtain ⟨x, hx, hux⟩ :=
      hk.ultrafilter_le_nhds u (hu.trans (principal_mono.mpr inter_subset_left))
    obtain ⟨y, hy, huy⟩ :=
      hl.ultrafilter_le_nhds u (hu.trans (principal_mono.mpr inter_subset_right))
    obtain ⟨r, hr, hr'⟩ := exists_between x.high
    have he : ∀ᶠ z in (u : Filter (Space A)), z.t < r := hux ((isOpen_lt r).mem_nhds hr)
    obtain ⟨z, hz, hg⟩ := greatest_limit u hr' (he.mono fun _ h ↦ h.le)
    exact ⟨z, ⟨isSaturated_iff_forall_specLE.mp sk _ hx _ (hg x hux),
      isSaturated_iff_forall_specLE.mp sl _ hy _ (hg y huy)⟩, hz⟩

private theorem tail_ultrafilter {D : Set (Space A)} (hne : D.Nonempty)
    (hd : DirectedOn SpecLE D) :
    ∃ u : Ultrafilter (Space A), D ∈ u ∧ ∀ x ∈ D, (u : Filter (Space A)) ≤ 𝓝 x := by
  let f : Filter (Space A) := {
    sets := {S | ∃ x ∈ D, ∀ y ∈ D, SpecLE x y → y ∈ S}
    univ_sets := ⟨hne.some, hne.some_mem, fun _ _ _ ↦ trivial⟩
    sets_of_superset := by
      rintro _ _ ⟨x, hx, hh⟩ hs
      exact ⟨x, hx, fun y hy h ↦ hs (hh y hy h)⟩
    inter_sets := by
      rintro _ _ ⟨x, hx, h⟩ ⟨y, hy, h'⟩
      obtain ⟨z, hz, hxz, hyz⟩ := hd _ hx _ hy
      exact ⟨z, hz, fun w hw hzw ↦ ⟨h w hw (hxz.trans hzw), h' w hw (hyz.trans hzw)⟩⟩
  }
  have : f.NeBot := by
    refine neBot_iff.mpr ?_
    rintro he
    have hh : ∅ ∈ f := he.symm ▸ (show (∅ : Set (Space A)) ∈ (⊥ : Filter _) from mem_bot)
    obtain ⟨x, hx, h⟩ := hh
    exact h x hx (specLE_refl _)
  refine ⟨Ultrafilter.of f, Ultrafilter.of_le f ⟨hne.some, hne.some_mem,
    fun y hy _ ↦ hy⟩, fun x hx ↦ (Ultrafilter.of_le f).trans ?_⟩
  intro O ho
  obtain ⟨U, hu, hv, hm⟩ := mem_nhds_iff.mp ho
  exact ⟨x, hx, fun y _ hxy ↦ hu (specLE_iff_forall_isOpen.mp hxy U hv hm)⟩

/-- A cofinal ultrafilter converges to each member of the directed set.
Its greatest limit is the required supremum. -/
theorem dSpace : DSpace (Space A) where
  t0 := t0Space
  exists_lub_and_mem_closure D hne hd := by
    obtain ⟨u, hu, hv⟩ := tail_ultrafilter hne hd
    obtain ⟨x, hx⟩ := hne
    obtain ⟨r, hr, hr'⟩ := exists_between x.high
    have he : ∀ᶠ z in (u : Filter (Space A)), z.t < r := hv x hx ((isOpen_lt r).mem_nhds hr)
    obtain ⟨z, hz, hg⟩ := greatest_limit u hr' (he.mono fun _ h ↦ h.le)
    have hc : z ∈ closure D := mem_closure_iff_nhds.mpr fun _ h ↦
      Filter.nonempty_of_mem (inter_mem (hz h) hu)
    exact ⟨z, ⟨fun y hy ↦ hg y (hv y hy), fun _ h ↦
      closure_minimal (fun y hy ↦ h y hy) isClosed_closure hc⟩, hc⟩

end TopologyByExample.QuasiTwins
