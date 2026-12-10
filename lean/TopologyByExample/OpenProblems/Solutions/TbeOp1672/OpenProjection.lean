/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.MetricSpace.Pseudo.Pi

/-!
# Openness of projection from a union of panels

A panel has product coordinates over a closed interval of heights. Panels in adjacent
intervals cover both sides of their common height. At height zero openness follows
from uniform control of the horizontal displacement of panels in the tail.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Filter Topology
local notation "I" => unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1672

private lemma choose_slab {a : ℕ → I} (ha0 : a 0 = 1) (halim : Tendsto a atTop (𝓝 0))
    {t : I} (ht : 0 < t) : ∃ n, a (n + 1) < t ∧ t ≤ a n := by
  classical
  have he : ∃ k, a k < t := (halim.eventually (Iio_mem_nhds ht)).exists
  have hh := Nat.find_spec he
  generalize hn : Nat.find he = k at hh
  cases k with
  | zero => exact (not_lt_of_ge (show t ≤ 1 from le_top) (ha0 ▸ hh)).elim
  | succ n =>
    refine ⟨n, hh, le_of_not_gt ?_⟩
    exact Nat.find_min he (hn ▸ Nat.lt_succ_self n)

private lemma open_at_positive {a : ℕ → I} (ha0 : a 0 = 1) (ha : StrictAnti a)
    (halim : Tendsto a atTop (𝓝 0)) {t : I} (ht : 0 < t) {U : Set I}
    (hu : ∀ n, t ∈ Icc (a (n + 1)) (a n) → U ∈ 𝓝[Icc (a (n + 1)) (a n)] t) :
    U ∈ 𝓝 t := by
  obtain ⟨n, hl, hr⟩ := choose_slab ha0 halim ht
  have h := hu n ⟨hl.le, hr⟩
  rcases hr.lt_or_eq with hr | rfl
  · rwa [nhdsWithin_eq_nhds.mpr (Icc_mem_nhds hl hr)] at h
  · cases n with
    | zero =>
      have hnb : Icc (a (0 + 1)) (a 0) ∈ 𝓝 (a 0) :=
        mem_of_superset (Ioi_mem_nhds hl) fun s hs => ⟨hs.le, ha0.symm ▸ le_top⟩
      rwa [nhdsWithin_eq_nhds.mpr hnb] at h
    | succ n =>
      have hr := ha (Nat.lt_succ_self n)
      have h' := hu n ⟨le_rfl, hr.le⟩
      let S := Icc (a (n + 1 + 1)) (a (n + 1)) ∪ Icc (a (n + 1)) (a n)
      have hs : S ∈ 𝓝 (a (n + 1)) := by
        apply mem_of_superset (Icc_mem_nhds hl hr)
        intro s hp
        rcases le_total s (a (n + 1)) with hs | hs
        · exact Or.inl ⟨hp.1, hs⟩
        · exact Or.inr ⟨hs, hp.2⟩
      have hm : U ∈ 𝓝[S] (a (n + 1)) := by
        rw [show S = _ ∪ _ from rfl, nhdsWithin_union]
        exact ⟨h, h'⟩
      rwa [nhdsWithin_eq_nhds.mpr hs] at hm

/-- The height projection is open for continuous rectangular panels over descending slabs,
provided each slab covers the fiber at both of its ends and angular motion tends uniformly
to zero at the bottom. -/
theorem isOpenMap_panel_projection {A : Type*} [PseudoMetricSpace A] {ι : ℕ → Type*}
    (X : Set (I × A)) (a : ℕ → I) (ha0 : a 0 = 1) (ha : StrictAnti a)
    (halim : Tendsto a atTop (𝓝 0)) (e : ∀ n, I ≃ₜ Icc (a (n + 1)) (a n))
    (point : ∀ n, ι n → I × I → I × A) (hcont : ∀ n i, Continuous (point n i))
    (hheight : ∀ n i q, (point n i q).1 = (e n q.1).val)
    (hX : ∀ n i q, point n i q ∈ X)
    (hslab : ∀ n (p : X), p.val.1 ∈ Icc (a (n + 1)) (a n) → ∃ i q, point n i q = p.val)
    (hseam : ∀ n θ, ∃ i z, (point n i (0, z)).2 = θ)
    (hsmall : ∀ ε > 0, ∀ᶠ n in atTop, ∀ i (q : I × I),
      dist (point n i q).2 (point n i (0, q.2)).2 < ε) :
    IsOpenMap (fun p : X => p.val.1) := by
  let f (p : X) := p.val.1
  intro U hU
  apply isOpen_iff_mem_nhds.mpr
  rintro _ ⟨x, hx, rfl⟩
  change f '' U ∈ 𝓝 (f x)
  by_cases h0 : f x = 0
  · obtain ⟨ε, hε, hB⟩ := Metric.isOpen_iff.mp hU x hx
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hsmall ε hε)
    have hpos : 0 < a N := lt_of_le_of_lt bot_le (ha (Nat.lt_succ_self N))
    rw [h0]
    apply mem_of_superset (inter_mem (Iio_mem_nhds hpos) (Metric.ball_mem_nhds 0 hε))
    intro t ht
    rcases eq_or_lt_of_le (show 0 ≤ t from bot_le) with h | h
    · exact ⟨x, hx, h0.trans h⟩
    obtain ⟨n, hl, hr⟩ := choose_slab ha0 halim h
    have hn : N ≤ n := by
      by_contra! hlt
      exact (ha.antitone (Nat.succ_le_of_lt hlt)).not_gt (hl.trans ht.1)
    obtain ⟨i, z, hz⟩ := hseam n x.val.2
    let s : Icc (a (n + 1)) (a n) := ⟨t, hl.le, hr⟩
    let v := (e n).symm s
    let y : X := ⟨point n i (v, z), hX ..⟩
    have hy : f y = t := (hheight ..).trans (congrArg Subtype.val ((e n).apply_symm_apply s))
    refine ⟨y, hB ?_, hy⟩
    change max (dist (f y) (f x)) (dist (point n i (v, z)).2 x.val.2) < ε
    rw [hy, h0, ← hz]
    exact max_lt ht.2 (hN n hn i (v, z))
  · apply open_at_positive ha0 ha halim (lt_of_le_of_ne bot_le (Ne.symm h0))
    intro n ht
    obtain ⟨i, q, hq⟩ := hslab n x ht
    let s : Icc (a (n + 1)) (a n) := ⟨f x, ht⟩
    let g (r : Icc (a (n + 1)) (a n)) : X :=
      ⟨point n i ((e n).symm r, q.2), hX ..⟩
    have hg : Continuous g := ((hcont n i).comp
      ((e n).symm.continuous.prodMk continuous_const)).subtype_mk _
    have hfg (r) : f (g r) = r.val :=
      (hheight ..).trans (congrArg Subtype.val ((e n).apply_symm_apply r))
    have hq₁ : e n q.1 = s := Subtype.ext ((hheight ..).symm.trans (congrArg Prod.fst hq))
    have hgx : g s = x := by
      apply Subtype.ext
      change point n i ((e n).symm s, q.2) = x.val
      rw [← hq₁, (e n).symm_apply_apply]
      exact hq
    rw [nhdsWithin_eq_map_subtypeVal ht]
    change Subtype.val ⁻¹' (f '' U) ∈ 𝓝 s
    have hr : g ⁻¹' U ∈ 𝓝 s := hg.continuousAt (hU.mem_nhds (hgx.symm ▸ hx))
    apply mem_of_superset hr
    exact fun r hr => ⟨g r, hr, hfg r⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1672
