/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeightedSubsetConeInsertion
public import TopologyByExample.Theorems.UnstablePoint
import Mathlib.Analysis.LocallyConvex.WithSeminorms
import Mathlib.Tactic.Linarith

/-!
# Stability on the spine of the weighted subset cone

Over a totally path disconnected space, paths below the apex keep
their support fixed. Adding a short interval below the basepoint
therefore makes the whole interior of the spine stable under small
continuous perturbations. Without the added interval the same argument
still proves stability under small homotopies.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Metric
open scoped unitInterval

namespace TopologyByExample.WeightedSubsetCone

open WeightedSets UnstablePoint

variable {X : Type*} [MetricSpace X] [CompactSpace X] [TotallyPathDisconnectedSpace X]
  {p : X} {m t : ℝ}

/-- Supports are constant along a path missing the apex. -/
theorem support_constant {T : Type*} [TopologicalSpace T] [LocallyPathConnectedSpace T]
    [PreconnectedSpace T] {f : T → Space p m} (hf : Continuous f)
    (h : ∀ s, height (f s) < 1) (a b : T) : support (f a) = support (f b) :=
  WeightedSets.constant (continuous_support hf h) (fun s ↦ (data (f s)).2.1)
    (fun s ↦ (data (f s)).2.2.1.mono (h s).le) a b

omit [TotallyPathDisconnectedSpace X] in
private theorem height_dist {x y : Space p m} {ε : ℝ} (h : dist x y < ε) :
    -ε < height x - height y ∧ height x - height y < ε := by
  rw [Subtype.dist_eq, Prod.dist_eq, max_lt_iff, Real.dist_eq, abs_lt] at h
  exact h.1

