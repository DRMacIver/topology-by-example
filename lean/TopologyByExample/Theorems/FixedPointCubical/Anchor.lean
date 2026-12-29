/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Below
public import TopologyByExample.Theorems.FixedPointCubical.External
public import TopologyByExample.Theorems.FixedPointCubical.Annulus
public import Mathlib.NumberTheory.Real.Irrational
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An anchored wall misses the inner region

Anchor the wall on a vertical line outside the shell under
consideration. The colour of the anchor is the colour high
above the barrier, opposite to the colour of the inner region.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Seam
open scoped Topology

variable {S V Q T : Set Pt} {σ : Signs} {F : Pt → Bit} {x y a : Pt} {t : ℝ}

variable {I K O : Set Pt} {p : Pt}

theorem fresh_open (ho : IsOpen I) (hn : I.Nonempty) : ∃ a ∈ I, Fresh a := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨r, hr, hs⟩ := Metric.isOpen_iff.mp ho _ hx
  choose a ha h₁ h₂ using fun i ↦
    exists_irrational_btwn (show x i - r < x i + r by linarith)
  refine ⟨a, hs (mem_ball.mpr ((dist_pi_lt_iff hr).mpr fun i ↦ ?_)), ha⟩
  rw [Real.dist_eq, abs_lt]
  constructor <;> linarith [h₁ i, h₂ i]

theorem continuous_height (t : ℝ) : Continuous (fun x : Pt ↦ vertical x t) := by
  rw [continuous_pi_iff]
  intro i
  by_cases hi : i = 2
  · subst i
    simp only [vertical_height]
    exact continuous_const
  simp only [vertical_other _ _ hi]
  exact continuous_apply i

theorem Colour.anchor (hf : Colour S F) (hs : IsCompact S)
    (hp : ∀ x ∈ S, x 0 ≠ p 0) (a : Pt) :
    ∀ᶠ t in atTop, F (vertical a t) = F p := by
  obtain ⟨r, hr⟩ := hs.bddAbove_image (continuous_apply (2 : Axis)).continuousOn
  have hd : Disjoint (range (vertical p)) S := by
    apply disjoint_left.mpr
    rintro _ ⟨u, rfl⟩ hu
    exact hp _ hu (vertical_other p u (by decide))
  filter_upwards [eventually_gt_atTop r] with t ht
  have he : Disjoint (range (fun x : Pt ↦ vertical x t)) S := by
    apply disjoint_left.mpr
    rintro _ ⟨x, rfl⟩ hx
    exact ht.not_ge (hr ⟨_, hx, vertical_height ..⟩)
  exact (hf.constant (isPreconnected_range (continuous_height t)) he
    (mem_range_self p) (mem_range_self a)).trans
    (hf.constant (isPreconnected_range (continuous_vertical p)) hd
      ⟨_, vertical_start p⟩ (mem_range_self t))

theorem Sphere.shield (h : Sphere id S) (ha : Fresh a) (ho : parity id a S ≠ 0)
    (hp : ∀ x ∈ S, x 0 ≠ p 0) (hi : IsPreconnected I) (hx : a ∈ I) (hd : Disjoint I S)
    (ht : IsPreconnected T) (hy : p ∈ T) (hne : Disjoint T S) : Disjoint T I := by
  obtain ⟨F, hf⟩ := h.colour
  obtain ⟨_, he, hv⟩ := ((hf.above h ha).and (hf.anchor h.compact hp a)).exists
  apply disjoint_left.mpr
  intro x hx' hy'
  have hh := (hf.constant hi hd hx hy').symm.trans (hf.constant ht hne hy hx')
  rw [hv, hh] at he
  exact ho (add_left_cancel ((add_zero _).trans he)).symm

theorem Sphere.avoid (h : Sphere id S) (J : Pt ≃ₜ Pt)
    (hg : IsOpen O) (hu : J '' Rim.annulus ⊆ O) (hd : Disjoint I O)
    (hi : IsPreconnected I) (hv : I ∈ 𝓝 (J 0))
    (hp : ∀ x ∈ O, x 0 ≠ p 0) (hk : IsClosed K) (hc : IsPreconnected K)
    (hs : K ⊆ S) (hn : Disjoint K O) (hx : p ∈ K) :
    ∃ Q, Sphere id Q ∧ K ⊆ Q ∧ Q ⊆ S ∪ O ∧ Disjoint Q I := by
  have hw : J 0 ∈ Rim.core J :=
    mem_ball_zero_iff.mpr (by rw [J.symm_apply_apply, norm_zero]; norm_num)
  obtain ⟨a, ⟨hai, haw⟩, ha⟩ := fresh_open
    (isOpen_interior.inter (Rim.open_core J)) ⟨_, mem_interior_iff_mem_nhds.mpr hv, hw⟩
  obtain ⟨R, hr, hh, ht⟩ := Rim.odd_annulus J ha (mem_ball_zero_iff.mp haw)
    hg hu (disjoint_left.mp hd (interior_subset hai))
  obtain ⟨U, hU, he, he', hU'⟩ := hr.barrier id_sheet ha h.orthogonal hg ht
  obtain ⟨Q, hq, hq', hs', hq''⟩ := h.clear id_sheet hU he hg hU' hk hc hs hn
  exact ⟨_, hq, hq', hs', hU.shield ha (he'.trans_ne hh) (fun _ hm ↦ hp _ (hU' hm))
    hi (interior_subset hai) (hd.mono_right hU') hq.connected.isPreconnected (hq' hx) hq''⟩

assert_standard_axioms Sphere.avoid

end TopologyByExample.FixedPointIndex.Cubical
