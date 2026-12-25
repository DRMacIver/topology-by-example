/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ExplicitCells
import all TopologyByExample.OpenProblems.Resolved.TreeCharts
import all TopologyByExample.OpenProblems.Resolved.FanCover
import all TopologyByExample.Theorems.DendriteContraction
import all TopologyByExample.Theorems.TinyBundle053
import all TopologyByExample.Theorems.TinyBundle056
import Mathlib.Tactic

/-!
# Generic points of dendrites

Every nonempty open subset of a nondegenerate dendrite contains inner points of arcs which are not
vertices of simple triods and which avoid a given countable set (`exists_generic`): the
vertices of simple triods in an arc are the images under the retraction to the arc of disjoint
nonempty open sets, and hence there are only countably many.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval
open TopologyByExample.DendriteTheory

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X : Type} [TopologicalSpace X] {m : ℕ}

/-- Three points can not be separated by two directions of an arc. -/
theorem exists_offside (hX : DendriteSpace X) {a b : X} (p : Path a b)
    (hp : Function.Injective p) {t : I} (hv : IsVertex (p t)) :
    ∃ e, e ∉ range p ∧ IsGate (range p) e (p t) := by
  have := hX.1
  have := hX.2.1
  have hn := hX.2.2.2.2
  have := TreeMaps.injPath hX
  have := TreeMaps.locPath hX
  let := metrizableSpaceMetric X
  obtain ⟨R, hR, hvR, hRs, hR3⟩ := exists_spread_of_isVertex hv
  by_contra hcon
  push Not at hcon
  have hLc : IsClosed (range p) := (isCompact_range p.continuous).isClosed
  have hLp : IsPreconnected (range p) := isPreconnected_range p.continuous
  have hLn : (range p).Nonempty := range_nonempty _
  have h1 : ∀ e ∈ R, ∃ s, s ≠ t ∧ p s ∈ arcHull (p t) e := by
    intro e he
    have h2 := gateMap_isGate hLc hLn e
    obtain ⟨s, hs⟩ := h2.1
    refine ⟨s, fun hst ↦ ?_, ?_⟩
    · rw [hst] at hs
      rw [← hs] at h2
      by_cases h3 : e ∈ range p
      · have h4 : e = p t := (isGate_self h3).unique hn hLp h2
        exact hvR (h4 ▸ he)
      · exact hcon e h3 h2
    · rw [hs, arcHull_comm]
      exact gateMap_mem_arcHull hn hLc hLn hLp e (mem_range_self t)
  choose! s hst hs using h1
  -- two points on the same side
  have h3 : ∀ e ∈ R, ∀ e' ∈ R, e ≠ e' → ¬ (s e < t ↔ s e' < t) := by
    intro e he e' he' hee h
    have key : ∀ e ∈ R, ∀ e' ∈ R, e ≠ e' → p (s e) ∈ arcHull (p t) (p (s e')) → False := by
      intro e he e' he' hee h4
      have h5 : p (s e) ∈ arcHull (p t) e ∩ arcHull (p t) e' :=
        ⟨hs e he, arcHull_subset_arcHull hn (left_mem_arcHull _ _) (hs e' he') h4⟩
      rw [hRs e he e' he' hee] at h5
      exact hst e he (hp h5)
    have hmid : ∀ u v w : I, u ≤ v → v ≤ w → p v ∈ arcHull (p u) (p w) := by
      intro u v w huv hvw
      have h5 := arcHull_prefix_of_injective_path hn p hp w
      have h6 := arcHull_prefix_of_injective_path hn p hp u
      have h7 : p v ∈ arcHull a (p w) := by
        rw [h5]
        exact ⟨v, ⟨bot_le, hvw⟩, rfl⟩
      rcases arcHull_triangle_subset hn a (p u) (p w) h7 with h8 | h8
      · rw [h6] at h8
        obtain ⟨v', hv', h9⟩ := h8
        have h10 : v = u := le_antisymm (hp h9 ▸ hv'.2) huv
        rw [h10]
        exact left_mem_arcHull _ _
      · exact h8
    have hside : (s e < t ∧ s e' < t) ∨ (t < s e ∧ t < s e') := by
      by_cases h4 : s e < t
      · exact Or.inl ⟨h4, h.1 h4⟩
      · exact Or.inr ⟨lt_of_le_of_ne (not_lt.1 h4) (hst e he).symm,
          lt_of_le_of_ne (not_lt.1 fun h5 ↦ h4 (h.2 h5)) (hst e' he').symm⟩
    rcases hside with ⟨h4, h5⟩ | ⟨h4, h5⟩ <;> rcases le_total (s e) (s e') with h6 | h6
    · exact key e' he' e he hee.symm (arcHull_comm (p (s e)) (p t) ▸ hmid _ _ _ h6 h5.le)
    · exact key e he e' he' hee (arcHull_comm (p (s e')) (p t) ▸ hmid _ _ _ h6 h4.le)
    · exact key e he e' he' hee (hmid _ _ _ h4.le h6)
    · exact key e' he' e he hee.symm (hmid _ _ _ h5.le h6)
  obtain ⟨x, y, z, hxy, hxz, hyz, rfl⟩ := ncard_eq_three.1 hR3
  have hx : x ∈ ({x, y, z} : Set X) := by simp
  have hy : y ∈ ({x, y, z} : Set X) := by simp
  have hz : z ∈ ({x, y, z} : Set X) := by simp
  have h4 := h3 x hx y hy hxy
  have h5 := h3 x hx z hz hxz
  have h6 := h3 y hy z hz hyz
  tauto

/-- There are only countably many vertices of simple triods in an arc. -/
theorem countable_vertices (hX : DendriteSpace X) {a b : X} (p : Path a b)
    (hp : Function.Injective p) : {t | IsVertex (p t)}.Countable := by
  have := hX.1
  have := hX.2.1
  have := hX.2.2.2.1
  have hn := hX.2.2.2.2
  have := TreeMaps.injPath hX
  have := TreeMaps.locPath hX
  let := metrizableSpaceMetric X
  let W : I → Set X := fun t ↦ {x | x ∉ range p ∧ IsGate (range p) x (p t)}
  have hLc : IsClosed (range p) := (isCompact_range p.continuous).isClosed
  have hLp : IsPreconnected (range p) := isPreconnected_range p.continuous
  refine PairwiseDisjoint.countable_of_isOpen (s := W) (fun t _ t' _ htt ↦ ?_) (fun t _ ↦ ?_)
    fun t ht ↦ ?_
  · refine disjoint_left.2 fun x hx hx' ↦ htt (hp (hx.2.unique hn hLp hx'.2))
  · refine isOpen_iff_mem_nhds.2 fun x hx ↦ ?_
    obtain ⟨V, hVL, hVo, hxV, hVc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 inferInstance x (range p)ᶜ
        (hLc.isOpen_compl.mem_nhds hx.1)
    filter_upwards [hVo.mem_nhds hxV] with y hy
    refine ⟨hVL hy, hx.2.1, Subset.antisymm ?_
      (singleton_subset_iff.2 ⟨right_mem_arcHull _ _, hx.2.1⟩)⟩
    rintro c ⟨hc, hcL⟩
    rcases arcHull_triangle_subset hn y x (p t) hc with h | h
    · exact absurd hcL (hVL (arcHull_subset hVc.isPreconnected hy hxV h))
    · rw [← hx.2.2]
      exact ⟨h, hcL⟩
  · obtain ⟨e, he, he'⟩ := exists_offside hX p hp ht
    exact ⟨e, he, he'⟩

/-- An arc through each interior point of a path. -/
theorem exists_isArcAt [T2Space X] {a b : X} (p : Path a b) (hp : Function.Injective p) {t : I}
    (h0 : 0 < t) (h1 : t < 1) : ∃ J : ℝ → X, IsArcAt J (p t) := by
  have h0' : (0 : ℝ) < t := h0
  have h1' : (t : ℝ) < 1 := h1
  let δ : ℝ := min t (1 - t)
  have hδ : 0 < δ := lt_min h0' (sub_pos.2 h1')
  let s : ℝ → ℝ := fun r ↦ δ * (r / (1 + |r|))
  have hs : Continuous s := continuous_const.mul (continuous_id.div (by fun_prop)
    fun r ↦ by positivity)
  have hsδ : ∀ r, |s r| < δ := fun r ↦ by
    have h2 : |r / (1 + |r|)| < 1 := by
      rw [abs_div, abs_of_pos (by positivity : 0 < 1 + |r|), div_lt_one (by positivity)]
      linarith
    rw [abs_mul, abs_of_pos hδ]
    nlinarith
  have hsi : Function.Injective s := fun r r' h ↦ by
    have h2 := mul_left_cancel₀ hδ.ne' h
    have h3 := congrArg abs h2
    have hr : 0 < 1 + |r| := by positivity
    have hr' : 0 < 1 + |r'| := by positivity
    rw [abs_div, abs_div, abs_of_pos hr, abs_of_pos hr', div_eq_div_iff hr.ne' hr'.ne'] at h3
    have h4 : |r| = |r'| := by linarith
    rw [h4] at h2
    exact (div_left_inj₀ hr'.ne').1 h2
  have hmem : ∀ r, (t : ℝ) + s r ∈ Icc (0 : ℝ) 1 := fun r ↦ by
    have h2 := abs_lt.1 (hsδ r)
    have h3 : δ ≤ t := min_le_left _ _
    have h4 : δ ≤ 1 - t := min_le_right _ _
    constructor <;> linarith
  let J : ℝ → X := fun r ↦ p ⟨t + s r, hmem r⟩
  have hJ : Continuous J := p.continuous.comp ((continuous_const.add hs).subtype_mk _)
  have hJi : Function.Injective J := fun r r' h ↦
    hsi (add_left_cancel (congrArg Subtype.val (hp h)))
  have hs0 : s 0 = 0 := by simp [s]
  refine ⟨J, hJ, hJi, ?_, fun ε hε ↦ ?_⟩
  · change p _ = p t
    congr 1
    ext
    change (t : ℝ) + s 0 = t
    rw [hs0, add_zero]
  · let η : ℝ := δ * (ε / (1 + ε))
    have hη : 0 < η := by positivity
    have h2 : IsClosed (p '' {u : I | η ≤ |(u : ℝ) - t|}) :=
      ((isClosed_le continuous_const (by fun_prop)).isCompact.image p.continuous).isClosed
    have h3 : p t ∉ p '' {u : I | η ≤ |(u : ℝ) - t|} := by
      rintro ⟨u, hu, hut⟩
      rw [hp hut, mem_ofPred_eq, sub_self, abs_zero] at hu
      linarith
    filter_upwards [h2.isOpen_compl.mem_nhds h3] with x hx r hr
    by_contra h4
    refine hx ⟨_, ?_, hr⟩
    change η ≤ |(t : ℝ) + s r - t|
    rw [add_sub_cancel_left, abs_mul, abs_of_pos hδ, abs_div,
      abs_of_pos (by positivity : 0 < 1 + |r|)]
    refine mul_le_mul_of_nonneg_left ?_ hδ.le
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [not_lt.1 h4]

/-- Generic points of dendrites are dense. -/
public theorem exists_generic (hX : DendriteSpace X) [Nontrivial X] {U : Set X} (hU : IsOpen U)
    (hne : U.Nonempty) {s : Set X} (hs : s.Countable) :
    ∃ x ∈ U, x ∉ s ∧ ¬ IsVertex x ∧ ∃ J : ℝ → X, IsArcAt J x := by
  have := hX.1
  have := hX.2.1
  have := hX.2.2.1
  have := TreeMaps.injPath hX
  have := TreeMaps.locPath hX
  obtain ⟨x, hx⟩ := hne
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hy.symm
  have h1 : p ⁻¹' U ∈ 𝓝 (0 : I) := p.continuous.continuousAt.preimage_mem_nhds
    (hU.mem_nhds (by rwa [p.source]))
  obtain ⟨r, hr, hrU⟩ := Metric.mem_nhds_iff.1 h1
  have h2 : ¬ {t : I | 0 < t ∧ (t : ℝ) < min r 1}.Countable := by
    intro h3
    have h4 := h3.image ((↑) : I → ℝ)
    have h5 : ((↑) : I → ℝ) '' {t : I | 0 < t ∧ (t : ℝ) < min r 1} = Ioo 0 (min r 1) := by
      ext t
      constructor
      · rintro ⟨t, ⟨h6, h7⟩, rfl⟩
        exact ⟨h6, h7⟩
      · rintro ⟨h6, h7⟩
        exact ⟨⟨t, h6.le, h7.le.trans (min_le_right _ _)⟩, ⟨h6, h7⟩, rfl⟩
    rw [h5] at h4
    exact (Cardinal.Real.Ioo_countable_iff.1 h4).not_gt (lt_min hr one_pos)
  have h3 : (p ⁻¹' s).Countable := hs.preimage hp
  obtain ⟨t, ⟨ht0, ht1⟩, ht⟩ := not_subset.1 fun h ↦
    h2 (((countable_vertices hX p hp).union h3).mono h)
  rw [mem_union, not_or] at ht
  refine ⟨p t, hrU ?_, ht.2, ht.1, exists_isArcAt p hp ht0
    (show (t : ℝ) < 1 from ht1.trans_le (min_le_right _ _))⟩
  rw [Metric.mem_ball, Subtype.dist_eq, Icc.coe_zero, dist_zero_right, Real.norm_eq_abs,
    abs_of_nonneg t.property.1]
  exact ht1.trans_le (min_le_left _ _)

/-- Arcs through different points can be shrunk to disjoint arcs. -/
public theorem exists_isArcSystem [T2Space X] {x : Fin m → X} (hxi : Function.Injective x)
    (h : ∀ j, ∃ J : ℝ → X, IsArcAt J (x j)) : ∃ J : Fin m → ℝ → X, IsArcSystem J x := by
  choose J hJ using h
  obtain ⟨O, hO, hOd⟩ := (finite_range x).t2_separation
  have h1 : ∀ j, ∃ δ > 0, ∀ t, |t| < δ → J j t ∈ O (x j) := fun j ↦ by
    have h2 : J j ⁻¹' O (x j) ∈ 𝓝 0 := (hJ j).continuous.continuousAt.preimage_mem_nhds
      ((hO (x j)).2.mem_nhds (by rw [(hJ j).zero]; exact (hO (x j)).1))
    obtain ⟨δ, hδ, h3⟩ := Metric.mem_nhds_iff.1 h2
    exact ⟨δ, hδ, fun t ht ↦ h3 (by rwa [mem_ball_zero_iff, Real.norm_eq_abs])⟩
  choose δ hδ hδO using h1
  let s : Fin m → ℝ → ℝ := fun j r ↦ δ j * (r / (1 + |r|))
  have hs : ∀ j, Continuous (s j) := fun j ↦ continuous_const.mul (continuous_id.div (by fun_prop)
    fun r ↦ by positivity)
  have habs : ∀ j r, |s j r| = δ j * (|r| / (1 + |r|)) := fun j r ↦ by
    rw [abs_mul, abs_of_pos (hδ j), abs_div, abs_of_pos (by positivity : 0 < 1 + |r|)]
  have hsδ : ∀ j r, |s j r| < δ j := fun j r ↦ by
    have h2 : |r| / (1 + |r|) < 1 := by
      rw [div_lt_one (by positivity)]
      linarith
    rw [habs]
    nlinarith [hδ j]
  have hsi : ∀ j, Function.Injective (s j) := fun j r r' h ↦ by
    have h2 := mul_left_cancel₀ (hδ j).ne' h
    have h3 := congrArg abs h2
    have hr : 0 < 1 + |r| := by positivity
    have hr' : 0 < 1 + |r'| := by positivity
    rw [abs_div, abs_div, abs_of_pos hr, abs_of_pos hr', div_eq_div_iff hr.ne' hr'.ne'] at h3
    have h4 : |r| = |r'| := by linarith
    rw [h4] at h2
    exact (div_left_inj₀ hr'.ne').1 h2
  refine ⟨fun j r ↦ J j (s j r), fun j ↦ ⟨(hJ j).continuous.comp (hs j),
    (hJ j).inj.comp (hsi j), ?_, fun ε hε ↦ ?_⟩, fun j ↦ O (x j), fun j ↦ (hO _).2,
    fun j t ↦ hδO j _ (hsδ j t), fun i j hij ↦ hOd (mem_range_self i) (mem_range_self j)
      (hxi.ne hij)⟩
  · have hs0 : s j 0 = 0 := by simp [s]
    rw [hs0, (hJ j).zero]
  · have hη : 0 < δ j * (ε / (1 + ε)) := mul_pos (hδ j) (by positivity)
    filter_upwards [(hJ j).near _ hη] with y hy r hr
    have h2 := hy _ hr
    rw [habs] at h2
    have h3 := lt_of_mul_lt_mul_left h2 (hδ j).le
    rw [div_lt_div_iff₀ (by positivity) (by positivity)] at h3
    nlinarith

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