private theorem hit_of_support (p : X) (ht : m < t) (ht' : t < 1)
    {f : Space p m → Space p m} (hf : Continuous f) {ε : ℝ}
    (hs : ∀ x, dist x (f x) < ε) (he : ε < t - m) (he' : ε < (1 - t) / 2)
    (hl : support (f (spine p m (left_mem_Icc.mpr (ht.trans ht').le))) = {p}) :
    spine p t ⟨ht.le, ht'.le⟩ ∈ range f := by
  let r := (t + 1) / 2
  have hr : r < 1 := by unfold r; linarith
  have hm : m ≤ r := by unfold r; linarith
  let a : Icc m r := ⟨m, left_mem_Icc.mpr hm⟩
  let b : Icc m r := ⟨r, right_mem_Icc.mpr hm⟩
  let γ (s : Icc m r) := spine p s.val ⟨s.property.1, s.property.2.trans hr.le⟩
  have hc : Continuous γ :=
    (continuous_encode.comp (continuous_subtypeVal.prodMk continuous_const)).subtype_mk _
  have hh := continuous_height.comp (hf.comp hc)
  have hd (s : Icc m r) : -ε < s.val - height (f (γ s)) ∧
      s.val - height (f (γ s)) < ε := height_dist (hs (γ s))
  have hb (s : Icc m r) : height (f (γ s)) < 1 := by
    have hs : s.val ≤ (t + 1) / 2 := s.property.2
    linarith only [hs, he', (hd s).1]
  have htmem : t ∈ Icc (height (f (γ a))) (height (f (γ b))) := by
    constructor
    · have ha : a.val = m := rfl
      linarith only [ha, he, (hd a).1]
    have hb : b.val = (t + 1) / 2 := rfl
    linarith only [hb, he', (hd b).2]
  have : PreconnectedSpace (Icc m r) := Subtype.preconnectedSpace isPreconnected_Icc
  obtain ⟨s, hs⟩ := intermediate_value_univ a b hh htmem
  have : LocallyPathConnectedSpace (Icc m r) :=
    (convex_Icc m r).locallyPathConnectedSpace
  refine ⟨γ s, eq_spine _ hs ?_⟩
  exact (support_constant (hf.comp hc) hb s a).trans hl

/-- With the added interval, each interior point of the spine lies
in the image of every sufficiently small perturbation of the identity. -/
theorem stable_spine (p : X) (hm : m < 0) (ht : m < t) (ht' : t < 1) :
    ∃ ε > (0 : ℝ), ∀ f : Space p m → Space p m, Continuous f →
      (∀ x, dist x (f x) < ε) → spine p t ⟨ht.le, ht'.le⟩ ∈ range f := by
  obtain ⟨ε, he, hε⟩ := exists_between (lt_min (neg_pos.mpr hm)
    (lt_min (sub_pos.mpr ht) (half_pos (sub_pos.mpr ht'))))
  obtain ⟨he₀, hε⟩ := lt_min_iff.mp hε
  obtain ⟨he₁, he₂⟩ := lt_min_iff.mp hε
  refine ⟨ε, he, fun f hf hs ↦ hit_of_support p ht ht' hf hs he₁ he₂ ?_⟩
  let y := spine p m (left_mem_Icc.mpr (ht.trans ht').le)
  have hd : -ε < m - height (f y) := (height_dist (hs y)).1
  apply SetLike.coe_injective
  exact (data (f y)).2.2.1.eq_singleton (data (f y)).2.1 (by linarith only [hd, he₀])

/-- The interior of the spine is pseudo-stable when an interval is added. -/
theorem not_pseudoAvoids (p : X) (hm : m < 0) (ht : m < t) (ht' : t < 1) :
    ¬ PseudoAvoids {spine p t ⟨ht.le, ht'.le⟩} := by
  have := compactSpace p m
  intro h
  obtain ⟨ε, he, hε⟩ := stable_spine p hm ht ht'
  obtain ⟨K, hk, _, _, _, f, hf, hn⟩ := h.small ε he
  have hd := mem_ball.mp (hk hf)
  exact hn (hε f f.continuous fun x ↦ (ContinuousMap.dist_apply_le_dist
    (f := ContinuousMap.id _) (g := f) x).trans_lt ((dist_comm _ _).trans_lt hd)) rfl

/-- Even without the added interval, small homotopies cannot miss
an interior spine point. -/
theorem not_smallPushes (p : X) (ht : m < t) (ht' : t < 1) :
    ¬ SmallPushes (spine p t ⟨ht.le, ht'.le⟩) := by
  obtain ⟨ε, he, hε⟩ := exists_between
    (lt_min (sub_pos.mpr ht) (half_pos (sub_pos.mpr ht')))
  obtain ⟨he₁, he₂⟩ := lt_min_iff.mp hε
  intro h
  obtain ⟨H, hh, hi, hs, hm⟩ := h ε he
  let y := spine p m (left_mem_Icc.mpr (ht.trans ht').le)
  have hc : Continuous (fun u ↦ H (y, u)) := hh.comp (continuous_const.prodMk continuous_id)
  have hb (u : I) : height (H (y, u)) < 1 := by
    have hd : -ε < m - height (H (y, u)) := (height_dist (hs y u)).1
    linarith only [hd, he₁, ht']
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have hl : support (H (y, 1)) = {p} := by
    rw [support_constant hc hb 1 0, hi]
    exact support_spine _ _ _ (ht.trans ht')
  obtain ⟨x, hx⟩ := hit_of_support p ht ht' (hh.comp (continuous_id.prodMk continuous_const))
    (fun x ↦ hs x 1) he₁ he₂ hl
  exact hm x hx

/-- A homeomorphism of open neighbourhoods taking a pseudo-unstable
point to a point that is not pseudo-unstable. Both ambient spaces
are contractible metric continua. -/
theorem locality_counterexample {X : Type} [MetricSpace X] [CompactSpace X]
    [ConnectedSpace X] [Nontrivial X] [TotallyPathDisconnectedSpace X]
    (p : X) (hm : m < 0) (ht : 0 < t) (ht' : t < 1) :
    ∃ (x : Space p 0) (y : Space p m), PseudoAvoids {x} ∧ ¬ PseudoAvoids {y} ∧
      ∃ (U : Set (Space p 0)) (V : Set (Space p m)) (e : U ≃ₜ V) (hx : x ∈ U),
        IsOpen U ∧ IsOpen V ∧ (e ⟨x, hx⟩).val = y :=
  ⟨spine p t ⟨ht.le, ht'.le⟩, spine p t ⟨(hm.trans ht).le, ht'.le⟩,
    pseudoAvoids_point p ht.le ht', not_pseudoAvoids p hm (hm.trans ht) ht',
    upper p 0, upper p m, upperHomeomorph p le_rfl hm.le, ht,
    isOpen_upper p _, isOpen_upper p _, rfl⟩

end TopologyByExample.WeightedSubsetCone
