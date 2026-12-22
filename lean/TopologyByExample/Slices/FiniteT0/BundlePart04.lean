/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Lean.Data.Json
public import Mathlib.CategoryTheory.Groupoid.FreeGroupoidOfCategory
public import Mathlib.CategoryTheory.Groupoid.VertexGroup
public import Mathlib.Data.List.GetD
public import Mathlib.GroupTheory.FinitelyPresentedGroup
public import Mathlib.Order.Birkhoff
public import TopologyByExample.Slices.FiniteT0.BundlePart03
public import Aesop.BuiltinRules
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Slices.FiniteT0.BundlePart04`

Consolidated from 16 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Slices.FiniteT0.McCordLift
section _Consolidated_001

/-!
# Lifting metrizable spaces through the McCord comparison

Successive levels of a vector of nonnegative coordinates are nested. Taking
the lengths of levels that are principal lower sets gives barycentric
coordinates with chain support.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.McCord.Realization

universe u v

variable {α : Type u} [PartialOrder α] [Fintype α]

private def minInside (d : α → ℝ) (a : α) : ℝ := by
  classical
  exact Finset.univ.inf' ⟨a, Finset.mem_univ _⟩ (fun b ↦ if b ≤ a then d b else d a)

private def maxOutside (d : α → ℝ) (a : α) : ℝ := by
  classical
  exact Finset.univ.sup' ⟨a, Finset.mem_univ _⟩ (fun b ↦ if b ≤ a then 0 else d b)

private def levelWeight (d : α → ℝ) (a : α) : ℝ :=
  max 0 (minInside d a - maxOutside d a)

private theorem minInside_le (d : α → ℝ) {a b : α} (h : b ≤ a) : minInside d a ≤ d b := by
  classical
  simpa [minInside, h] using
    (Finset.inf'_le (fun c ↦ if c ≤ a then d c else d a) (Finset.mem_univ b))

private theorem le_minInside (d : α → ℝ) {a : α} {r : ℝ} (h : ∀ b ≤ a, r ≤ d b) :
    r ≤ minInside d a := by
  classical
  unfold minInside
  apply Finset.le_inf'
  intro b _
  by_cases hb : b ≤ a
  · simp only [hb, ↓reduceIte, h b hb]
  · simp only [hb, ↓reduceIte, h a le_rfl]

private theorem lt_minInside (d : α → ℝ) {a : α} {r : ℝ} (h : ∀ b ≤ a, r < d b) :
    r < minInside d a := by
  classical
  unfold minInside
  apply (Finset.lt_inf'_iff ⟨a, Finset.mem_univ a⟩).2
  intro b _
  by_cases hb : b ≤ a
  · simp only [hb, ↓reduceIte, h b hb]
  · simp only [hb, ↓reduceIte, h a le_rfl]

private theorem le_maxOutside (d : α → ℝ) {a b : α} (h : ¬ b ≤ a) :
    d b ≤ maxOutside d a := by
  classical
  simpa [maxOutside, h] using
    (Finset.le_sup' (fun c ↦ if c ≤ a then 0 else d c) (Finset.mem_univ b))

private theorem zero_le_maxOutside (d : α → ℝ) (a : α) : 0 ≤ maxOutside d a := by
  classical
  simpa [maxOutside] using
    (Finset.le_sup' (fun c ↦ if c ≤ a then 0 else d c) (Finset.mem_univ a))

private theorem maxOutside_le (d : α → ℝ) {a : α} {r : ℝ} (hr : 0 ≤ r)
    (h : ∀ b, ¬ b ≤ a → d b ≤ r) : maxOutside d a ≤ r := by
  classical
  unfold maxOutside
  apply Finset.sup'_le
  intro b _
  by_cases hb : b ≤ a
  · simp only [hb, ↓reduceIte, hr]
  · simp only [hb, ↓reduceIte, h b hb]

private theorem levelWeight_pos_iff (d : α → ℝ) (a : α) :
    0 < levelWeight d a ↔ maxOutside d a < minInside d a := by
  simp only [levelWeight, lt_max_iff, lt_self_iff_false, sub_pos, false_or]

private theorem levelWeight_comparable (d : α → ℝ) {a b : α}
    (ha : 0 < levelWeight d a) (hb : 0 < levelWeight d b) : a ≤ b ∨ b ≤ a := by
  by_contra! h
  have hltA : d b < d a := (le_maxOutside d h.2).trans_lt
    (((levelWeight_pos_iff d a).mp ha).trans_le (minInside_le d le_rfl))
  have hltB : d a < d b := (le_maxOutside d h.1).trans_lt
    (((levelWeight_pos_iff d b).mp hb).trans_le (minInside_le d le_rfl))
  exact hltA.not_gt hltB

private theorem levelWeight_pos_at_greatest (d : α → ℝ) (a : α)
    (_hd : ∀ b, 0 ≤ d b) (h : ∀ b, 0 < d b ↔ b ≤ a) : 0 < levelWeight d a := by
  rw [levelWeight_pos_iff]
  apply (maxOutside_le d le_rfl (fun b hb ↦ le_of_not_gt (fun hd' ↦ hb ((h b).mp hd')))).trans_lt
  exact lt_minInside d (fun b hb ↦ (h b).mpr hb)

private theorem levelWeight_pos_le (d : α → ℝ) {a b : α}
    (h : ∀ c, 0 < d c ↔ c ≤ a) (hb : 0 < levelWeight d b) : b ≤ a :=
  (h b).mp ((zero_le_maxOutside d b).trans_lt
    (((levelWeight_pos_iff d b).mp hb).trans_le (minInside_le d le_rfl)))

private def totalLevelWeight (d : α → ℝ) : ℝ := ∑ a, levelWeight d a

private theorem totalLevelWeight_pos (d : α → ℝ) (a : α)
    (hd : ∀ b, 0 ≤ d b) (h : ∀ b, 0 < d b ↔ b ≤ a) : 0 < totalLevelWeight d :=
  (levelWeight_pos_at_greatest d a hd h).trans_le
    (Finset.single_le_sum (f := levelWeight d) (fun _ _ ↦ le_max_left _ _) (Finset.mem_univ _))

private def ofIdealCoords (d : α → ℝ) (a : α) (hd : ∀ b, 0 ≤ d b)
    (h : ∀ b, 0 < d b ↔ b ≤ a) : Realization α :=
  ⟨fun b ↦ levelWeight d b / totalLevelWeight d,
    fun b ↦ div_nonneg (le_max_left _ _) (totalLevelWeight_pos d a hd h).le,
    by rw [← Finset.sum_div]; exact div_self (totalLevelWeight_pos d a hd h).ne',
    fun {_ _} hb hc ↦ levelWeight_comparable d
      ((div_pos_iff_of_pos_right (totalLevelWeight_pos d a hd h)).mp hb)
      ((div_pos_iff_of_pos_right (totalLevelWeight_pos d a hd h)).mp hc)⟩

private theorem greatestVertex_ofIdealCoords (d : α → ℝ) (a : α) (hd : ∀ b, 0 ≤ d b)
    (h : ∀ b, 0 < d b ↔ b ≤ a) : (ofIdealCoords d a hd h).greatestVertex = a := by
  let w := ofIdealCoords d a hd h
  have hpos (b : α) : 0 < w.weight b ↔ 0 < levelWeight d b :=
    div_pos_iff_of_pos_right (totalLevelWeight_pos d a hd h)
  exact le_antisymm (levelWeight_pos_le d h ((hpos _).mp w.weight_greatestVertex_pos))
    (w.le_greatestVertex ((hpos a).mpr (levelWeight_pos_at_greatest d a hd h)))

private theorem continuous_minInside {X : Type v} [TopologicalSpace X] {d : X → α → ℝ}
    (h : ∀ a, Continuous (d · a)) (a : α) :
    Continuous (fun x ↦ minInside (d x) a) := by
  classical
  unfold minInside
  apply Continuous.finset_inf'_apply
  intro b _
  by_cases hb : b ≤ a
  · simpa only [hb, ↓reduceIte] using h b
  · simpa only [hb, ↓reduceIte] using h a

private theorem continuous_maxOutside {X : Type v} [TopologicalSpace X] {d : X → α → ℝ}
    (h : ∀ a, Continuous (d · a)) (a : α) :
    Continuous (fun x ↦ maxOutside (d x) a) := by
  classical
  unfold maxOutside
  apply Continuous.finset_sup'_apply
  intro b _
  by_cases hb : b ≤ a
  · simpa only [hb, ↓reduceIte] using (continuous_const : Continuous (fun _ : X ↦ (0 : ℝ)))
  · simpa only [hb, ↓reduceIte] using h b

private theorem continuous_levelWeight {X : Type v} [TopologicalSpace X] {d : X → α → ℝ}
    (h : ∀ a, Continuous (d · a)) (a : α) :
    Continuous (fun x ↦ levelWeight (d x) a) :=
  continuous_const.max ((continuous_minInside h a).sub (continuous_maxOutside h a))

private theorem continuous_ofIdealCoords {X : Type v} [TopologicalSpace X] {d : X → α → ℝ}
    {g : X → α} (hc : ∀ a, Continuous (d · a)) (hd : ∀ x b, 0 ≤ d x b)
    (h : ∀ x b, 0 < d x b ↔ b ≤ g x) :
    Continuous (fun x ↦ ofIdealCoords (d x) (g x) (hd x) (h x)) := by
  refine (continuous_pi fun a ↦ (continuous_levelWeight hc a).div
    (continuous_finsetSum _ fun b _ ↦ continuous_levelWeight hc b)
    (fun x ↦ (totalLevelWeight_pos (d x) (g x) (hd x) (h x)).ne')).subtype_mk _


private def cumulative (w : Realization α) (a : α) : ℝ := by
  classical
  exact ∑ b, if a ≤ b then w.weight b else 0

private theorem cumulative_nonneg (w : Realization α) (a : α) : 0 ≤ cumulative w a := by
  classical
  exact Finset.sum_nonneg fun b _ ↦ by by_cases h : a ≤ b <;> simp [h, w.weight_nonneg]

private theorem continuous_cumulative (a : α) :
    Continuous (fun w : Realization α ↦ cumulative w a) := by
  classical
  apply continuous_finsetSum
  intro b _
  by_cases h : a ≤ b
  · simpa only [h, ↓reduceIte] using continuous_weight b
  · simpa only [h,
      ↓reduceIte] using (continuous_const : Continuous (fun _ : Realization α ↦ (0 : ℝ)))

private theorem cumulative_mono (w : Realization α) {a b : α} (h : a ≤ b) :
    cumulative w b ≤ cumulative w a := by
  classical
  apply Finset.sum_le_sum
  intro c _
  by_cases hc : b ≤ c
  · simp only [hc, ↓reduceIte, h.trans hc, Std.le_refl]
  · by_cases ha : a ≤ c <;> simp [hc, ha, w.weight_nonneg]

private theorem cumulative_pos_iff (w : Realization α) (a : α) :
    0 < cumulative w a ↔ a ≤ w.greatestVertex := by
  classical
  constructor
  · intro hp
    by_contra hn
    have hzero (b : α) : (if a ≤ b then w.weight b else 0) = 0 := by
      by_cases hb : a ≤ b
      · rw [ite_eq_left hb]
        exact le_antisymm
          (le_of_not_gt fun hz ↦ hn (hb.trans (w.le_greatestVertex hz))) (w.weight_nonneg _)
      · simp only [hb, ↓reduceIte]
    simp only [cumulative, hzero, Finset.sum_const_zero, lt_irrefl] at hp
  · intro h
    refine w.weight_greatestVertex_pos.trans_le ?_
    have hsum := Finset.single_le_sum
      (f := fun b ↦ if a ≤ b then w.weight b else 0)
      (s := Finset.univ) (fun b _ ↦ by by_cases hb : a ≤ b <;> simp [hb, w.weight_nonneg])
      (Finset.mem_univ w.greatestVertex)
    simpa only [cumulative, ge_iff_le, h, ↓reduceIte] using hsum

private def strictTail (w : Realization α) (a : α) : ℝ := by
  classical
  exact ∑ b, if a < b then w.weight b else 0

private theorem strictTail_nonneg (w : Realization α) (a : α) : 0 ≤ strictTail w a := by
  classical
  exact Finset.sum_nonneg fun b _ ↦ by by_cases h : a < b <;> simp [h, w.weight_nonneg]

private theorem cumulative_eq_add_tail (w : Realization α) (a : α) :
    cumulative w a = w.weight a + strictTail w a := by
  classical
  have hsum : (∑ b, (if b = a then w.weight b else 0)) = w.weight a := by simp only [
      Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte]
  rw [← hsum, cumulative, strictTail, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro b _
  by_cases hab : a ≤ b
  · by_cases h : b = a
    · subst b
      simp only [Std.le_refl, ↓reduceIte, lt_self_iff_false, add_zero]
    · simp only [hab, ↓reduceIte, h, lt_of_le_of_ne hab (Ne.symm h), zero_add]
  · have hne : b ≠ a := fun h ↦ hab (h ▸ le_rfl)
    have hlt : ¬ a < b := fun h ↦ hab h.le
    simp only [hab, ↓reduceIte, hne, hlt, add_zero]

private theorem strictTail_le_maxOutside (w : Realization α) (a : α) :
    strictTail w a ≤ maxOutside (cumulative w) a := by
  classical
  by_cases h : ∃ b, a < b ∧ 0 < w.weight b
  · obtain ⟨b, hb⟩ := exists_minimal_of_wellFoundedLT (fun b ↦ a < b ∧ 0 < w.weight b) h
    have heq : strictTail w a = cumulative w b := by
      unfold strictTail cumulative
      apply Finset.sum_congr rfl
      intro c _
      by_cases hc : a < c
      · by_cases hp : 0 < w.weight c
        · have hbc : b ≤ c := (w.weight_comparable hb.1.2 hp).elim id (hb.2 ⟨hc, hp⟩)
          simp only [hc, ↓reduceIte, hbc]
        · have hz : w.weight c = 0 := le_antisymm (le_of_not_gt hp) (w.weight_nonneg _)
          simp only [hz, ite_self]
      · have hbc : ¬ b ≤ c := fun hbc ↦ hc (hb.1.1.trans_le hbc)
        simp only [hc, ↓reduceIte, hbc]
    rw [heq]
    exact le_maxOutside _ hb.1.1.not_ge
  · have hz : strictTail w a = 0 := by
      unfold strictTail
      apply Finset.sum_eq_zero
      intro b _
      by_cases hb : a < b
      · rw [ite_eq_left hb]
        exact le_antisymm (le_of_not_gt fun hp ↦ h ⟨b, hb, hp⟩) (w.weight_nonneg _)
      · simp only [hb, ↓reduceIte]
    rw [hz]
    exact zero_le_maxOutside _ _

private theorem maxOutside_le_strictTail (w : Realization α) {a : α} (ha : 0 < w.weight a) :
    maxOutside (cumulative w) a ≤ strictTail w a := by
  classical
  apply maxOutside_le _ (strictTail_nonneg w a)
  intro b hb
  apply Finset.sum_le_sum
  intro c _
  by_cases hc : b ≤ c
  · by_cases hp : 0 < w.weight c
    · have hac : a < c := lt_of_le_of_ne
        ((w.weight_comparable ha hp).resolve_right fun hca ↦ hb (hc.trans hca))
        (fun he ↦ hb (he ▸ hc))
      simp only [hc, ↓reduceIte, hac, Std.le_refl]
    · have hz : w.weight c = 0 := le_antisymm (le_of_not_gt hp) (w.weight_nonneg _)
      simp only [hz, ite_self, Std.le_refl]
  · by_cases ha' : a < c <;> simp [hc, ha', w.weight_nonneg]

private theorem levelWeight_cumulative (w : Realization α) (a : α) :
    levelWeight (cumulative w) a = w.weight a := by
  have hi : minInside (cumulative w) a = cumulative w a :=
    le_antisymm (minInside_le _ le_rfl) (le_minInside _ fun _ hb ↦ cumulative_mono w hb)
  rw [levelWeight, hi, cumulative_eq_add_tail]
  by_cases h : 0 < w.weight a
  · rw [le_antisymm (maxOutside_le_strictTail w h) (strictTail_le_maxOutside w a),
      add_sub_cancel_right, max_eq_right (w.weight_nonneg _)]
  · have hz : w.weight a = 0 := le_antisymm (le_of_not_gt h) (w.weight_nonneg _)
    rw [hz, zero_add, max_eq_left (sub_nonpos.mpr (strictTail_le_maxOutside w a))]

private theorem ofIdealCoords_cumulative (w : Realization α) :
    ofIdealCoords (cumulative w) w.greatestVertex (cumulative_nonneg w)
      (cumulative_pos_iff w) = w := by
  apply Subtype.ext
  funext a
  change levelWeight (cumulative w) a / totalLevelWeight (cumulative w) = w.weight a
  simp only [levelWeight_cumulative, totalLevelWeight, w.sum_weight, div_one]

private def cozero {X : Type v} [MetricSpace X] (U : Set X) (x : X) : ℝ :=
  if Uᶜ = ∅ then 1 else Metric.infDist x Uᶜ

private theorem cozero_nonneg {X : Type v} [MetricSpace X] (U : Set X) (x : X) :
    0 ≤ cozero U x := by simp only [cozero, compl_empty_iff, apply_ite, zero_le_one,
        Metric.infDist_nonneg, ite_self]

private theorem continuous_cozero {X : Type v} [MetricSpace X] (U : Set X) :
    Continuous (cozero U) := by
  by_cases h : Uᶜ = ∅
  · convert (continuous_const : Continuous (fun _ : X ↦ (1 : ℝ))) using 1
    ext x
    simp only [cozero, h, ↓reduceIte]
  · convert (Metric.continuous_infDist_pt (s := Uᶜ)) using 1
    ext x
    simp only [cozero, h, ↓reduceIte]

private theorem cozero_pos_iff {X : Type v} [MetricSpace X] {U : Set X}
    (hU : IsOpen U) (x : X) : 0 < cozero U x ↔ x ∈ U := by
  by_cases h : Uᶜ = ∅
  · have h' : U = univ := compl_empty_iff.mp h
    simp only [cozero, h', compl_univ, ↓reduceIte, zero_lt_one, mem_univ]
  · simpa [cozero, h] using
      (hU.isClosed_compl.notMem_iff_infDist_pos (ne_empty_iff_nonempty.mp h) (x := x)).symm


private theorem cozero_eq_zero {X : Type v} [MetricSpace X] {U : Set X}
    (hU : IsOpen U) {x : X} (hx : x ∉ U) : cozero U x = 0 :=
  le_antisymm (le_of_not_gt fun h ↦ hx ((cozero_pos_iff hU x).mp h)) (cozero_nonneg U x)

private theorem exists_extend_canonical_cozero {X : Type v} [MetricSpace X] {A U : Set X}
    (hA : IsClosed A) (hU : IsOpen U) (g : C(A, ℝ)) (hn : ∀ x, 0 ≤ g x)
    (hp : ∀ x : A, 0 < g x ↔ x.val ∈ U) :
    ∃ G : C(X, ℝ), G.restrict A = g ∧ (∀ x, 0 ≤ G x) ∧ (∀ x, 0 < G x ↔ x ∈ U) := by
  classical
  obtain ⟨e, he⟩ := g.exists_restrict_eq hA
  let p : X → ℝ := A.piecewise e (fun _ ↦ 0)
  have heval (x : A) : e x.val = g x := DFunLike.congr_fun he x
  have hpA (x : A) : p x.val = g x := (piecewise_eq_of_mem A _ _ x.property).trans (heval x)
  have hpUc (x : X) (hx : x ∉ U) : p x = 0 := by
    by_cases ha : x ∈ A
    · rw [hpA ⟨x, ha⟩]
      exact le_antisymm (le_of_not_gt fun h ↦ hx ((hp ⟨x, ha⟩).mp h)) (hn ⟨x, ha⟩)
    · exact piecewise_eq_of_notMem A _ _ ha
  have hc : ContinuousOn p (A ∪ Uᶜ) :=
    (e.continuous.continuousOn.congr (fun _ hx ↦ piecewise_eq_of_mem A _ _ hx)).union_of_isClosed
      (continuous_const.continuousOn.congr hpUc) hA hU.isClosed_compl
  let p' : C((A ∪ Uᶜ : Set X), ℝ) :=
    ⟨fun x ↦ p x.val, continuousOn_iff_continuous_domRestrict.mp hc⟩
  obtain ⟨E, hE⟩ := p'.exists_restrict_eq (hA.union hU.isClosed_compl)
  have hEval (x : X) (hx : x ∈ A ∪ Uᶜ) : E x = p x := DFunLike.congr_fun hE ⟨x, hx⟩
  let G : C(X, ℝ) := ⟨fun x ↦ max 0 (E x) + cozero Aᶜ x * cozero U x,
    (continuous_const.max E.continuous).add ((continuous_cozero _).mul (continuous_cozero _))⟩
  have hG (x : A) : G x.val = g x := by
    change max 0 (E x.val) + cozero Aᶜ x.val * cozero U x.val = g x
    rw [hEval _ (Or.inl x.property), hpA x, max_eq_right (hn x),
      cozero_eq_zero hA.isOpen_compl (not_not_intro x.property), zero_mul, add_zero]
  refine ⟨G, ContinuousMap.ext hG, fun x ↦ add_nonneg (le_max_left _ _)
    (mul_nonneg (cozero_nonneg _ _) (cozero_nonneg _ _)), fun x ↦ ?_⟩
  constructor
  · intro hg
    by_contra hu
    change 0 < max 0 (E x) + cozero Aᶜ x * cozero U x at hg
    rw [hEval _ (Or.inr hu), hpUc x hu, cozero_eq_zero hU hu] at hg
    simp only [max_self, mul_zero, add_zero, lt_self_iff_false] at hg
  · intro hu
    by_cases ha : x ∈ A
    · exact (hG ⟨x, ha⟩).symm ▸ (hp ⟨x, ha⟩).mpr hu
    · exact add_pos_of_nonneg_of_pos (le_max_left _ _)
        (mul_pos ((cozero_pos_iff hA.isOpen_compl x).mpr ha) ((cozero_pos_iff hU x).mpr hu))

/-- A continuous lift through the McCord comparison on a closed subset of a metric
space extends to a lift on the whole space. -/
theorem exists_lift_metric_relative {X : Type v} [MetricSpace X] {A : Set X}
    (hA : IsClosed A) (f : C(X, WithUpperSet α)) (g : C(A, Realization α))
    (hfg : comparison.comp g = f.restrict A) :
    ∃ F : C(X, Realization α), comparison.comp F = f ∧ F.restrict A = g := by
  let U (a : α) : Set X := f ⁻¹' Ici (WithUpperSet.toUpperSet a)
  have hU (a : α) : IsOpen (U a) :=
    (Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici _)).preimage f.continuous
  let c (a : α) : C(A, ℝ) := ⟨fun x ↦ cumulative (g x) a, (continuous_cumulative a).comp
    g.continuous⟩
  have hg (x : A) : (g x).greatestVertex = WithUpperSet.ofUpperSet (f x.val) :=
    congrArg WithUpperSet.ofUpperSet (DFunLike.congr_fun hfg x)
  have hpos (a : α) (x : A) : 0 < c a x ↔ x.val ∈ U a := by
    change 0 < cumulative (g x) a ↔ a ≤ WithUpperSet.ofUpperSet (f x.val)
    rw [cumulative_pos_iff, hg]
  choose D hD hDn hDp using fun a : α ↦ exists_extend_canonical_cozero hA (hU a) (c a)
    (fun x ↦ cumulative_nonneg (g x) a) (hpos a)
  let d (x : X) (a : α) : ℝ := D a x
  have hd (x : X) (a : α) : 0 ≤ d x a := hDn a x
  have hp (x : X) (a : α) : 0 < d x a ↔ a ≤ WithUpperSet.ofUpperSet (f x) := hDp a x
  refine ⟨⟨fun x ↦ ofIdealCoords (d x) (WithUpperSet.ofUpperSet (f x)) (hd x) (hp x),
    continuous_ofIdealCoords (fun a ↦ (D a).continuous) hd hp⟩, ?_, ?_⟩
  · ext x
    change WithUpperSet.toUpperSet
      (ofIdealCoords (d x) (WithUpperSet.ofUpperSet (f x)) (hd x) (hp x)).greatestVertex = f x
    rw [greatestVertex_ofIdealCoords, WithUpperSet.toUpperSet_ofUpperSet]
  · ext x
    have he : d x.val = cumulative (g x) :=
      funext fun a ↦ DFunLike.congr_fun (hD a) x
    apply Subtype.ext
    funext a
    change levelWeight (d x.val) a / totalLevelWeight (d x.val) = (g x).weight a
    rw [he]
    exact congrArg (fun w : Realization α ↦ w.weight a) (ofIdealCoords_cumulative (g x))

/-- A map from a metrizable space to a finite poset lifts continuously through the
McCord comparison. -/
theorem exists_lift_metric {X : Type v} [MetricSpace X] (f : C(X, WithUpperSet α)) :
    ∃ F : C(X, Realization α), comparison.comp F = f := by
  let U (a : α) : Set X := f ⁻¹' Ici (WithUpperSet.toUpperSet a)
  have hU (a : α) : IsOpen (U a) :=
    (Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici _)).preimage f.continuous
  let d (x : X) (a : α) : ℝ := cozero (U a) x
  have hd (x : X) (a : α) : 0 ≤ d x a := cozero_nonneg _ _
  have h (x : X) (a : α) : 0 < d x a ↔ a ≤ WithUpperSet.ofUpperSet (f x) :=
    cozero_pos_iff (hU a) x
  refine ⟨⟨fun x ↦ ofIdealCoords (d x) (WithUpperSet.ofUpperSet (f x)) (hd x) (h x),
    continuous_ofIdealCoords (fun a ↦ continuous_cozero (U a)) hd h⟩, ?_⟩
  ext x
  change WithUpperSet.toUpperSet
    (ofIdealCoords (d x) (WithUpperSet.ofUpperSet (f x)) (hd x) (h x)).greatestVertex = f x
  rw [greatestVertex_ofIdealCoords, WithUpperSet.toUpperSet_ofUpperSet]


open Topology.Homotopy
open scoped unitInterval

private theorem isClosed_cubeBoundary (n : ℕ) : IsClosed (Cube.boundary (Fin n)) := by
  have heq : Cube.boundary (Fin n) = ⋃ i : Fin n, (fun y : Fin n → I ↦ y i) ⁻¹'
      ({0, 1} : Set I) := by
    ext y
    simp only [Cube.boundary, mem_ofPred_eq, mem_iUnion, mem_preimage, mem_insert_iff,
        mem_singleton_iff]
  rw [heq]
  exact isClosed_iUnion_of_finite fun i ↦
    isClosed_singleton.union isClosed_singleton |>.preimage (continuous_apply i)

private def mapGenLoop {n : ℕ} {w : Realization α} (p : GenLoop (Fin n) (Realization α) w) :
    GenLoop (Fin n) (WithUpperSet α) (comparison w) :=
  ⟨comparison.comp p.val, fun t ht ↦ congrArg comparison (p.property t ht)⟩

private theorem mapGenLoop_surjective (n : ℕ) (w : Realization α) :
    Function.Surjective (mapGenLoop (n := n) (w := w)) := by
  intro p
  let A := Cube.boundary (Fin n)
  have hc : comparison.comp (ContinuousMap.const A w) = p.val.restrict A := by
    ext t
    exact (p.property t.val t.property).symm
  obtain ⟨g, hg, hgrestr⟩ := exists_lift_metric_relative (isClosed_cubeBoundary n) p.val _ hc
  have hgb (t : Fin n → I) (ht : t ∈ A) : g t = w := DFunLike.congr_fun hgrestr ⟨t, ht⟩
  exact ⟨⟨g, hgb⟩, Subtype.ext hg⟩

private theorem mapGenLoop_preserves_homotopic {n : ℕ} {w : Realization α}
    {p q : GenLoop (Fin n) (Realization α) w} (h : GenLoop.Homotopic p q) :
    GenLoop.Homotopic (mapGenLoop p) (mapGenLoop q) := by
  obtain ⟨H⟩ := h
  exact ⟨{
    toContinuousMap := comparison.comp H.toContinuousMap
    map_zero_left := fun t ↦ congrArg comparison (H.apply_zero t)
    map_one_left := fun t ↦ congrArg comparison (H.apply_one t)
    prop' := fun s t ht ↦ congrArg comparison (H.eq_fst s ht) }⟩

private theorem mapGenLoop_reflects_homotopic {n : ℕ} {w : Realization α}
    {p q : GenLoop (Fin n) (Realization α) w}
    (h : GenLoop.Homotopic (mapGenLoop p) (mapGenLoop q)) : GenLoop.Homotopic p q := by
  classical
  obtain ⟨H⟩ := h
  let Z := I × (Fin n → I)
  let A₀ : Set Z := Prod.fst ⁻¹' {0}
  let A₁ : Set Z := Prod.fst ⁻¹' {1}
  let B : Set Z := Prod.snd ⁻¹' Cube.boundary (Fin n)
  let A := (A₀ ∪ A₁) ∪ B
  have hc₀ : IsClosed A₀ := isClosed_singleton.preimage continuous_fst
  have hc₁ : IsClosed A₁ := isClosed_singleton.preimage continuous_fst
  have hcB : IsClosed B := (isClosed_cubeBoundary n).preimage continuous_snd
  let L (t : Z) : Realization α := if t.1 = 0 then p t.2 else if t.1 = 1 then q t.2 else w
  have h₀ (t : Z) (ht : t ∈ A₀) : L t = p t.2 := by
    have ht' : t.1 = 0 := ht
    simp only [ht', ↓reduceIte, L]
  have h₁ (t : Z) (ht : t ∈ A₁) : L t = q t.2 := by
    have ht' : t.1 = 1 := ht
    simp only [ht', one_ne_zero, ↓reduceIte, L]
  have hB (t : Z) (ht : t ∈ B) : L t = w := by
    have hp := p.property t.2 ht
    have hq := q.property t.2 ht
    unfold L
    split
    · exact hp
    · split
      · exact hq
      · rfl
  have hL : ContinuousOn L A :=
    (((p.val.continuous.comp continuous_snd).continuousOn.congr h₀).union_of_isClosed
      ((q.val.continuous.comp continuous_snd).continuousOn.congr h₁) hc₀ hc₁).union_of_isClosed
        (continuous_const.continuousOn.congr hB) (hc₀.union hc₁) hcB
  let g : C(A, Realization α) :=
    ⟨fun t ↦ L t.val, continuousOn_iff_continuous_domRestrict.mp hL⟩
  have hHg : comparison.comp g = H.toContinuousMap.restrict A := by
    ext x
    obtain ⟨t, ht⟩ := x
    change comparison (L t) = H t
    rcases ht with (ht | ht) | ht
    · have ht' : t.1 = 0 := ht
      rw [h₀ _ ht]
      exact (show H (0, t.2) = comparison (p t.2) from H.apply_zero _).symm.trans
        (congrArg H (Prod.ext ht'.symm rfl))
    · have ht' : t.1 = 1 := ht
      rw [h₁ _ ht]
      exact (show H (1, t.2) = comparison (q t.2) from H.apply_one _).symm.trans
        (congrArg H (Prod.ext ht'.symm rfl))
    · rw [hB _ ht]
      have he := H.eq_fst t.1 ht
      change H (t.1, t.2) = comparison (p t.2) at he
      have hp : p t.2 = w := p.property t.2 ht
      exact (congrArg comparison hp).symm.trans he.symm
  obtain ⟨K, _, hK⟩ := exists_lift_metric_relative ((hc₀.union hc₁).union hcB)
    H.toContinuousMap g hHg
  have hKA (t : Z) (ht : t ∈ A) : K t = L t := DFunLike.congr_fun hK ⟨t, ht⟩
  refine ⟨{
    toContinuousMap := K
    map_zero_left := fun t ↦ (hKA _ (Or.inl (Or.inl rfl))).trans (h₀ _ rfl)
    map_one_left := fun t ↦ (hKA _ (Or.inl (Or.inr rfl))).trans (h₁ _ rfl)
    prop' := fun s t ht ↦ (hKA _ (Or.inr ht)).trans ((hB _ ht).trans (p.property t ht).symm) }⟩

private def mapHomotopyGroup (n : ℕ) (w : Realization α) :
    HomotopyGroup.Pi n (Realization α) w → HomotopyGroup.Pi n (WithUpperSet α) (comparison w) :=
  Quotient.map' mapGenLoop (fun _ _ h ↦ mapGenLoop_preserves_homotopic h)

/-- McCord's comparison induces a bijection of based homotopy classes of cubes
relative to their boundary, in every dimension. -/
def homotopyGroupEquiv (n : ℕ) (w : Realization α) :
    HomotopyGroup.Pi n (Realization α) w ≃ HomotopyGroup.Pi n (WithUpperSet α) (comparison w) :=
  Equiv.ofBijective (mapHomotopyGroup n w) ⟨by
    intro a b hab
    refine Quotient.inductionOn₂ a b (fun p q hpq ↦ ?_) hab
    exact Quotient.sound (mapGenLoop_reflects_homotopic (Quotient.exact hpq)),
    by
      intro b
      refine Quotient.inductionOn b fun q ↦ ?_
      obtain ⟨p, hp⟩ := mapGenLoop_surjective n w q
      exact ⟨Quotient.mk' p, congrArg Quotient.mk' hp⟩⟩

/-- On representatives the induced bijection is postcomposition with the comparison. -/
theorem homotopyGroupEquiv_mk {n : ℕ} {w : Realization α}
    (p : GenLoop (Fin n) (Realization α) w) :
    homotopyGroupEquiv n w (Quotient.mk' p) =
      Quotient.mk' (⟨comparison.comp p.val, fun t ht ↦ congrArg comparison (p.property t ht)⟩ :
        GenLoop (Fin n) (WithUpperSet α) (comparison w)) := by rfl

private theorem mapGenLoop_transAt {n : ℕ} {w : Realization α} (i : Fin n)
    (p q : GenLoop (Fin n) (Realization α) w) :
    mapGenLoop (GenLoop.transAt i p q) =
      GenLoop.transAt i (mapGenLoop p) (mapGenLoop q) := by
  ext t
  simp only [mapGenLoop, GenLoop.transAt, GenLoop.coe_copy, GenLoop.coe_coe, GenLoop.mk_apply,
    ContinuousMap.comp_apply]
  split_ifs <;> rfl

/-- In positive degrees the McCord comparison is an isomorphism of based
homotopy groups. -/
def homotopyGroupMulEquiv (n : ℕ) (w : Realization α) :
    HomotopyGroup.Pi (n + 1) (Realization α) w ≃*
      HomotopyGroup.Pi (n + 1) (WithUpperSet α) (comparison w) where
  toEquiv := homotopyGroupEquiv (n + 1) w
  map_mul' a b := Quotient.inductionOn₂ a b fun p q ↦ by
    let P := HomotopyGroup.Pi (n + 1) (Realization α) w
    let Q := HomotopyGroup.Pi (n + 1) (WithUpperSet α) (comparison w)
    change mapHomotopyGroup (n + 1) w (((· * ·) : P → P → P) (Quotient.mk' p) (Quotient.mk' q)) =
      mapHomotopyGroup (n + 1) w (Quotient.mk' p) * mapHomotopyGroup (n + 1) w (Quotient.mk' q)
    erw [HomotopyGroup.mul_spec (i := (0 : Fin (n + 1)))]
    change (Quotient.mk' (mapGenLoop (GenLoop.transAt 0 q p)) : Q) =
      ((· * ·) : Q → Q → Q) (Quotient.mk' (mapGenLoop p)) (Quotient.mk' (mapGenLoop q))
    erw [HomotopyGroup.mul_spec (i := (0 : Fin (n + 1))), mapGenLoop_transAt]
    rfl

/-- The fundamental groups of the realization and the finite space agree
at corresponding basepoints. -/
def fundamentalGroupMulEquiv (w : Realization α) :
    FundamentalGroup (Realization α) w ≃* FundamentalGroup (WithUpperSet α) (comparison w) :=
  HomotopyGroup.pi1MulEquivFundamentalGroup.symm.trans
    ((homotopyGroupMulEquiv 0 w).trans HomotopyGroup.pi1MulEquivFundamentalGroup)

/-- The order complex is aspherical exactly when its finite space is aspherical. -/
theorem asphericalSpace_iff :
    AsphericalSpace (Realization α) ↔ AsphericalSpace (WithUpperSet α) := by
  constructor
  · intro h
    refine ⟨fun a n hn ↦ ?_⟩
    obtain ⟨w, rfl⟩ := comparison_surjective a
    let := h.out w n hn
    exact (homotopyGroupEquiv n w).symm.injective.subsingleton
  · intro h
    refine ⟨fun w n hn ↦ ?_⟩
    let := h.out (comparison w) n hn
    exact (homotopyGroupEquiv n w).injective.subsingleton

assert_standard_axioms exists_lift_metric_relative
assert_standard_axioms homotopyGroupMulEquiv
assert_standard_axioms fundamentalGroupMulEquiv
assert_standard_axioms asphericalSpace_iff

end TopologyByExample.McCord.Realization

end

end _Consolidated_001

-- Source: TopologyByExample.Slices.FiniteT0.HomotopyGroups
section _Consolidated_002

/-!
# Homotopy groups of finite spaces

The homotopy groups of a finite space are those of a finite order complex:

* `FiniteT0.homeomorphWithUpperSet`: an Alexandrov-discrete T₀ space is its specialization order
  with the upper set topology;
* `exists_homotopyGroup_mulEquiv_realization`: every homotopy group `π_{n+1}(X, x)` of a finite
  space is isomorphic to `π_{n+1}` of the order complex of a finite partial order, and conversely
  (`exists_homotopyGroup_mulEquiv_of_realization`);
* `McCord.Realization.pathConnectedSpace`: the order complex of a finite partial order with
  connected upper set topology is path-connected.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Topology unitInterval

universe u

namespace TopologyByExample

/-! ### Finite T₀ spaces as order spaces -/

namespace FiniteT0

/-- An Alexandrov-discrete (for instance, finite) T₀ space is homeomorphic to its
specialization order with the upper set topology. -/
def homeomorphWithUpperSet (X : Type*) [TopologicalSpace X] [T0Space X] [AlexandrovDiscrete X] :
    letI := specializationOrder X
    X ≃ₜ WithUpperSet X :=
  letI := specializationOrder X
  letI := isUpperSet_specializationOrder X
  Topology.IsUpperSet.WithUpperSetHomeomorph.symm

/-- An Alexandrov-discrete (for instance, finite) T₀ space is homeomorphic to a partial order on
the same set with the upper set topology. -/
theorem exists_homeomorph_withUpperSet (X : Type*) [TopologicalSpace X] [T0Space X]
    [AlexandrovDiscrete X] : ∃ _ : PartialOrder X, Nonempty (X ≃ₜ WithUpperSet X) :=
  ⟨specializationOrder X, ⟨homeomorphWithUpperSet X⟩⟩

end FiniteT0

/-! ### Finite spaces and finite order complexes -/

section Finite

/-- The homotopy groups of a finite space are those of a finite partial order with the upper
set topology (its Kolmogorov quotient with the specialization order); a connected space gives
a connected order space. -/
private theorem exists_withUpperSet_aux (X : Type u) [TopologicalSpace X] [Finite X] (x : X)
    (n : ℕ) :
    ∃ (α : Type u) (_ : PartialOrder α) (_ : Fintype α) (a : WithUpperSet α),
      (ConnectedSpace X → ConnectedSpace (WithUpperSet α)) ∧
      Nonempty (HomotopyGroup.Pi (n + 1) X x ≃*
        HomotopyGroup.Pi (n + 1) (WithUpperSet α) a) := by
  let Q := SeparationQuotient X
  have : Finite Q := Finite.of_surjective _ SeparationQuotient.surjective_mk
  let : PartialOrder Q := specializationOrder Q
  let : Fintype Q := Fintype.ofFinite Q
  let e := FiniteT0.homeomorphWithUpperSet Q
  refine ⟨Q, inferInstance, inferInstance, e (SeparationQuotient.mk x), fun _ ↦ ?_,
    ⟨(homotopyGroupSeparationQuotientMulEquiv n x).trans
      (homotopyGroupMulEquivOfHomeomorph e _)⟩⟩
  have : ConnectedSpace Q :=
    SeparationQuotient.surjective_mk.connectedSpace SeparationQuotient.continuous_mk
  exact e.surjective.connectedSpace e.continuous

/-- Every homotopy group `π_{n+1}(X, x)` of a finite space is isomorphic to the homotopy group of
a finite partial order with the upper set topology. -/
theorem exists_homotopyGroup_mulEquiv_withUpperSet (X : Type u) [TopologicalSpace X] [Finite X]
    (x : X) (n : ℕ) :
    ∃ (α : Type u) (_ : PartialOrder α) (_ : Fintype α) (a : WithUpperSet α),
      Nonempty (HomotopyGroup.Pi (n + 1) X x ≃*
        HomotopyGroup.Pi (n + 1) (WithUpperSet α) a) := by
  obtain ⟨α, i₁, i₂, a, -, h⟩ := exists_withUpperSet_aux X x n
  exact ⟨α, i₁, i₂, a, h⟩

/-- A homotopy group of a finite partial order with the upper set topology is a homotopy group of
its order complex. -/
theorem exists_realization_of_withUpperSet {α : Type u} [PartialOrder α] [Fintype α]
    {G : Type*} [Group G] (n : ℕ) (a : WithUpperSet α)
    (E : G ≃* HomotopyGroup.Pi (n + 1) (WithUpperSet α) a) :
    ∃ w : McCord.Realization α,
      Nonempty (G ≃* HomotopyGroup.Pi (n + 1) (McCord.Realization α) w) := by
  obtain ⟨w, hw⟩ := McCord.Realization.comparison_surjective a
  have M := McCord.Realization.homotopyGroupMulEquiv n w
  rw [hw] at M
  exact ⟨w, ⟨E.trans M.symm⟩⟩

/-- Every homotopy group `π_{n+1}(X, x)` of a finite space is isomorphic to the homotopy group of
the order complex of a finite partial order. -/
theorem exists_homotopyGroup_mulEquiv_realization (X : Type u) [TopologicalSpace X] [Finite X]
    (x : X) (n : ℕ) :
    ∃ (α : Type u) (_ : PartialOrder α) (_ : Fintype α) (w : McCord.Realization α),
      Nonempty (HomotopyGroup.Pi (n + 1) X x ≃*
        HomotopyGroup.Pi (n + 1) (McCord.Realization α) w) := by
  obtain ⟨α, i₁, i₂, a, -, ⟨E⟩⟩ := exists_withUpperSet_aux X x n
  obtain ⟨w, h⟩ := exists_realization_of_withUpperSet n a E
  exact ⟨α, i₁, i₂, w, h⟩

/-- Every homotopy group `π_{n+1}(X, x)` of a connected finite space is isomorphic to the
homotopy group of the order complex of a finite partial order whose upper set topology is
connected. -/
theorem exists_homotopyGroup_mulEquiv_realization_of_connectedSpace (X : Type u)
    [TopologicalSpace X] [Finite X] [ConnectedSpace X] (x : X) (n : ℕ) :
    ∃ (α : Type u) (_ : PartialOrder α) (_ : Fintype α), ConnectedSpace (WithUpperSet α) ∧
      ∃ w : McCord.Realization α, Nonempty (HomotopyGroup.Pi (n + 1) X x ≃*
        HomotopyGroup.Pi (n + 1) (McCord.Realization α) w) := by
  obtain ⟨α, i₁, i₂, a, hc, ⟨E⟩⟩ := exists_withUpperSet_aux X x n
  exact ⟨α, i₁, i₂, hc inferInstance, exists_realization_of_withUpperSet n a E⟩

/-- Conversely, every homotopy group `π_{n+1}` of the order complex of a finite partial order is
isomorphic to a homotopy group of a finite space, namely the partial order with the upper set
topology. -/
theorem exists_homotopyGroup_mulEquiv_of_realization {α : Type u} [PartialOrder α] [Fintype α]
    (w : McCord.Realization α) (n : ℕ) :
    ∃ (X : Type u) (_ : TopologicalSpace X) (_ : Finite X) (x : X),
      Nonempty (HomotopyGroup.Pi (n + 1) (McCord.Realization α) w ≃*
        HomotopyGroup.Pi (n + 1) X x) :=
  ⟨WithUpperSet α, inferInstance, inferInstanceAs (Finite α),
    McCord.Realization.comparison w, ⟨McCord.Realization.homotopyGroupMulEquiv n w⟩⟩

end Finite

namespace McCord.Realization

/-- The order complex of a finite partial order whose upper set topology is connected is
path-connected. -/
theorem pathConnectedSpace (α : Type*) [PartialOrder α] [Fintype α]
    [ConnectedSpace (WithUpperSet α)] : PathConnectedSpace (Realization α) := by
  have : Finite (WithUpperSet α) := inferInstanceAs (Finite α)
  have : PathConnectedSpace (WithUpperSet α) := .of_locallyPathConnectedSpace
  obtain ⟨a⟩ := (inferInstance : Nonempty (WithUpperSet α))
  exact ⟨⟨vertex (WithUpperSet.ofUpperSet a)⟩, fun w z ↦
    (joined_iff_comparison_joined w z).2 (PathConnectedSpace.joined _ _)⟩

end McCord.Realization

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Slices.FiniteT0.OpenLattice
section _Consolidated_003

/-!
# Recovering continuous maps from finite lattices of opens

Use lower sets of the opposite order so that inclusion, join and meet agree with
inclusion, union and intersection of opens. For each point in the source, the
least open whose image under a given bounded lattice homomorphism contains the
point is join-irreducible, hence principal. Its generator is the required image.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.OpenLattice

open TopologicalSpace

variable {X Y : Type*} [PartialOrder X] [PartialOrder Y]

/-- Opens in the upper-set convention, represented as lower sets of the opposite order. -/
def opensIso (X : Type*) [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X] :
    Opens X ≃o LowerSet Xᵒᵈ where
  toFun U := ⟨U.carrier, fun _ _ h ↦ (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp U.isOpen) h⟩
  invFun U := ⟨U.carrier, Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (fun _ _ h ↦ U.lower h)⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_rel_iff' := Iff.rfl

private theorem point [Finite Y] (h : BoundedLatticeHom (LowerSet Y) (LowerSet X)) (x : X) :
    ∃ y : Y, ∀ U : LowerSet Y, x ∈ h U ↔ y ∈ U := by
  let : Finite (LowerSet Y) := Finite.of_injective
    (fun U : LowerSet Y ↦ (U : Set Y)) SetLike.coe_injective
  let S := {U : LowerSet Y | x ∈ h U}
  have ht : (⊤ : LowerSet Y) ∈ S := by
    change x ∈ h ⊤
    rw [map_top]
    trivial
  obtain ⟨U, hu, least⟩ := S.toFinite.exists_minimal ⟨_, ht⟩
  have minU (V : LowerSet Y) (hv : x ∈ h V) : U ≤ V := by
    have hmem : U ⊓ V ∈ S := by
      change x ∈ h (U ⊓ V)
      rw [map_inf]
      exact ⟨hu, hv⟩
    exact (least hmem inf_le_left).trans inf_le_right
  have hirr : SupIrred U := by
    refine ⟨fun hmin ↦ ?_, fun A B hab ↦ ?_⟩
    · have hbot : x ∈ h ⊥ := hmin.eq_bot ▸ (show x ∈ h U from hu)
      rw [map_bot] at hbot
      exact hbot
    · have hx : x ∈ h (A ⊔ B) := hab.symm ▸ (show x ∈ h U from hu)
      rw [map_sup] at hx
      exact Or.imp (fun ha ↦ le_antisymm (le_sup_left.trans_eq hab) (minU A ha))
        (fun hb ↦ le_antisymm (le_sup_right.trans_eq hab) (minU B hb)) hx
  obtain ⟨y, hy⟩ := LowerSet.supIrred_iff_of_finite.mp hirr
  refine ⟨y, fun V ↦ ?_⟩
  rw [← LowerSet.Iic_le (a := y), hy]
  exact ⟨minU V, fun hUV ↦ (OrderHomClass.mono h hUV) hu⟩

/-- Every bounded lattice homomorphism of finite open lattices is inverse image
along a unique continuous map. Only the target needs to be finite. -/
theorem existsUnique_continuous [TopologicalSpace X] [Topology.IsUpperSet X]
    [TopologicalSpace Y] [Topology.IsUpperSet Y] [T0Space Y] [Finite Y]
    (h : BoundedLatticeHom (Opens Y) (Opens X)) :
    ∃! f : C(X, Y), ∀ U : Opens Y, h U = Opens.comap f U := by
  let e : BoundedLatticeHom (Opens X) (LowerSet Xᵒᵈ) := opensIso X
  let d : BoundedLatticeHom (LowerSet Yᵒᵈ) (Opens Y) := (opensIso Y).symm
  let k := e.comp (h.comp d)
  choose g hg using point k
  have mem (x : X) (U : Opens Y) : x ∈ h U ↔ (g (OrderDual.toDual x) : Yᵒᵈ) ∈
      opensIso Y U := hg (OrderDual.toDual x) (opensIso Y U)
  let f := fun x ↦ OrderDual.ofDual (g (OrderDual.toDual x))
  have cf : Continuous f := by
    refine continuous_def.mpr fun U hu ↦ ?_
    have he : f ⁻¹' U = (h ⟨U, hu⟩).carrier := Set.ext fun x ↦ (mem x ⟨U, hu⟩).symm
    rw [he]
    exact (h ⟨U, hu⟩).isOpen
  let F : C(X, Y) := ⟨f, cf⟩
  have hf (U : Opens Y) : h U = Opens.comap F U := SetLike.ext fun x ↦ mem x U
  refine ⟨F, hf, fun b hb ↦ Opens.comap_injective ?_⟩
  ext U : 1
  exact (hb U).symm.trans (hf U)

end TopologyByExample.FinitePoset.OpenLattice

end

end _Consolidated_003

-- Source: TopologyByExample.Slices.FiniteT0.PosetGroupPresented
section _Consolidated_004

/-!
# Vertex groups of the free groupoid of a finite preorder are finitely presented

The fundamental groupoid of a finite T₀ space is the free groupoid of its specialization order;
this file shows, in pure algebra, that the vertex groups of the free groupoid of a finite preorder
are finitely presented.

## Main results

* `Group.IsFinitelyPresented.of_retract`: a retract of a finitely presented group is finitely
  presented.
* `CategoryTheory.FreeGroupoid.isFinitelyPresented_vertexGroup`: for a finite preorder `P` and
  `x : P`, the vertex group at `x` of `FreeGroupoid P` is finitely presented.

## Implementation notes

The group `PreorderPresentation.PathGroup P` is presented by one generator `e(a, b)` for each
`a ≤ b` and one relator `e(a, b) * e(b, c) * e(a, c)⁻¹` for each chain `a ≤ b ≤ c`. Sending
`a ≤ b` to `e(a, b)` induces a homomorphism `toPathGroup x` from the vertex group at `x`, and
choosing arrows from `mk x` to every object reachable from it gives a homomorphism
`fromPathGroup x` back, with `fromPathGroup x ∘ toPathGroup x = id`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace Group.IsFinitelyPresented

variable {G H : Type*} [Group G] [Group H]

/-- A retract of a finitely presented group is finitely presented. -/
theorem of_retract [hG : IsFinitelyPresented G] (ψ : G →* H) (χ : H →* G)
    (hψχ : ∀ h, ψ (χ h) = h) : IsFinitelyPresented H := by
  obtain ⟨n, φ, hφ, -⟩ := hG.out
  let N : Subgroup G := Subgroup.normalClosure
    (Set.range fun i : Fin n ↦ φ (.of i) * (χ (ψ (φ (.of i))))⁻¹)
  have hN : N = ψ.ker := by
    apply le_antisymm
    · refine Subgroup.normalClosure_le_normal ?_
      rintro _ ⟨i, rfl⟩
      simp only [SetLike.mem_coe, MonoidHom.mem_ker, map_mul, map_inv, hψχ, mul_inv_cancel]
    · intro g hg
      have key : (QuotientGroup.mk' N).comp φ =
          ((QuotientGroup.mk' N).comp (χ.comp ψ)).comp φ := by
        refine FreeGroup.ext_hom _ _ fun i ↦ ?_
        simp only [MonoidHom.comp_apply, QuotientGroup.mk'_apply, QuotientGroup.eq_iff_div_mem,
          div_eq_mul_inv]
        exact Subgroup.subset_normalClosure ⟨i, rfl⟩
      obtain ⟨w, rfl⟩ := hφ g
      have := DFunLike.congr_fun key w
      rw [MonoidHom.mem_ker] at hg
      simp only [MonoidHom.comp_apply, hg, map_one] at this
      exact (QuotientGroup.eq_one_iff _).mp this
  refine of_surjective ψ (fun h ↦ ⟨χ h, hψχ h⟩) ?_
  rw [← hN]
  exact ⟨_, Set.finite_range _, rfl⟩

end Group.IsFinitelyPresented

namespace CategoryTheory.FreeGroupoid

universe u

variable {P : Type u} [Preorder P]

namespace PreorderPresentation

variable (P) in
/-- The arrows `a ≤ b` of a preorder, the generators of `PathGroup P`. -/
abbrev Arrow : Type u := {p : P × P // p.1 ≤ p.2}

variable (P) in
/-- The chains `a ≤ b ≤ c` of a preorder, indexing the relators of `PathGroup P`. -/
abbrev Chain : Type u := {t : P × P × P // t.1 ≤ t.2.1 ∧ t.2.1 ≤ t.2.2}

/-- The relator `e(a, b) * e(b, c) * e(a, c)⁻¹` of a chain `a ≤ b ≤ c`. -/
def relator (t : Chain P) : FreeGroup (Arrow P) :=
  .of ⟨(t.val.1, t.val.2.1), t.property.1⟩ * .of ⟨(t.val.2.1, t.val.2.2), t.property.2⟩ *
    (.of ⟨(t.val.1, t.val.2.2), t.property.1.trans t.property.2⟩)⁻¹

variable (P) in
/-- The relators of `PathGroup P`, one for each chain `a ≤ b ≤ c`. -/
def rels : Set (FreeGroup (Arrow P)) := Set.range (relator (P := P))

instance [Finite P] : Finite (rels P) := Set.finite_range _

variable (P) in
/-- The group generated by the arrows `a ≤ b` of `P`, subject to `e(a, b) * e(b, c) = e(a, c)`
for every chain `a ≤ b ≤ c`. -/
abbrev PathGroup : Type u := PresentedGroup (rels P)

/-- The generator of `PathGroup P` attached to an arrow `a ≤ b`. -/
def gen {a b : P} (h : a ≤ b) : PathGroup P := PresentedGroup.of ⟨(a, b), h⟩

/-- The defining relation `e(a, b) * e(b, c) = e(a, c)` of `PathGroup P`. -/
theorem gen_mul_gen {a b c : P} (hab : a ≤ b) (hbc : b ≤ c) :
    gen hab * gen hbc = gen (hab.trans hbc) := by
  have := PresentedGroup.one_of_mem (rels := rels P) ⟨⟨(a, b, c), hab, hbc⟩, rfl⟩
  simp only [relator, map_mul, map_inv, mul_inv_eq_one] at this
  exact this

/-- The generator of a trivial arrow `a ≤ a` is trivial. -/
theorem gen_refl (a : P) : gen (le_refl a) = 1 := by
  simpa only [mul_eq_left] using gen_mul_gen (le_refl a) (le_refl a)

variable (P) in
/-- The functor from `P` to the one-object groupoid of `PathGroup P` sending `a ≤ b` to
`e(a, b)⁻¹` (composition in `SingleObj` is multiplication in the reverse order). -/
def toSingleObj : P ⥤ SingleObj (PathGroup P) where
  obj _ := SingleObj.star _
  map f := ((gen (leOfHom f))⁻¹ : PathGroup P)
  map_id a := by
    rw [SingleObj.id_as_one]
    exact (inv_eq_one (α := PathGroup P)).mpr (gen_refl a)
  map_comp f g := by
    rw [SingleObj.comp_as_mul]
    change (gen _)⁻¹ = ((gen _)⁻¹ * (gen _)⁻¹ : PathGroup P)
    rw [← mul_inv_rev, gen_mul_gen]

/-- The homomorphism from the vertex group at `x` of the free groupoid of `P` to `PathGroup P`,
sending the class of `a ≤ b` to `e(a, b)`. -/
def toPathGroup (x : P) : (mk x ⟶ mk x) →* PathGroup P where
  toFun γ := ((lift (toSingleObj P)).map γ : PathGroup P)⁻¹
  map_one' := by
    change ((lift (toSingleObj P)).map (𝟙 _))⁻¹ = 1
    rw [Functor.map_id, SingleObj.id_as_one, inv_one]
  map_mul' γ δ := by
    change ((lift (toSingleObj P)).map (γ ≫ δ))⁻¹ = _
    rw [Functor.map_comp, SingleObj.comp_as_mul]
    exact mul_inv_rev (G := PathGroup P) _ _

variable (x : P)

open Classical in
/-- A chosen arrow of the free groupoid from `mk x` to an object reachable from it, the identity
at `mk x` itself. -/
def basePath (X : FreeGroupoid P) (h : Nonempty (mk x ⟶ X)) : mk x ⟶ X :=
  if hX : X = mk x then eqToHom hX.symm else h.some

/-- The chosen arrow from `mk x` to itself is the identity. -/
@[simp]
theorem basePath_self (h : Nonempty (mk x ⟶ mk x)) : basePath x (mk x) h = 𝟙 _ := by
  simp only [basePath, ↓reduceDIte, eqToHom_refl]

open Classical in
/-- The image in the vertex group at `x` of the generator `e(a, b)`: the loop through the chosen
arrows to `a` and `b` and the class of `a ≤ b`, or the identity if `a` is not reachable. -/
def retractGen (e : Arrow P) : mk x ⟶ mk x :=
  if h : Nonempty (mk x ⟶ mk e.val.1) then
    basePath x _ h ≫ homMk (homOfLE e.property) ≫
      inv (basePath x (mk e.val.2) ⟨h.some ≫ homMk (homOfLE e.property)⟩)
  else 1

/-- `retractGen` on an arrow out of a reachable object. -/
theorem retractGen_of_nonempty {a b : P} (hab : a ≤ b) (h : Nonempty (mk x ⟶ mk a)) :
    retractGen x ⟨(a, b), hab⟩ = basePath x _ h ≫ homMk (homOfLE hab) ≫
      inv (basePath x (mk b) ⟨h.some ≫ homMk (homOfLE hab)⟩) := by
  simp only [retractGen, h, ↓reduceDIte]

/-- `retractGen` on an arrow out of an unreachable object is trivial. -/
theorem retractGen_of_isEmpty {a b : P} (hab : a ≤ b) (h : IsEmpty (mk x ⟶ mk a)) :
    retractGen x ⟨(a, b), hab⟩ = 1 := by
  simp only [retractGen, not_nonempty_iff.mpr h, ↓reduceDIte, Groupoid.vertexGroup_one]

/-- `retractGen` kills the relators of `PathGroup P`. -/
theorem lift_retractGen_relator (t : Chain P) :
    FreeGroup.lift (retractGen x) (relator t) = 1 := by
  obtain ⟨⟨a, b, c⟩, hab, hbc⟩ := t
  simp only [relator, map_mul, map_inv, FreeGroup.lift_apply_of]
  rcases isEmpty_or_nonempty (mk x ⟶ mk a) with ha | ha
  · have hb : IsEmpty (mk x ⟶ mk b) := ⟨fun g ↦ ha.false (g ≫ inv (homMk (homOfLE hab)))⟩
    rw [retractGen_of_isEmpty x _ ha, retractGen_of_isEmpty x _ hb,
      retractGen_of_isEmpty x _ ha]
    simp only [Groupoid.vertexGroup_one, Groupoid.vertexGroup_mul, Category.comp_id,
        Groupoid.vertexGroup_inv, Groupoid.inv_eq_inv, IsIso.inv_id]
  · rw [retractGen_of_nonempty x _ ha,
      retractGen_of_nonempty x _ ⟨ha.some ≫ homMk (homOfLE hab)⟩, retractGen_of_nonempty x _ ha]
    simp only [Groupoid.vertexGroup_mul, Groupoid.vertexGroup.inv_eq_inv, IsIso.inv_comp,
      IsIso.inv_inv, Category.assoc, IsIso.inv_hom_id_assoc]
    rw [← Functor.map_comp_assoc, homOfLE_comp, IsIso.hom_inv_id_assoc, IsIso.hom_inv_id]
    rfl

/-- The homomorphism from `PathGroup P` to the vertex group at `x` that is a retraction of
`toPathGroup x`. -/
def fromPathGroup : PathGroup P →* (mk x ⟶ mk x) :=
  PresentedGroup.toGroup (f := retractGen x) (by
    rintro _ ⟨t, rfl⟩
    exact lift_retractGen_relator x t)

/-- `fromPathGroup x` on a generator. -/
theorem fromPathGroup_of (e : Arrow P) :
    fromPathGroup x (PresentedGroup.of e) = retractGen x e :=
  PresentedGroup.toGroup.of _

/-- On an arrow `f : X ⟶ Y` out of an object reachable from `mk x`, the composite of
`fromPathGroup x` with the map induced by `toSingleObj P` is conjugation by the chosen arrows to
`X` and `Y`. -/
theorem fromPathGroup_lift_map {X Y : FreeGroupoid P} (f : X ⟶ Y) (h : Nonempty (mk x ⟶ X)) :
    fromPathGroup x ((lift (toSingleObj P)).map f : PathGroup P)⁻¹ =
      basePath x X h ≫ f ≫ inv (basePath x Y ⟨h.some ≫ f⟩) := by
  revert h
  induction f with
  | homMk f =>
    intro h
    rw [lift_map_homMk]
    change fromPathGroup x (gen (leOfHom f))⁻¹⁻¹ = _
    rw [inv_inv, gen, fromPathGroup_of, retractGen_of_nonempty x _ h]
    rfl
  | inv f ih =>
    intro h
    rw [Functor.map_inv, SingleObj.inv_as_inv]
    change fromPathGroup x ((lift (toSingleObj P)).map f : PathGroup P)⁻¹⁻¹ = _
    rw [map_inv, ih ⟨h.some ≫ inv f⟩, Groupoid.vertexGroup.inv_eq_inv]
    simp only [IsIso.inv_comp, IsIso.inv_inv, Category.assoc]
  | comp f g ihf ihg =>
    intro h
    rw [Functor.map_comp, SingleObj.comp_as_mul, mul_inv_rev (G := PathGroup P), map_mul, ihf h,
      ihg ⟨h.some ≫ f⟩]
    simp only [Groupoid.vertexGroup_mul, Category.assoc, IsIso.inv_hom_id_assoc]

/-- `fromPathGroup x` is a retraction of `toPathGroup x`. -/
theorem fromPathGroup_toPathGroup (γ : mk x ⟶ mk x) :
    fromPathGroup x (toPathGroup x γ) = γ := by
  have := fromPathGroup_lift_map x γ ⟨𝟙 _⟩
  rw [basePath_self, IsIso.inv_id, Category.comp_id, Category.id_comp] at this
  exact this

end PreorderPresentation

open PreorderPresentation in
/-- The vertex groups of the free groupoid of a finite preorder are finitely presented. -/
theorem isFinitelyPresented_vertexGroup [Finite P] (x : P) :
    Group.IsFinitelyPresented (mk x ⟶ mk x) :=
  .of_retract (fromPathGroup x) (toPathGroup x) (fromPathGroup_toPathGroup x)

end CategoryTheory.FreeGroupoid

end

end _Consolidated_004

-- Source: TopologyByExample.Slices.FiniteT0.PresentationModel
section _Consolidated_005

/-!
# Every finitely presented group is a vertex group of the free groupoid of a finite poset

Given words `w r` (for `r : R`) in the letters `S × Bool`, we build a finite poset `Pt w`, the
*presentation model*, and show that the vertex group at its base point of the free groupoid
`CategoryTheory.FreeGroupoid (Pt w)` is the group presented by the generators `S` and the
relators `w r`, provided every word is nonempty. The model is

* a *bouquet* of pseudocircles: a minimal base point `base`, and for each generator `s` a minimal
  point `low s` and two maximal points `up true s`, `up false s`, each above `base` and `low s`;
* for each relator `r` of length `L`, a cycle of `4 L` points `cyc r j k` (`j < L`, `k < 4`,
  even `k` minimal and odd `k` maximal), mapped monotonically onto the bouquet so that the
  stretch over the `j`-th letter runs once around the pseudocircle of that letter in its
  direction, with the non-Hausdorff mapping cylinder order (a cycle point lies below a bouquet
  point when its image does);
* for each relator `r`, a cone point `cone r` above every point of the cycle of `r`.

Lifting labels of the relations (a functor to the presented group) gives a homomorphism from the
vertex group to the presented group; the loops around the pseudocircles give a homomorphism
back, well defined because each relator loop contracts through its cone point. The two are
inverse to each other.

## Main results

* `PresentationModel.vertexGroupMulEquiv`: the vertex group at the base point is the presented
  group;
* `PresentationModel.nonempty_hom`: the free groupoid of the model is connected;
* `exists_finite_poset_vertexGroup_presentedGroup`: the same for a finite set of relators on
  finitely many generators;
* `exists_finite_poset_vertexGroup`: every finitely presented group is, up to isomorphism, the
  vertex group of the free groupoid of a finite poset at a point from which every point is
  reached.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FinitePoset.PresentationModel

open CategoryTheory

universe u

variable {S R : Type u}

/-- The points of the bouquet of pseudocircles. -/
inductive Bouquet (S : Type u) : Type u
  | base
  | low (s : S)
  | up (e : Bool) (s : S)
  deriving Fintype

namespace Bouquet

/-- The order of the bouquet. -/
protected def Le : Bouquet S → Bouquet S → Prop
  | base, base => True
  | base, low _ => False
  | base, up _ _ => True
  | low _, base => False
  | low s, low t => s = t
  | low s, up _ t => s = t
  | up _ _, base => False
  | up _ _, low _ => False
  | up e s, up e' t => e = e' ∧ s = t

/-- The bouquet of pseudocircles: `base` and the `low s` are minimal, the `up e s` maximal. -/
instance : PartialOrder (Bouquet S) where
  le := Bouquet.Le
  le_refl x := by cases x <;> simp [Bouquet.Le]
  le_trans x y z := by
    cases x <;> cases y <;> cases z <;> simp +contextual [Bouquet.Le]
  le_antisymm x y := by
    cases x <;> cases y <;> simp +contextual [Bouquet.Le]

/-- The order of the bouquet, unfolded. -/
lemma le_def {x y : Bouquet S} : x ≤ y ↔ Bouquet.Le x y := Iff.rfl

end Bouquet

/-- The image in the bouquet of the four points of the cylinder over one letter `(s, ε)`. -/
def img (a : S × Bool) : Fin 4 → Bouquet S
  | 0 => .base
  | 1 => .up a.2 a.1
  | 2 => .low a.1
  | 3 => .up (!a.2) a.1

/-- The order on the cycle of `4 n` points: `(j, k) ≤ (j', k')`. -/
def CycLe (n j : ℕ) (k : Fin 4) (j' : ℕ) (k' : Fin 4) : Prop :=
  (j = j' ∧ k = k') ∨ (j = j' ∧ k = 0 ∧ k' = 1) ∨ (j = j' ∧ k = 2 ∧ k' = 1) ∨
    (j = j' ∧ k = 2 ∧ k' = 3) ∨ ((j' + 1) % n = j ∧ k = 0 ∧ k' = 3)

namespace CycLe

variable {n j j' j'' : ℕ} {k k' k'' : Fin 4}

/-- The cycle relation is reflexive. -/
lemma refl : CycLe n j k j k := Or.inl ⟨rfl, rfl⟩

/-- A strict relation of the cycle ends at an odd index. -/
lemma odd_of_ne (h : CycLe n j k j' k') (hne : ¬(j = j' ∧ k = k')) : k' = 1 ∨ k' = 3 := by
  rcases h with h | ⟨-, -, rfl⟩ | ⟨-, -, rfl⟩ | ⟨-, -, rfl⟩ | ⟨-, -, rfl⟩
  exacts [absurd h hne, .inl rfl, .inl rfl, .inr rfl, .inr rfl]

/-- A strict relation of the cycle starts at an even index. -/
lemma even_of_ne (h : CycLe n j k j' k') (hne : ¬(j = j' ∧ k = k')) : k = 0 ∨ k = 2 := by
  rcases h with h | ⟨-, rfl, -⟩ | ⟨-, rfl, -⟩ | ⟨-, rfl, -⟩ | ⟨-, rfl, -⟩
  exacts [absurd h hne, .inl rfl, .inr rfl, .inr rfl, .inl rfl]

/-- The cycle relation is transitive: there are no chains of two strict relations. -/
lemma trans (h₁ : CycLe n j k j' k') (h₂ : CycLe n j' k' j'' k'') : CycLe n j k j'' k'' := by
  by_cases e₁ : j = j' ∧ k = k'
  · obtain ⟨rfl, rfl⟩ := e₁; exact h₂
  by_cases e₂ : j' = j'' ∧ k' = k''
  · obtain ⟨rfl, rfl⟩ := e₂; exact h₁
  rcases h₁.odd_of_ne e₁ with rfl | rfl <;> rcases h₂.even_of_ne e₂ with h | h <;>
    exact absurd h (by decide)

/-- The cycle relation is antisymmetric. -/
lemma antisymm (h₁ : CycLe n j k j' k') (h₂ : CycLe n j' k' j k) : j = j' ∧ k = k' := by
  by_contra e₁
  have e₂ : ¬(j' = j ∧ k' = k) := fun h ↦ e₁ ⟨h.1.symm, h.2.symm⟩
  rcases h₁.odd_of_ne e₁ with rfl | rfl <;> rcases h₂.even_of_ne e₂ with h | h <;>
    exact absurd h (by decide)

end CycLe

variable (w : R → List (S × Bool))

/-- The points of the presentation model of the words `w`. -/
inductive Pt : Type u
  | ofB (x : Bouquet S)
  | cyc (r : R) (j : Fin (w r).length) (k : Fin 4)
  | cone (r : R)
  deriving Fintype

namespace Pt

variable {w}

/-- The order of the presentation model. -/
protected def Le : Pt w → Pt w → Prop
  | ofB x, ofB y => x ≤ y
  | ofB _, cyc .. => False
  | ofB _, cone _ => False
  | cyc r j k, ofB y => img (w r)[j] k ≤ y
  | cyc r j k, cyc r' j' k' => r = r' ∧ CycLe (w r).length j k j' k'
  | cyc r _ _, cone r' => r = r'
  | cone _, ofB _ => False
  | cone _, cyc .. => False
  | cone r, cone r' => r = r'

/-- The map from a cycle to the bouquet is monotone. -/
lemma img_mono {r : R} {j j' : Fin (w r).length} {k k' : Fin 4}
    (h : CycLe (w r).length j k j' k') : img (w r)[j] k ≤ img (w r)[j'] k' := by
  rcases h with ⟨h1, rfl⟩ | ⟨h1, rfl, rfl⟩ | ⟨h1, rfl, rfl⟩ | ⟨h1, rfl, rfl⟩ |
    ⟨-, rfl, rfl⟩
  · rw [Fin.ext h1]
  all_goals try rw [Fin.ext h1]
  all_goals simp [img, Bouquet.le_def, Bouquet.Le]

/-- The presentation model is a partially ordered set. -/
instance : PartialOrder (Pt w) where
  le := Pt.Le
  le_refl x := by
    cases x <;> simp [Pt.Le, CycLe]
  le_trans x y z h₁ h₂ := by
    cases x <;> cases y <;> cases z <;> (try exact (h₁ : False).elim) <;>
      (try exact (h₂ : False).elim)
    case ofB.ofB.ofB => exact le_trans (α := Bouquet S) h₁ h₂
    case cyc.ofB.ofB => exact le_trans (α := Bouquet S) h₁ h₂
    case cyc.cyc.ofB =>
      obtain ⟨rfl, h₁⟩ := h₁
      exact (img_mono h₁).trans h₂
    case cyc.cyc.cyc =>
      obtain ⟨rfl, h₁⟩ := h₁
      obtain ⟨rfl, h₂⟩ := h₂
      exact ⟨rfl, h₁.trans h₂⟩
    case cyc.cyc.cone => exact h₁.1.trans h₂
    case cyc.cone.cone => exact h₁.trans h₂
    case cone.cone.cone => exact h₁.trans h₂
  le_antisymm x y h₁ h₂ := by
    cases x <;> cases y <;> (try exact (h₁ : False).elim) <;> (try exact (h₂ : False).elim)
    case ofB.ofB => rw [le_antisymm (α := Bouquet S) h₁ h₂]
    case cyc.cyc =>
      obtain ⟨rfl, h₁⟩ := h₁
      obtain ⟨h, rfl⟩ := h₁.antisymm h₂.2
      rw [Fin.ext h]
    case cone.cone => rw [(h₁ : _ = _)]

/-- The point of the bouquet under a point of the model (the cone points go to the base). -/
def toB : Pt w → Bouquet S
  | ofB x => x
  | cyc r j k => img (w r)[j] k
  | cone _ => .base

/-- Every point other than a cone point lies below its image in the bouquet. -/
lemma le_ofB_toB : ∀ {u : Pt w}, (∀ r, u ≠ cone r) → u ≤ ofB (toB u)
  | ofB x, _ => le_refl (ofB x)
  | cyc r j k, _ => le_refl (img (w r)[j] k)
  | cone r, h => (h r rfl).elim

/-- Only cone points lie below cone points. -/
lemma ne_cone_of_le : ∀ {u v : Pt w}, u ≤ v → (∀ r, v ≠ cone r) → ∀ r, u ≠ cone r
  | cone _, ofB _, h, _ => (h : False).elim
  | cone _, cyc .., h, _ => (h : False).elim
  | cone _, cone _, _, hv => (hv _ rfl).elim
  | ofB _, _, _, _ => fun _ ↦ nofun
  | cyc .., _, _, _ => fun _ ↦ nofun

/-- The retraction onto the bouquet is monotone away from the cone points. -/
lemma toB_mono {u v : Pt w} (h : u ≤ v) (hv : ∀ r, v ≠ cone r) : toB u ≤ toB v := by
  cases u <;> cases v
  case ofB.ofB => exact h
  case cyc.ofB => exact h
  case cyc.cyc => obtain ⟨rfl, h⟩ := h; exact img_mono h
  all_goals first | exact (h : False).elim | exact (hv _ rfl).elim

end Pt

/-! ### Labels -/

namespace Bouquet

/-- The labels of the relations of the bouquet: the relation `low s ≤ up false s` is labelled
`(of s)⁻¹` and every other relation `1`. -/
def lab : Bouquet S → Bouquet S → FreeGroup S
  | low s, up false _ => (FreeGroup.of s)⁻¹
  | _, _ => 1

/-- The label of a reflexive relation is trivial. -/
@[simp] lemma lab_self (x : Bouquet S) : lab x x = 1 := by cases x <;> rfl

/-- The relations from the base point are labelled `1`. -/
@[simp] lemma lab_base (x : Bouquet S) : lab base x = 1 := rfl

/-- The relation `low s ≤ up true s` is labelled `1`. -/
@[simp] lemma lab_low_up_true (s t : S) : lab (low s) (up true t) = 1 := rfl

/-- The relation `low s ≤ up false s` is labelled `(of s)⁻¹`. -/
@[simp] lemma lab_low_up_false (s t : S) : lab (low s) (up false t) = (FreeGroup.of s)⁻¹ := rfl

/-- The labels are functorial (for the composition order of `SingleObj`). -/
lemma lab_trans {x y z : Bouquet S} (h₁ : x ≤ y) (h₂ : y ≤ z) :
    lab x z = lab y z * lab x y := by
  cases x <;> cases y <;> cases z <;> simp_all [le_def, Bouquet.Le, lab]

/-- The letter `a` is the label of `low ≤ up a.2` divided by that of `low ≤ up (!a.2)`. -/
lemma lab_letter (a : S × Bool) :
    lab (low a.1) (up a.2 a.1) = FreeGroup.mk [a] * lab (low a.1) (up (!a.2) a.1) := by
  obtain ⟨s, _ | _⟩ := a
  · change (FreeGroup.of s)⁻¹ = FreeGroup.mk [(s, false)] * 1
    rw [mul_one, FreeGroup.of, FreeGroup.inv_mk]
    rfl
  · change (1 : FreeGroup S) = FreeGroup.of s * (FreeGroup.of s)⁻¹
    rw [mul_inv_cancel]

end Bouquet

variable (w : R → List (S × Bool))

/-- The relators of the presentation: the words `w r`. -/
def rels : Set (FreeGroup S) := Set.range fun r ↦ FreeGroup.mk (w r)

/-- The image in the presented group of the first `m` letters of the word `w r`. -/
def pre (r : R) (m : ℕ) : PresentedGroup (rels w) :=
  PresentedGroup.mk _ (FreeGroup.mk ((w r).take m))

variable {w}

/-- The empty prefix is trivial. -/
@[simp] lemma pre_zero (r : R) : pre w r 0 = 1 := by
  simp only [pre, List.take_zero, ← FreeGroup.one_eq_mk, map_one]

/-- Prefixes grow by one letter at a time, and the whole relator is trivial. -/
lemma pre_succ_mod (r : R) (j : Fin (w r).length) :
    pre w r ((j + 1) % (w r).length) =
      pre w r j * PresentedGroup.mk _ (FreeGroup.mk [(w r)[j]]) := by
  have key : pre w r j * PresentedGroup.mk _ (FreeGroup.mk [(w r)[j]]) = pre w r (j + 1) := by
    rw [pre, pre, ← map_mul, FreeGroup.mul_mk, List.take_add_one,
      List.getElem?_eq_getElem j.isLt]
    rfl
  rw [key]
  rcases Nat.lt_or_ge (j + 1) (w r).length with h | h
  · rw [Nat.mod_eq_of_lt h]
  · have e : (j : ℕ) + 1 = (w r).length := le_antisymm j.isLt h
    rw [e, Nat.mod_self, pre_zero, pre, List.take_length]
    exact (PresentedGroup.one_of_mem
      (Set.mem_range_self (f := fun r ↦ FreeGroup.mk (w r)) r)).symm

variable (w) in
/-- The label of the relation from the cycle point `(j, k)` of `r` to the cone point of `r`. -/
def mu (r : R) (j : Fin (w r).length) : Fin 4 → PresentedGroup (rels w)
  | 0 => pre w r j
  | 1 => pre w r j
  | 2 => pre w r j * PresentedGroup.mk _
      (Bouquet.lab (.low (w r)[j].1) (.up (w r)[j].2 (w r)[j].1))
  | 3 => pre w r ((j + 1) % (w r).length)

namespace Pt

/-- The labels of the relations of the model, in the presented group. -/
def glab : Pt w → Pt w → PresentedGroup (rels w)
  | cyc r j k, cone _ => mu w r j k
  | ofB _, cone _ => 1
  | cone _, _ => 1
  | u, v => PresentedGroup.mk _ (Bouquet.lab (toB u) (toB v))

/-- Away from the cone points the labels are those of the bouquet. -/
lemma glab_of_ne_cone {u v : Pt w} (hv : ∀ r, v ≠ cone r) :
    glab u v = PresentedGroup.mk _ (Bouquet.lab (toB u) (toB v)) := by
  cases u <;> cases v <;> first | rfl | exact (hv _ rfl).elim

/-- The cone labels are compatible with the labels of the cycle. -/
lemma mu_cond {r : R} {j j' : Fin (w r).length} {k k' : Fin 4}
    (h : CycLe (w r).length j k j' k') :
    mu w r j k = mu w r j' k' *
      PresentedGroup.mk _ (Bouquet.lab (img (w r)[j] k) (img (w r)[j'] k')) := by
  rcases h with ⟨h1, rfl⟩ | ⟨h1, rfl, rfl⟩ | ⟨h1, rfl, rfl⟩ | ⟨h1, rfl, rfl⟩ |
    ⟨h1, rfl, rfl⟩
  · rw [Fin.ext h1]; simp only [Fin.getElem_fin, Bouquet.lab_self, map_one, mul_one]
  · rw [Fin.ext h1]; simp only [mu, img, Fin.getElem_fin, Bouquet.lab_base, map_one, mul_one]
  · rw [Fin.ext h1]; simp only [mu, Fin.getElem_fin, img]
  · rw [Fin.ext h1]
    simp only [mu, img]
    rw [pre_succ_mod r j', mul_assoc, ← map_mul, ← Bouquet.lab_letter]
  · simp only [mu, img, Bouquet.lab_base, map_one, mul_one]
    rw [← h1]

/-- The label of a reflexive relation is trivial. -/
@[simp] lemma glab_self (u : Pt w) : glab u u = 1 := by
  cases u <;> simp [glab, toB]

/-- The labels are functorial (for the composition order of `SingleObj`). -/
lemma glab_trans {u v z : Pt w} (h₁ : u ≤ v) (h₂ : v ≤ z) :
    glab u z = glab v z * glab u v := by
  by_cases hz : ∀ r, z ≠ cone r
  · have hv := ne_cone_of_le h₂ hz
    rw [glab_of_ne_cone hz, glab_of_ne_cone hz, glab_of_ne_cone hv, ← map_mul,
      Bouquet.lab_trans (toB_mono h₁ hv) (toB_mono h₂ hz)]
  push Not at hz
  obtain ⟨r, rfl⟩ := hz
  cases v <;> cases u <;> try first | exact (h₁ : False).elim | exact (h₂ : False).elim
  case cyc.cyc =>
    obtain ⟨rfl, h₁⟩ := h₁
    exact mu_cond h₁
  all_goals simp [glab]

variable (w) in
/-- The labels as a functor from the model to the presented group. -/
def labFunctor : Pt w ⥤ SingleObj (PresentedGroup (rels w)) where
  obj _ := SingleObj.star _
  map {u v} _ := glab u v
  map_id u := (glab_self u).trans (SingleObj.id_as_one (PresentedGroup (rels w)) _).symm
  map_comp {u v z} f g := by
    rw [SingleObj.comp_as_mul]
    exact glab_trans (leOfHom f) (leOfHom g)

/-- The bouquet is a subposet of the model. -/
@[simp] lemma ofB_le_ofB {x y : Bouquet S} : (ofB x : Pt w) ≤ ofB y ↔ x ≤ y := Iff.rfl

/-- The base point lies below every maximal point of the bouquet. -/
lemma base_le_up (e : Bool) (s : S) : (ofB .base : Pt w) ≤ ofB (.up e s) := trivial

/-- The point `low s` lies below both maximal points of the `s`-th pseudocircle. -/
lemma low_le_up (e : Bool) (s : S) : (ofB (.low s) : Pt w) ≤ ofB (.up e s) := rfl

/-- A cycle point lies below its image in the bouquet. -/
lemma cyc_le_ofB (r : R) (j : Fin (w r).length) (k : Fin 4) :
    cyc r j k ≤ ofB (img (w r)[j] k) := le_refl (img (w r)[j] k)

/-- A cycle point lies below its cone point. -/
lemma cyc_le_cone (r : R) (j : Fin (w r).length) (k : Fin 4) : cyc r j k ≤ cone r := rfl

end Pt

/-! ### Paths in the free groupoid -/

open FreeGroupoid

/-- The arrow of the free groupoid given by a relation of the model. -/
abbrev arr {u v : Pt w} (h : u ≤ v) : FreeGroupoid.mk u ⟶ FreeGroupoid.mk v := homMk (homOfLE h)

/-- Composition of arrows of relations. -/
lemma arr_comp {u v z : Pt w} (h₁ : u ≤ v) (h₂ : v ≤ z) :
    arr h₁ ≫ arr h₂ = arr (h₁.trans h₂) :=
  ((of _).map_comp _ _).symm

/-- The arrow of a reflexive relation is the identity. -/
@[simp] lemma arr_refl (u : Pt w) : arr (le_refl u) = 𝟙 _ := (of _).map_id u

/-- The base point of the model. -/
abbrev bp : Pt w := .ofB .base

/-- The chosen paths from the base point to the points of the bouquet. -/
def tauB : (x : Bouquet S) → (FreeGroupoid.mk (bp : Pt w) ⟶ FreeGroupoid.mk (Pt.ofB x : Pt w))
  | .base => 𝟙 _
  | .up e s => arr (Pt.base_le_up e s)
  | .low s => arr (Pt.base_le_up true s) ≫ inv (arr (Pt.low_le_up true s))

variable (w) in
/-- The loop of the generator `s`: once around the `s`-th pseudocircle. -/
def loop (s : S) : FreeGroupoid.mk (bp : Pt w) ⟶ FreeGroupoid.mk bp :=
  tauB (.low s) ≫ arr (Pt.low_le_up false s) ≫ inv (arr (Pt.base_le_up false s))

variable (w) in
/-- The homomorphism from the free group sending each generator to its loop. -/
def psi0 : FreeGroup S →* (FreeGroupoid.mk (bp : Pt w) ⟶ FreeGroupoid.mk bp) :=
  FreeGroup.lift (loop w)

/-- The key identity on the bouquet: the loop through a relation is the image of the inverse
of its label. -/
lemma psi0_inv_lab {x y : Bouquet S} (h : x ≤ y) :
    psi0 w (Bouquet.lab x y)⁻¹ =
      tauB x ≫ arr (Pt.ofB_le_ofB.2 h : (Pt.ofB x : Pt w) ≤ .ofB y) ≫ inv (tauB y) := by
  cases x <;> cases y <;> try exact (h : False).elim
  case low.low s t => obtain rfl : s = t := h; simp only [Bouquet.lab_self, inv_one, map_one,
      Groupoid.vertexGroup_one, arr_refl, Category.id_comp, IsIso.hom_inv_id]
  case low.up s e t =>
    obtain rfl : s = t := h
    cases e
    · simp only [psi0, Bouquet.lab_low_up_false, inv_inv, FreeGroup.lift_apply_of, loop, tauB,
        Category.assoc]
    · simp only [Bouquet.lab_low_up_true, inv_one, map_one, Groupoid.vertexGroup_one, tauB,
        Category.assoc, IsIso.inv_hom_id_assoc, IsIso.hom_inv_id]
  case up.up e s e' t =>
    obtain ⟨rfl, rfl⟩ : e = e' ∧ s = t := h
    simp only [Bouquet.lab_self, inv_one, map_one, Groupoid.vertexGroup_one, arr_refl,
        Category.id_comp, IsIso.hom_inv_id]
  all_goals simp [tauB]


section Paths

variable (hw : ∀ r, w r ≠ [])

/-- The first index of the (nonempty) word `w r`. -/
def first (r : R) : Fin (w r).length := ⟨0, List.length_pos_iff.2 (hw r)⟩

/-- The chosen path from the base point to a cycle point. -/
def tauCyc (r : R) (j : Fin (w r).length) (k : Fin 4) :
    FreeGroupoid.mk (bp : Pt w) ⟶ FreeGroupoid.mk (.cyc r j k) :=
  tauB (img (w r)[j] k) ≫ inv (arr (Pt.cyc_le_ofB r j k))

/-- The chosen paths from the base point to the points of the model. -/
def tau : (u : Pt w) → (FreeGroupoid.mk (bp : Pt w) ⟶ FreeGroupoid.mk u)
  | .ofB x => tauB x
  | .cyc r j k => tauCyc r j k
  | .cone r => tauCyc r (first hw r) 0 ≫ arr (Pt.cyc_le_cone r _ 0)

/-- The chosen path to the base point is trivial. -/
@[simp] lemma tau_bp : tau hw (bp : Pt w) = 𝟙 _ := rfl

/-- Away from the cone points the chosen paths go through the bouquet. -/
lemma tau_of_ne_cone {u : Pt w} (hu : ∀ r, u ≠ .cone r) :
    tau hw u = tauB (Pt.toB u) ≫ inv (arr (Pt.le_ofB_toB hu)) := by
  cases u
  case ofB x => simp only [tau, Pt.toB, arr_refl, IsIso.inv_id, Category.comp_id]
  case cyc r j k => rfl
  case cone r => exact (hu r rfl).elim

end Paths

/-- The chosen path from the base point to a point that is not a cone point. -/
def tauNC (u : Pt w) (hu : ∀ r, u ≠ .cone r) :
    FreeGroupoid.mk (bp : Pt w) ⟶ FreeGroupoid.mk u :=
  tauB (Pt.toB u) ≫ inv (arr (Pt.le_ofB_toB hu))

/-- The chosen paths agree with `tauNC` away from the cone points. -/
lemma tau_eq_tauNC (hw : ∀ r, w r ≠ []) {u : Pt w} (hu : ∀ r, u ≠ .cone r) :
    tau hw u = tauNC u hu :=
  tau_of_ne_cone hw hu

/-- The key identity: away from the cone points, the loop through a relation is the image of
the inverse of its label. -/
lemma psi0_inv_lab_eq {u v : Pt w} (h : u ≤ v) (hv : ∀ r, v ≠ .cone r) :
    psi0 w (Bouquet.lab (Pt.toB u) (Pt.toB v))⁻¹ =
      tauNC u (Pt.ne_cone_of_le h hv) ≫ arr h ≫ inv (tauNC v hv) := by
  have hu := Pt.ne_cone_of_le h hv
  rw [tauNC, tauNC, psi0_inv_lab (Pt.toB_mono h hv)]
  have e : arr h ≫ arr (Pt.le_ofB_toB hv) =
      arr (Pt.le_ofB_toB hu) ≫ arr (Pt.ofB_le_ofB.2 (Pt.toB_mono h hv)) := by
    rw [arr_comp, arr_comp]
  simp only [Category.assoc, IsIso.inv_comp, IsIso.inv_inv, reassoc_of% e,
    IsIso.inv_hom_id_assoc]

/-- The chosen path from the base point through a cycle point to the cone point. -/
def sig (r : R) (j : Fin (w r).length) (k : Fin 4) :
    FreeGroupoid.mk (bp : Pt w) ⟶ FreeGroupoid.mk (.cone r) :=
  tauCyc r j k ≫ arr (Pt.cyc_le_cone r j k)

/-- The key identity on a cycle, with the paths through its cone point. -/
lemma psi0_inv_lab_cyc {r : R} {j j' : Fin (w r).length} {k k' : Fin 4}
    (h : CycLe (w r).length j k j' k') :
    psi0 w (Bouquet.lab (img (w r)[j] k) (img (w r)[j'] k'))⁻¹ =
      sig r j k ≫ inv (sig r j' k') := by
  have h' : (Pt.cyc r j k : Pt w) ≤ .cyc r j' k' := ⟨rfl, h⟩
  refine (psi0_inv_lab_eq h' (fun _ ↦ nofun)).trans ?_
  rw [sig, sig, ← arr_comp h' (Pt.cyc_le_cone r j' k')]
  simp only [tauNC, Pt.toB, Fin.getElem_fin, IsIso.inv_comp, IsIso.inv_inv, Category.assoc, tauCyc,
      IsIso.hom_inv_id_assoc]

/-- The next index along a cycle. -/
def next {n : ℕ} (j : Fin n) : Fin n := ⟨(j + 1) % n, Nat.mod_lt _ (j.pos)⟩

/-- Two arrows `f, g` with `f ≫ inv g = 𝟙` are equal. -/
lemma eq_of_one_eq_comp_inv {C : Type*} [Category C] {X Y : C} {f g : X ⟶ Y} [IsIso g]
    (h : 𝟙 X = f ≫ inv g) : f = g := by
  rw [← Category.comp_id f, ← IsIso.inv_hom_id g, ← Category.assoc, ← h, Category.id_comp]

/-- The paths through the cycle points `(j, 0)` and `(j, 1)` agree. -/
lemma sig_one (r : R) (j : Fin (w r).length) : sig r j 1 = sig r j 0 := by
  have e := psi0_inv_lab_cyc (r := r) (j := j) (j' := j) (k := 0) (k' := 1)
    (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩))
  simp only [img, Bouquet.lab_base, inv_one, map_one, Groupoid.vertexGroup_one] at e
  exact (eq_of_one_eq_comp_inv e).symm

/-- The paths through the cycle points `(j, 3)` and `(j + 1, 0)` agree. -/
lemma sig_three (r : R) (j : Fin (w r).length) : sig r j 3 = sig r (next j) 0 := by
  have e := psi0_inv_lab_cyc (r := r) (j := next j) (j' := j) (k := 0) (k' := 3)
    (Or.inr (Or.inr (Or.inr (Or.inr ⟨rfl, rfl, rfl⟩))))
  simp only [img, Bouquet.lab_base, inv_one, map_one, Groupoid.vertexGroup_one] at e
  exact (eq_of_one_eq_comp_inv e).symm

/-- The label of `(j, 2) ≤ (j, 1)`, as a loop through the cone point. -/
lemma psi0_lab_two (r : R) (j : Fin (w r).length) :
    psi0 w (Bouquet.lab (.low (w r)[j].1) (.up (w r)[j].2 (w r)[j].1)) =
      sig r j 0 ≫ inv (sig r j 2) := by
  have e := psi0_inv_lab_cyc (r := r) (j := j) (j' := j) (k := 2) (k' := 1)
    (Or.inr (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩)))
  simp only [img] at e
  rw [← inv_inv (psi0 w _), ← map_inv, e, sig_one]
  simp only [Fin.isValue, Groupoid.vertexGroup_inv, Groupoid.inv_eq_inv, IsIso.inv_comp,
      IsIso.inv_inv]

/-- The label of `(j, 2) ≤ (j, 3)`, as a loop through the cone point. -/
lemma psi0_lab_two' (r : R) (j : Fin (w r).length) :
    psi0 w (Bouquet.lab (.low (w r)[j].1) (.up (!(w r)[j].2) (w r)[j].1)) =
      sig r (next j) 0 ≫ inv (sig r j 2) := by
  have e := psi0_inv_lab_cyc (r := r) (j := j) (j' := j) (k := 2) (k' := 3)
    (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩))))
  simp only [img] at e
  rw [← inv_inv (psi0 w _), ← map_inv, e, sig_three]
  simp only [Fin.isValue, Groupoid.vertexGroup_inv, Groupoid.inv_eq_inv, IsIso.inv_comp,
      IsIso.inv_inv]

/-- Running once along the stretch of the cycle over one letter gives the loop of the letter. -/
lemma psi0_letter (r : R) (j : Fin (w r).length) :
    psi0 w (FreeGroup.mk [(w r)[j]]) = sig r j 0 ≫ inv (sig r (next j) 0) := by
  have hl := Bouquet.lab_letter (w r)[j]
  rw [eq_mul_inv_iff_mul_eq.2 hl.symm, map_mul, map_inv, psi0_lab_two, psi0_lab_two']
  simp only [Fin.isValue, Groupoid.vertexGroup_inv, Groupoid.inv_eq_inv, IsIso.inv_comp,
      IsIso.inv_inv, Groupoid.vertexGroup_mul, Category.assoc, IsIso.inv_hom_id_assoc]

/-- The index `m mod n` along the cycle of `r`. -/
def modIdx (r : R) (hr : 0 < (w r).length) (m : ℕ) : Fin (w r).length :=
  ⟨m % (w r).length, Nat.mod_lt _ hr⟩

/-- Running along the cycle over the first `m` letters gives the loop of their product. -/
lemma psi0_take (r : R) (hr : 0 < (w r).length) :
    ∀ m ≤ (w r).length, psi0 w (FreeGroup.mk ((w r).take m)) =
      sig r (modIdx r hr 0) 0 ≫ inv (sig r (modIdx r hr m) 0)
  | 0, _ => by simp only [List.take_zero, ← FreeGroup.one_eq_mk, map_one, Groupoid.vertexGroup_one,
      Fin.isValue, IsIso.hom_inv_id]
  | m + 1, hm => by
    have hm' : m < (w r).length := hm
    rw [List.take_add_one, List.getElem?_eq_getElem hm', Option.toList_some, ← FreeGroup.mul_mk,
      map_mul, psi0_take r hr m hm'.le]
    have hj : modIdx r hr m = ⟨m, hm'⟩ := Fin.ext (Nat.mod_eq_of_lt hm')
    have hn : modIdx r hr (m + 1) = next ⟨m, hm'⟩ := rfl
    rw [hj, hn, show psi0 w (FreeGroup.mk [(w r)[m]]) = _ from psi0_letter r ⟨m, hm'⟩]
    simp only [Fin.isValue, Groupoid.vertexGroup_mul, Category.assoc, IsIso.inv_hom_id_assoc]

/-- Each relator maps to the trivial loop. -/
lemma psi0_rel (hw : ∀ r, w r ≠ []) (r : R) : psi0 w (FreeGroup.mk (w r)) = 1 := by
  have hr := List.length_pos_iff.2 (hw r)
  have := psi0_take r hr (w r).length le_rfl
  rw [List.take_length] at this
  rw [this]
  have : modIdx r hr (w r).length = modIdx r hr 0 := Fin.ext (by simp [modIdx])
  simp only [Fin.isValue, this, IsIso.hom_inv_id, Groupoid.vertexGroup_one]


/-! ### The two homomorphisms -/

section Iso

variable (hw : ∀ r, w r ≠ [])

/-- The homomorphism from the presented group to the vertex group at the base point. -/
def psi : PresentedGroup (rels w) →* (FreeGroupoid.mk (bp : Pt w) ⟶ FreeGroupoid.mk bp) :=
  PresentedGroup.toGroup (f := loop w) (by rintro _ ⟨r, rfl⟩; exact psi0_rel hw r)

/-- `psi` extends `psi0`. -/
lemma psi_mk (x : FreeGroup S) : psi hw (PresentedGroup.mk _ x) = psi0 w x := rfl

/-- The index `0 mod n` is the first index. -/
lemma modIdx_zero (r : R) (hr : 0 < (w r).length) : modIdx r hr 0 = first hw r :=
  Fin.ext (Nat.zero_mod _)

/-- The loop of a prefix of a relator runs through the cone point of the relator. -/
lemma psi_pre (r : R) (j : Fin (w r).length) :
    psi hw (pre w r j) = sig r (first hw r) 0 ≫ inv (sig r j 0) := by
  have hr := List.length_pos_iff.2 (hw r)
  rw [pre, psi_mk, psi0_take r hr j j.isLt.le, modIdx_zero hw]
  congr 3
  exact Fin.ext (Nat.mod_eq_of_lt j.isLt)

/-- The loops of the cone labels. -/
lemma psi_mu (r : R) (j : Fin (w r).length) (k : Fin 4) :
    psi hw (mu w r j k) = sig r (first hw r) 0 ≫ inv (sig r j k) := by
  match k with
  | 0 => exact psi_pre hw r j
  | 1 => rw [sig_one]; exact psi_pre hw r j
  | 2 =>
    simp only [mu]
    rw [map_mul, psi_pre, psi_mk, psi0_lab_two]
    simp only [Fin.isValue, Groupoid.vertexGroup_mul, Category.assoc, IsIso.inv_hom_id_assoc]
  | 3 =>
    simp only [mu]
    rw [sig_three]
    have hr := List.length_pos_iff.2 (hw r)
    rw [pre, psi_mk, psi0_take r hr _ (Nat.mod_lt _ hr).le, modIdx_zero hw]
    congr 3
    exact Fin.ext (Nat.mod_mod _ _)

/-- The second key identity: the loop through any relation is the image of the inverse of its
label in the presented group. -/
lemma psi_inv_glab {u v : Pt w} (h : u ≤ v) :
    psi hw (Pt.glab u v)⁻¹ = tau hw u ≫ arr h ≫ inv (tau hw v) := by
  by_cases hv : ∀ r, v ≠ .cone r
  · rw [Pt.glab_of_ne_cone hv, ← map_inv, psi_mk, psi0_inv_lab_eq h hv,
      tau_eq_tauNC hw hv, tau_eq_tauNC hw (Pt.ne_cone_of_le h hv)]
  push Not at hv
  obtain ⟨r, rfl⟩ := hv
  cases u
  case ofB => exact (h : False).elim
  case cone r' =>
    obtain rfl : r' = r := h
    simp only [Pt.glab, inv_one, map_one, Groupoid.vertexGroup_one, arr_refl, Category.id_comp,
        IsIso.hom_inv_id]
  case cyc r' j k =>
    obtain rfl : r' = r := h
    change psi hw (mu w r' j k)⁻¹ = _
    rw [map_inv, psi_mu]
    simp only [sig, Fin.isValue, IsIso.inv_comp, Category.assoc, Groupoid.vertexGroup_inv,
        Groupoid.inv_eq_inv, IsIso.inv_inv, tau]

/-- A morphism of `SingleObj G`, as an element of `G`. -/
abbrev elem {G : Type u} {a b : SingleObj G} (g : a ⟶ b) : G := g

/-- The chosen paths, indexed by the objects of the free groupoid. -/
def tauF (x : FreeGroupoid (Pt w)) : FreeGroupoid.mk (bp : Pt w) ⟶ x := tau hw x.as.as

/-- `psi` inverts the labels on every arrow of the free groupoid, up to the chosen paths. -/
lemma psi_inv_lift_map {x y : FreeGroupoid (Pt w)} (f : x ⟶ y) :
    psi hw (elem ((lift (Pt.labFunctor w)).map f))⁻¹ = tauF hw x ≫ f ≫ inv (tauF hw y) := by
  induction f using FreeGroupoid.hom_rec with
  | homMk f =>
    rw [elem, lift_map_homMk]
    exact psi_inv_glab hw (leOfHom f)
  | inv f hf =>
    rw [Functor.map_inv, SingleObj.inv_as_inv, elem, inv_inv, ← inv_inv (psi hw _), ← map_inv]
    rw [hf]
    simp only [Groupoid.vertexGroup_inv, Groupoid.inv_eq_inv, IsIso.inv_comp, IsIso.inv_inv,
        Category.assoc]
  | comp f g hf hg =>
    rw [Functor.map_comp, SingleObj.comp_as_mul, elem, mul_inv_rev, map_mul]
    rw [hf, hg]
    simp only [Groupoid.vertexGroup_mul, Category.assoc, IsIso.inv_hom_id_assoc]

/-- The homomorphism from the vertex group at the base point to the presented group, read off
from the labels. -/
def chi : (FreeGroupoid.mk (bp : Pt w) ⟶ FreeGroupoid.mk bp) →* PresentedGroup (rels w) where
  toFun f := (elem ((lift (Pt.labFunctor w)).map f))⁻¹
  map_one' := by
    rw [Groupoid.vertexGroup_one, CategoryTheory.Functor.map_id, elem, SingleObj.id_as_one,
      inv_one]
  map_mul' f g := by
    rw [Groupoid.vertexGroup_mul, Functor.map_comp, elem, SingleObj.comp_as_mul, mul_inv_rev]

/-- `psi` is a left inverse of `chi`. -/
lemma psi_chi (f : FreeGroupoid.mk (bp : Pt w) ⟶ FreeGroupoid.mk bp) : psi hw (chi f) = f := by
  change psi hw (elem ((lift (Pt.labFunctor w)).map f))⁻¹ = f
  rw [psi_inv_lift_map]
  change tau hw bp ≫ f ≫ inv (tau hw bp) = f
  simp only [tau_bp, IsIso.inv_id, Category.comp_id, Category.id_comp]

/-- The labels functor on arrows. -/
@[simp] lemma labFunctor_map {u v : Pt w} (f : u ⟶ v) :
    (Pt.labFunctor w).map f = Pt.glab u v := rfl

/-- The labels of the bouquet relations in the presented group. -/
@[simp] lemma glab_ofB (x y : Bouquet S) :
    Pt.glab (Pt.ofB x : Pt w) (.ofB y) = PresentedGroup.mk _ (Bouquet.lab x y) := rfl

/-- `chi` sends the loop of a generator to the generator. -/
lemma chi_loop (s : S) : chi (loop w s) = PresentedGroup.of s := by
  change (elem ((lift (Pt.labFunctor w)).map (loop w s)))⁻¹ = _
  simp only [loop, tauB, Functor.map_comp, Functor.map_inv, lift_map_homMk, labFunctor_map,
    glab_ofB, elem, SingleObj.comp_as_mul, SingleObj.inv_as_inv]
  rw [Bouquet.lab_base, Bouquet.lab_base, Bouquet.lab_low_up_true, Bouquet.lab_low_up_false]
  simp only [map_one, map_inv, inv_one]
  rfl

/-- `chi` is a left inverse of `psi`. -/
lemma chi_psi (g : PresentedGroup (rels w)) : chi (psi hw g) = g := by
  have : (chi (w := w)).comp (psi hw) = MonoidHom.id _ :=
    PresentedGroup.ext fun s ↦ by simp only [psi, MonoidHom.coe_comp, Function.comp_apply,
        PresentedGroup.toGroup.of, chi_loop, MonoidHom.id_apply]
  exact DFunLike.congr_fun this g

/-- **The presentation model.** The vertex group at the base point of the free groupoid of the
model is the group presented by the words `w`. -/
def vertexGroupMulEquiv :
    (FreeGroupoid.mk (bp : Pt w) ⟶ FreeGroupoid.mk bp) ≃* PresentedGroup (rels w) where
  toFun := chi
  invFun := psi hw
  left_inv := psi_chi hw
  right_inv := chi_psi hw
  map_mul' := map_mul chi

include hw in
/-- The free groupoid of the model is connected. -/
lemma nonempty_hom (u : Pt w) : Nonempty (FreeGroupoid.mk (bp : Pt w) ⟶ FreeGroupoid.mk u) :=
  ⟨tau hw u⟩

end Iso

end TopologyByExample.FinitePoset.PresentationModel

namespace TopologyByExample.FinitePoset

open CategoryTheory PresentationModel

universe u

/-- Removing the trivial relator does not change a presented group. -/
def presentedGroupDiffOneMulEquiv {α : Type*} (rels : Set (FreeGroup α)) :
    PresentedGroup (rels \ {1}) ≃* PresentedGroup rels :=
  QuotientGroup.quotientMulEquivOfEq <| le_antisymm
    (Subgroup.normalClosure_mono Set.sdiff_subset)
    (Subgroup.normalClosure_le_normal fun x hx ↦ by
      by_cases h : x = 1
      · rw [h]; exact one_mem _
      · exact Subgroup.subset_normalClosure ⟨hx, h⟩)

/-- The group presented by finitely many relators on finitely many generators is the vertex
group of the free groupoid of a finite poset, at a point from which every point is reached. -/
theorem exists_finite_poset_vertexGroup_presentedGroup {α : Type u} [Finite α]
    (rels : Set (FreeGroup α)) (hrels : rels.Finite) :
    ∃ (P : Type u) (_ : PartialOrder P) (_ : Fintype P) (x : P),
      (∀ y : P, Nonempty (FreeGroupoid.mk x ⟶ FreeGroupoid.mk y)) ∧
      Nonempty ((FreeGroupoid.mk x ⟶ FreeGroupoid.mk x) ≃* PresentedGroup rels) := by
  classical
  have := Fintype.ofFinite α
  have := (hrels.sdiff (t := {1})).fintype
  let w : ↥(rels \ {1}) → List (α × Bool) := fun r ↦ r.val.toWord
  have hw : ∀ r, w r ≠ [] := fun r h ↦ r.property.2 (FreeGroup.toWord_eq_nil_iff.1 h)
  have hrw : PresentationModel.rels w = rels \ {1} := by
    ext x
    simp only [PresentationModel.rels, FreeGroup.mk_toWord, Subtype.range_coe_subtype,
        Set.mem_sdiff, Set.mem_singleton_iff, Set.mem_ofPred_eq, w]
  refine ⟨Pt w, inferInstance, inferInstance, bp, nonempty_hom hw, ⟨?_⟩⟩
  exact (vertexGroupMulEquiv hw).trans <| (QuotientGroup.quotientMulEquivOfEq (by rw [hrw])).trans
    (presentedGroupDiffOneMulEquiv rels)

/-- **Every finitely presented group is the vertex group of the free groupoid of a finite
poset**, at a point from which every point is reached. -/
theorem exists_finite_poset_vertexGroup (G : Type) [Group G] [Group.IsFinitelyPresented G] :
    ∃ (P : Type) (_ : PartialOrder P) (_ : Fintype P) (x : P),
      (∀ y : P, Nonempty (FreeGroupoid.mk x ⟶ FreeGroupoid.mk y)) ∧
      Nonempty ((FreeGroupoid.mk x ⟶ FreeGroupoid.mk x) ≃* G) := by
  obtain ⟨n, rels, hrels, ⟨e⟩⟩ :=
    Group.IsFinitelyPresented.exists_mulEquiv_presentedGroup (G := G)
  obtain ⟨P, hP, hF, x, hx, ⟨e'⟩⟩ :=
    exists_finite_poset_vertexGroup_presentedGroup rels hrels
  exact ⟨P, hP, hF, x, hx, ⟨e'.trans e.symm⟩⟩

end TopologyByExample.FinitePoset

end

end _Consolidated_005

-- Source: TopologyByExample.Slices.FiniteT0.Profile
section _Consolidated_006

/-!
# Properties of finite T₀ spaces

The profile of a finite T₀ space records the truth of the selected topological propositions.
The property enumeration follows the order in the finite-poset search.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

/-- The property coordinates for the finite T₀ classification. -/
inductive Property
  | discrete | indiscrete | empty | sizeOne | almostDiscrete | uniquelyHomogeneous
  | rigid | abelianHomeomorphismGroup | normal | completelyNormal | semiregular
  | extremallyDisconnected | dimAtMostOne | connected | hereditarilyConnected | hyperconnected
  | ultraconnected | biconnected | hasDispersionPoint | fixedPointProperty
  | homeomorphismFixedPointProperty | hSpace | simplyConnected | aspherical
  | abelianFundamentalGroup | finiteFundamentalGroup | torsionFreeFundamentalGroup
  | acyclic | rationallyAcyclic | torsionFreeHomology | trivialFirstHomology
  | eulerCharacteristicZero
  deriving DecidableEq, Fintype

/-- Interpret a coordinate using the catalogue's topological definition. -/
def Property.holds (X : Type*) [TopologicalSpace X] : Property → Prop
  | .discrete => DiscreteTopology X
  | .indiscrete => IndiscreteTopology X
  | .empty => IsEmpty X
  | .sizeOne => Nat.card X = 1
  | .almostDiscrete => AlmostDiscreteSpace X
  | .uniquelyHomogeneous => UniquelyHomogeneousSpace X
  | .rigid => RigidSpace X
  | .abelianHomeomorphismGroup => AbelianHomeomorphismGroup X
  | .normal => NormalSpace X
  | .completelyNormal => CompletelyNormalSpace X
  | .semiregular => SemiregularSpace X
  | .extremallyDisconnected => ExtremallyDisconnected X
  | .dimAtMostOne => DimAtMostOneSpace X
  | .connected => PreconnectedSpace X
  | .hereditarilyConnected => HereditarilyConnectedSpace X
  | .hyperconnected => PreirreducibleSpace X
  | .ultraconnected => UltraconnectedSpace X
  | .biconnected => BiconnectedSpace X
  | .hasDispersionPoint => HasDispersionPoint X
  | .fixedPointProperty => FixedPointProperty X
  | .homeomorphismFixedPointProperty => HomeomorphismFixedPointProperty X
  | .hSpace => AdmitsHSpaceStructure X
  | .simplyConnected => SimplyConnectedSpace X
  | .aspherical => AsphericalSpace X
  | .abelianFundamentalGroup => AbelianFundamentalGroupSpace X
  | .finiteFundamentalGroup => FiniteFundamentalGroupSpace X
  | .torsionFreeFundamentalGroup => TorsionFreeFundamentalGroupSpace X
  | .acyclic => AcyclicSpace X
  | .rationallyAcyclic => RationallyAcyclicSpace X
  | .torsionFreeHomology => TorsionFreeHomologySpace X
  | .trivialFirstHomology => TrivialFirstHomologySpace X
  | .eulerCharacteristicZero => EulerCharacteristicZeroSpace X

/-- A full profile assigns a truth value to every coordinate. -/
abbrev Profile := Property → Bool

/-- Realizing a profile requires a finite T₀ space whose properties agree with every value. -/
def Realizes (X : Type*) [TopologicalSpace X] (row : Profile) : Prop :=
  Finite X ∧ T0Space X ∧ ∀ p, p.holds X ↔ row p = true

end TopologyByExample.FinitePoset

end

end _Consolidated_006

-- Source: TopologyByExample.Slices.FiniteT0.DecideProfile
section _Consolidated_007

/-!
# The cheap tests as coordinates of the finite T₀ profile

`Code.cheapCheck` dispatches the seventeen tests of `Slices.FiniteT0.Decide` by the property
coordinates of the finite T₀ classification, and `Code.holds_iff_of_cheapCheck` turns a computed
value into the truth value of the coordinate for the space of the code.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Code

/-- The value of a property coordinate computed by a test of `Slices.FiniteT0.Decide`, or `none` for
the coordinates decided by other means. -/
def cheapCheck (c : Code) : Property → Option Bool
  | .discrete => some c.checkDiscrete
  | .indiscrete => some c.checkIndiscrete
  | .empty => some c.checkEmpty
  | .sizeOne => some c.checkSizeOne
  | .almostDiscrete => some c.checkAlmostDiscrete
  | .uniquelyHomogeneous => some c.checkUniquelyHomogeneous
  | .normal => some c.checkNormal
  | .completelyNormal => some c.checkCompletelyNormal
  | .semiregular => some c.checkSemiregular
  | .extremallyDisconnected => some c.checkExtremallyDisconnected
  | .dimAtMostOne => some c.checkDimAtMostOne
  | .connected => some c.checkConnected
  | .hereditarilyConnected => some c.checkHereditarilyConnected
  | .hyperconnected => some c.checkHyperconnected
  | .ultraconnected => some c.checkUltraconnected
  | .biconnected => some c.checkBiconnected
  | .hasDispersionPoint => some c.checkDispersionPoint
  | _ => none

/-- Soundness of `cheapCheck`: a computed value is the truth value of the coordinate. -/
theorem holds_iff_of_cheapCheck {c : Code} {p : Property} {b : Bool}
    (h : c.cheapCheck p = some b) : p.holds c.Space ↔ b = true := by
  cases p <;> simp only [cheapCheck, Option.some.injEq, reduceCtorEq] at h <;> subst h <;>
    simp only [Property.holds]
  exacts [checkDiscrete_eq_true_iff.symm, checkIndiscrete_eq_true_iff.symm,
    checkEmpty_eq_true_iff.symm, checkSizeOne_eq_true_iff.symm,
    checkAlmostDiscrete_eq_true_iff.symm, checkUniquelyHomogeneous_eq_true_iff.symm,
    checkNormal_eq_true_iff.symm, checkCompletelyNormal_eq_true_iff.symm,
    checkSemiregular_eq_true_iff.symm, checkExtremallyDisconnected_eq_true_iff.symm,
    checkDimAtMostOne_eq_true_iff.symm, checkConnected_eq_true_iff.symm,
    checkHereditarilyConnected_eq_true_iff.symm, checkHyperconnected_eq_true_iff.symm,
    checkUltraconnected_eq_true_iff.symm, checkBiconnected_eq_true_iff.symm,
    checkDispersionPoint_eq_true_iff.symm]

/-- A coordinate computed `true` holds. -/
theorem holds_of_cheapCheck {c : Code} {p : Property} (h : c.cheapCheck p = some true) :
    p.holds c.Space :=
  (holds_iff_of_cheapCheck h).mpr rfl

/-- A coordinate computed `false` fails. -/
theorem not_holds_of_cheapCheck {c : Code} {p : Property} (h : c.cheapCheck p = some false) :
    ¬p.holds c.Space :=
  fun hp ↦ Bool.false_ne_true ((holds_iff_of_cheapCheck h).mp hp)

/-- Every coordinate that `cheapCheck` decides agrees with a row of the profile. -/
theorem holds_iff_of_cheapCheck_agrees {c : Code} {row : Profile}
    (h : ∀ p, ∀ b, c.cheapCheck p = some b → row p = b) (p : Property)
    (hp : (c.cheapCheck p).isSome) :
    p.holds c.Space ↔ row p = true := by
  obtain ⟨b, hb⟩ := Option.isSome_iff_exists.mp hp
  rw [holds_iff_of_cheapCheck hb, h p b hb]

end TopologyByExample.FinitePoset.Code

end

end _Consolidated_007

-- Source: TopologyByExample.Slices.FiniteT0.DecideExamples
section _Consolidated_008

/-!
# Examples of the cheap tests on poset codes

The seventeen tests of `Slices.FiniteT0.Decide` run by `decide +kernel` on the small codes of
`Slices.FiniteT0.Code`, on a fourteen-point finite model of the circle and on a fifty-four-point
decorated non-Hausdorff suspension, both from the finite-space study's constructions. The
values agree with the finite-poset search.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

/-- The seventeen cheap tests, in the order of the property coordinates. -/
def Code.cheapChecks (c : Code) : List Bool :=
  [c.checkDiscrete, c.checkIndiscrete, c.checkEmpty, c.checkSizeOne, c.checkAlmostDiscrete,
    c.checkUniquelyHomogeneous, c.checkNormal, c.checkCompletelyNormal, c.checkSemiregular,
    c.checkExtremallyDisconnected, c.checkDimAtMostOne, c.checkConnected,
    c.checkHereditarilyConnected, c.checkHyperconnected, c.checkUltraconnected,
    c.checkBiconnected, c.checkDispersionPoint]

/-- A fifty-four-point decorated non-Hausdorff suspension of a triangulated projective plane
(`decorated-suspension` in the study's constructions). -/
def decoratedSuspensionCode : Code :=
  ⟨[1, 3, 4, 12, 28, 37, 69, 229, 261, 805, 1349, 4077, 4101, 8197, 28677, 32773, 102405,
    172037, 520197, 524293, 1572901, 2097157, 6815749, 10485829, 33030373, 33554437, 67108869,
    234881029, 268435461, 536870917, 1879048197, 2147483653, 6710886405, 10770972677,
    17783848965, 68685922309, 68719476741, 137438953477, 481036337157, 549755813893,
    1717986918405, 2336495763461, 4947869433861, 17523701448709, 17661173956613,
    35321811046405, 70369281056773, 264365706080261, 281477124718597, 563499709235461,
    1989641722397477, 2251799815815173, 7074406029955077, 11897283362858309], by decide +kernel⟩

example : sierpinskiCode.cheapChecks = [false, false, false, false, true, false, true, true,
    false, true, true, true, true, true, true, true, true] := by decide +kernel

example : pseudocircleCode.cheapChecks = [false, false, false, false, false, false, false,
    false, false, false, true, true, false, false, false, false, false] := by decide +kernel

example : discrete3Code.cheapChecks = [true, false, false, false, false, false, true, true,
    true, true, true, false, false, false, false, false, false] := by decide +kernel

example : circleModelCode.cheapChecks = [false, false, false, false, false, false, false,
    false, false, false, false, true, false, false, false, false, false] := by decide +kernel

example : decoratedSuspensionCode.cheapChecks = [false, false, false, false, false, false,
    false, false, true, false, true, true, false, false, false, false, false] := by
  decide +kernel

/-- The Sierpiński space has a dispersion point. -/
example : HasDispersionPoint sierpinskiCode.Space :=
  Code.holds_of_cheapCheck (p := .hasDispersionPoint) (by decide +kernel)

/-- The pseudocircle is not hyperconnected. -/
example : ¬PreirreducibleSpace pseudocircleCode.Space :=
  Code.not_holds_of_cheapCheck (p := .hyperconnected) (by decide +kernel)

/-- The decorated suspension is semiregular but not normal. -/
example : SemiregularSpace decoratedSuspensionCode.Space ∧
    ¬NormalSpace decoratedSuspensionCode.Space :=
  ⟨Code.holds_of_cheapCheck (p := .semiregular) (by decide +kernel),
    Code.not_holds_of_cheapCheck (p := .normal) (by decide +kernel)⟩

end TopologyByExample.FinitePoset

end

end _Consolidated_008

-- Source: TopologyByExample.Slices.FiniteT0.Exclusion
section _Consolidated_009

/-!
# Certified exclusions for finite-space profiles

Each rule consists of signed premises, a signed conclusion, and a Lean proof
on finite T₀ spaces. External mathematical inputs, when needed, are
explicit hypotheses of the rule.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

namespace TopologyByExample.FinitePoset

/-- A property together with the value required of it. -/
abbrev Literal := Property × Bool

/-- Topological interpretation of a signed coordinate. -/
def Literal.holds (X : Type*) [TopologicalSpace X] (l : Literal) : Prop :=
  if l.2 then l.1.holds X else ¬ l.1.holds X

/-- Boolean interpretation of a signed coordinate. -/
def Literal.matches (row : Profile) (l : Literal) : Bool :=
  row l.1 == l.2

/-- A finite-space implication and its proof from the indicated external input. -/
structure ExclusionRule (input : Prop) where
  /-- Name used in the search report. -/
  name : String
  /-- Signed hypotheses. -/
  premises : List Literal
  /-- Signed conclusion. -/
  conclusion : Literal
  /-- Validity on finite T₀ spaces. -/
  sound (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X] :
    input → (∀ l ∈ premises, l.holds X) → conclusion.holds X

variable {input : Prop}

/-- A proof of an input discharges the corresponding assumption of a rule. -/
def ExclusionRule.discharge (rule : ExclusionRule.{u} input) (h : input) :
    ExclusionRule.{u} True where
  name := rule.name
  premises := rule.premises
  conclusion := rule.conclusion
  sound := fun X _ _ _ _ hp ↦ rule.sound X h hp

/-- A row is excluded when it satisfies the premises and violates the conclusion. -/
def ExclusionRule.rejects (rule : ExclusionRule input) (row : Profile) : Bool :=
  rule.premises.all (Literal.matches row) && !rule.conclusion.matches row

/-- Realization identifies the topological and Boolean interpretations of every literal. -/
theorem Literal.holds_iff_matches {X : Type*} [TopologicalSpace X] {row : Profile}
    (h : Realizes X row) (l : Literal) : l.holds X ↔ l.matches row = true := by
  rcases l with ⟨p, b⟩
  have hp := h.2.2 p
  cases b <;> cases hr : row p <;> simp_all [Literal.holds, Literal.matches]

/-- Rejection excludes realization once the stated theorem input is supplied. -/
theorem ExclusionRule.not_realizes_of_rejects {X : Type u} [TopologicalSpace X]
    (rule : ExclusionRule.{u} input) (hi : input) {row : Profile}
    (hr : rule.rejects row = true) : ¬ Realizes X row := by
  intro hx
  let : Finite X := hx.1
  let : T0Space X := hx.2.1
  have hp := Bool.and_eq_true_iff.mp hr
  have hc := rule.sound X hi
    (fun l hl ↦ (Literal.holds_iff_matches hx l).mpr ((List.all_eq_true.mp hp.1) l hl))
  have hc' := (Literal.holds_iff_matches hx rule.conclusion).mp hc
  simp only [List.all_eq_true, Prod.forall, Bool.forall_bool, hc', Bool.not_true,
      Bool.false_eq_true, and_false] at hp

/-- Stable property identifier shared with the search tool. -/
def Property.slug : Property → String
  | .discrete => "discrete"
  | .indiscrete => "indiscrete"
  | .empty => "empty"
  | .sizeOne => "size-one"
  | .almostDiscrete => "almost-discrete"
  | .uniquelyHomogeneous => "uniquely-homogeneous"
  | .rigid => "rigid"
  | .abelianHomeomorphismGroup => "abelian-homeomorphism-group"
  | .normal => "normal"
  | .completelyNormal => "completely-normal"
  | .semiregular => "semiregular"
  | .extremallyDisconnected => "extremally-disconnected"
  | .dimAtMostOne => "dim-at-most-one"
  | .connected => "connected"
  | .hereditarilyConnected => "hereditarily-connected"
  | .hyperconnected => "hyperconnected"
  | .ultraconnected => "ultraconnected"
  | .biconnected => "biconnected"
  | .hasDispersionPoint => "has-dispersion-point"
  | .fixedPointProperty => "fixed-point-property"
  | .homeomorphismFixedPointProperty => "homeomorphism-fixed-point-property"
  | .hSpace => "h-space"
  | .simplyConnected => "simply-connected"
  | .aspherical => "aspherical"
  | .abelianFundamentalGroup => "abelian-fundamental-group"
  | .finiteFundamentalGroup => "finite-fundamental-group"
  | .torsionFreeFundamentalGroup => "torsion-free-fundamental-group"
  | .acyclic => "acyclic"
  | .rationallyAcyclic => "rationally-acyclic"
  | .torsionFreeHomology => "torsion-free-homology"
  | .trivialFirstHomology => "trivial-first-homology"
  | .eulerCharacteristicZero => "euler-characteristic-zero"

/-- Render a signed coordinate in the search tool's notation. -/
def Literal.signedName (l : Literal) : String :=
  (if l.2 then "" else "~") ++ l.1.slug

/-- Export the clause of a proved rule. Premises enter the clause with their signs reversed. -/
def ExclusionRule.toJson (r : ExclusionRule input) : Lean.Json :=
  Lean.Json.mkObj [("reason", Lean.toJson r.name),
    ("clause", Lean.toJson ((r.premises.map fun l ↦ Literal.signedName (l.1, !l.2)) ++
      [r.conclusion.signedName]))]

end TopologyByExample.FinitePoset

end

end _Consolidated_009

-- Source: TopologyByExample.Slices.FiniteT0.DimensionRules
section _Consolidated_010

/-!
# Covering-dimension exclusions

These rules package the covering dimension and fundamental group comparison for the
finite T₀ study. The input is the explicitly stated open-cover consequence of
groupoid van Kampen.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

universe u

private theorem finite_abelianization_of_trivialFirstHomology {X : Type u} [TopologicalSpace X]
    [Finite X] [TrivialFirstHomologySpace X] (x : X) :
    Finite (Group.Abelianization (FundamentalGroup X x)) := by
  let _ := FiniteT0.abelianization_subsingleton_of_trivialFirstHomology X x
  infer_instance

/-- A dimension-at-most-one finite T₀ space with trivial first homology has finite fundamental
groups, from the groupoid van Kampen open-cover theorem. -/
theorem dimAtMostOneSpace_trivialFirstHomology_finiteFundamentalGroup
    (hcover : DoubleOverlapCoverFreeFundamentalGroup.{u}) {X : Type u}
    [TopologicalSpace X] [Finite X] [T0Space X] [DimAtMostOneSpace X]
    [TrivialFirstHomologySpace X] : FiniteFundamentalGroupSpace X :=
  finiteFundamentalGroup_of_freeFundamentalGroup_of_finite_abelianization
    (dimAtMostOneSpace_freeFundamentalGroup hcover) finite_abelianization_of_trivialFirstHomology

/-- A dimension-at-most-one finite T₀ space with trivial first homology has abelian fundamental
groups, from the groupoid van Kampen open-cover theorem. -/
theorem dimAtMostOneSpace_trivialFirstHomology_abelianFundamentalGroup
    (hcover : DoubleOverlapCoverFreeFundamentalGroup.{u}) {X : Type u}
    [TopologicalSpace X] [Finite X] [T0Space X] [DimAtMostOneSpace X]
    [TrivialFirstHomologySpace X] : AbelianFundamentalGroupSpace X :=
  abelianFundamentalGroup_of_freeFundamentalGroup_of_finite_abelianization
    (dimAtMostOneSpace_freeFundamentalGroup hcover) finite_abelianization_of_trivialFirstHomology


/-- A rationally acyclic finite T₀ space of covering dimension at most one is simply connected,
from the groupoid van Kampen open-cover theorem. -/
theorem dimAtMostOneSpace_rationallyAcyclic_simplyConnected
    (hcover : DoubleOverlapCoverFreeFundamentalGroup.{u}) {X : Type u}
    [TopologicalSpace X] [Finite X] [T0Space X] [DimAtMostOneSpace X]
    [hR : RationallyAcyclicSpace X] : SimplyConnectedSpace X := by
  let _ := hR.pathConnected
  apply simplyConnected_of_freeFundamentalGroup_of_abelianization_torsion
    (dimAtMostOneSpace_freeFundamentalGroup hcover)
  intro x a
  let e := hurewiczH1 x
  obtain ⟨k, hk, h₀⟩ := FiniteT0.rationallyAcyclic_firstHomology_torsion (e a).toAdd
  refine isOfFinOrder_iff_pow_eq_one.mpr ⟨k, Nat.pos_of_ne_zero hk, e.injective ?_⟩
  rw [map_pow, map_one]
  exact h₀

/-- The torsion-free fundamental group rule. -/
def dimTorsionFreeFundamentalGroup :
    ExclusionRule.{u} DoubleOverlapCoverFreeFundamentalGroup.{u} where
  name := "A finite T₀ space of covering dimension at most one has torsion-free π₁"
  premises := [(.dimAtMostOne, true)]
  conclusion := (.torsionFreeFundamentalGroup, true)
  sound := by
    intro X _ _ _ hcover hp
    have : DimAtMostOneSpace X := hp (.dimAtMostOne, true) (by simp)
    exact dimAtMostOneSpace_torsionFreeFundamentalGroup hcover

/-- The finite fundamental group rule from trivial first homology. -/
def dimTrivialFirstHomologyFiniteFundamentalGroup :
    ExclusionRule.{u} DoubleOverlapCoverFreeFundamentalGroup.{u} where
  name := "A finite T₀ space of covering dimension at most one with trivial H₁ has finite π₁"
  premises := [(.dimAtMostOne, true), (.trivialFirstHomology, true)]
  conclusion := (.finiteFundamentalGroup, true)
  sound := by
    intro X _ _ _ hcover hp
    have : DimAtMostOneSpace X := hp (.dimAtMostOne, true) (by simp)
    have : TrivialFirstHomologySpace X := hp (.trivialFirstHomology, true) (by simp)
    exact dimAtMostOneSpace_trivialFirstHomology_finiteFundamentalGroup hcover

/-- The abelian fundamental group rule from trivial first homology. -/
def dimTrivialFirstHomologyAbelianFundamentalGroup :
    ExclusionRule.{u} DoubleOverlapCoverFreeFundamentalGroup.{u} where
  name := "A finite T₀ space of covering dimension at most one with trivial H₁ has abelian π₁"
  premises := [(.dimAtMostOne, true), (.trivialFirstHomology, true)]
  conclusion := (.abelianFundamentalGroup, true)
  sound := by
    intro X _ _ _ hcover hp
    have : DimAtMostOneSpace X := hp (.dimAtMostOne, true) (by simp)
    have : TrivialFirstHomologySpace X := hp (.trivialFirstHomology, true) (by simp)
    exact dimAtMostOneSpace_trivialFirstHomology_abelianFundamentalGroup hcover

/-- The simple connectivity rule from rational acyclicity. -/
def dimRationallyAcyclicSimplyConnected :
    ExclusionRule.{u} DoubleOverlapCoverFreeFundamentalGroup.{u} where
  name := "Rational acyclicity in covering dimension at most one implies simple connectivity"
  premises := [(.dimAtMostOne, true), (.rationallyAcyclic, true)]
  conclusion := (.simplyConnected, true)
  sound := by
    intro X _ _ _ hcover hp
    have : DimAtMostOneSpace X := hp (.dimAtMostOne, true) (by simp)
    have : RationallyAcyclicSpace X := hp (.rationallyAcyclic, true) (by simp)
    exact dimAtMostOneSpace_rationallyAcyclic_simplyConnected hcover

/-- The finite-space exclusion rules obtained from the open-cover theorem and freeness. -/
def dimensionRules : List (ExclusionRule.{u} DoubleOverlapCoverFreeFundamentalGroup.{u}) :=
  [dimTorsionFreeFundamentalGroup, dimTrivialFirstHomologyFiniteFundamentalGroup,
    dimTrivialFirstHomologyAbelianFundamentalGroup, dimRationallyAcyclicSimplyConnected]

end TopologyByExample.FinitePoset

end

end _Consolidated_010

-- Source: TopologyByExample.Slices.FiniteT0.Stong
section _Consolidated_011

/-!
# Stong's theorem on minimal finite spaces

Two homotopic maps from a finite space into a space with the topology of upper sets are joined by
a *fence*: a finite sequence of maps, each comparable pointwise with the next. Indeed, for a
homotopy `H` and a time `t`, every point `x` has `H (s, x) ≥ H (t, x)` for `s` near `t`; as there
are finitely many points, `H s ≥ H t` pointwise for `s` near `t`, so the times fence-related to
`0` form a clopen subset of the unit interval.

A finite poset without beat points is a *core* (a minimal finite space). If a self-map `f` of a
core satisfies `f ≤ id`, then `f` fixes every point: inductively from the minimal points, a point
`x` with `f x < x` would be a down beat point witnessed by `f x`. Dually for `f ≥ id`. Along a
fence the identity propagates, so a self-map of a core homotopic to the identity is the identity
(Stong). Consequently a core with two points is not contractible, a finite space is contractible
exactly when it dismantles to a point, and a finite space admits an H-space structure exactly
when one of its clopen subspaces dismantles to a point, or equivalently when the core it
dismantles to has an isolated point.

## Main results

* `TopologyByExample.FinitePoset.eqvGen_le_of_homotopic`: homotopic maps into a space with the
  topology of upper sets, from a finite space, are joined by a fence of comparable maps.
* `TopologyByExample.FinitePoset.eq_id_of_homotopic`: Stong's theorem, a self-map of a core
  homotopic to the identity is the identity.
* `TopologyByExample.FinitePoset.subsingleton_of_contractibleSpace`: a contractible core has at
  most one point.
* `TopologyByExample.FinitePoset.exists_dismantles_core`: every finite subposet dismantles onto a
  core.
* `TopologyByExample.FinitePoset.contractibleSpace_iff_exists_dismantles`: a finite space is
  contractible if and only if it dismantles to a point.
* `TopologyByExample.FinitePoset.admitsHSpaceStructure_iff_exists_clopen_dismantles`: a finite
  space admits an H-space structure if and only if a clopen subspace dismantles to a point.
* `TopologyByExample.FinitePoset.admitsHSpaceStructure_iff_of_dismantles_core`: if the space
  dismantles onto a core `c`, it admits an H-space structure if and only if `c` has a point
  comparable with no other point of `c`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Topology ContinuousMap Set

section Fence

/-- Homotopic maps from a finite space into a space with the topology of upper sets are joined
by a fence of maps, each comparable pointwise with the next. -/
theorem eqvGen_le_of_homotopic {X Y : Type*} [TopologicalSpace X] [Finite X]
    [TopologicalSpace Y] [Preorder Y] [Topology.IsUpperSet Y] {f g : C(X, Y)}
    (h : f.Homotopic g) : Relation.EqvGen (fun u v : C(X, Y) ↦ ∀ x, u x ≤ v x) f g := by
  obtain ⟨H⟩ := h
  let R := Relation.EqvGen (fun u v : C(X, Y) ↦ ∀ x, u x ≤ v x)
  have hloc (t : unitInterval) : ∀ᶠ s in 𝓝 t, ∀ x, H.curry t x ≤ H.curry s x := by
    rw [Filter.eventually_all]
    intro x
    have hc : Continuous fun s : unitInterval ↦ H (s, x) :=
      H.continuous.comp (continuous_id.prodMk continuous_const)
    have := hc.tendsto t
    rw [Topology.IsUpperSet.nhds_eq_principal_Ici (H (t, x)), Filter.tendsto_principal] at this
    exact this
  let A : Set unitInterval := {t | R f (H.curry t)}
  have hopen : IsOpen A := by
    rw [isOpen_iff_mem_nhds]
    intro t ht
    filter_upwards [hloc t] with s hs
    exact Relation.EqvGen.trans _ _ _ ht (Relation.EqvGen.rel _ _ hs)
  have hclosed : IsClosed A := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro t ht
    filter_upwards [hloc t] with s hs hsA
    exact ht (Relation.EqvGen.trans _ _ _ hsA
      (Relation.EqvGen.symm _ _ (Relation.EqvGen.rel _ _ hs)))
  have h0 : (0 : unitInterval) ∈ A := by
    change R f (H.curry 0)
    have : H.curry 0 = f := ContinuousMap.ext fun x ↦ H.apply_zero x
    rw [this]
    exact Relation.EqvGen.refl _
  have hA : A = univ := IsClopen.eq_univ ⟨hclosed, hopen⟩ ⟨0, h0⟩
  have h1 : (1 : unitInterval) ∈ A := hA ▸ mem_univ _
  have : H.curry 1 = g := ContinuousMap.ext fun x ↦ H.apply_one x
  rw [← this]
  exact h1

end Fence

section Stong

variable {α : Type*} [PartialOrder α]

/-- On a finite poset without down beat points, a monotone map below the identity is the
identity. -/
theorem eq_of_le_self [Finite α] (hcore : ∀ x : α, ¬ IsDownBeatPoint x) {f : α → α}
    (hf : Monotone f) (hle : ∀ x, f x ≤ x) (x : α) : f x = x := by
  induction x using WellFoundedLT.induction with
  | _ x ih =>
    by_contra hne
    exact hcore x ⟨f x, lt_of_le_of_ne (hle x) hne, fun z hz ↦ (ih z hz) ▸ hf hz.le⟩

/-- On a finite poset without up beat points, a monotone map above the identity is the
identity. -/
theorem eq_of_self_le [Finite α] (hcore : ∀ x : α, ¬ IsUpBeatPoint x) {f : α → α}
    (hf : Monotone f) (hle : ∀ x, x ≤ f x) (x : α) : f x = x := by
  induction x using WellFoundedGT.induction with
  | _ x ih =>
    by_contra hne
    exact hcore x ⟨f x, lt_of_le_of_ne (hle x) (Ne.symm hne), fun z hz ↦ (ih z hz) ▸ hf hz.le⟩

variable [TopologicalSpace α] [Topology.IsUpperSet α]

/-- **Stong's theorem.** On a finite space with the topology of upper sets and without beat
points, a self-map homotopic to the identity is the identity. -/
theorem eq_id_of_homotopic [Finite α] (hcore : ∀ x : α, ¬ IsBeatPoint x) {f : C(α, α)}
    (h : f.Homotopic (ContinuousMap.id α)) : f = ContinuousMap.id α := by
  have hdown (x : α) : ¬ IsDownBeatPoint x := fun hx ↦ hcore x (Or.inl hx)
  have hup (x : α) : ¬ IsUpBeatPoint x := fun hx ↦ hcore x (Or.inr hx)
  have hmono (u : C(α, α)) : Monotone u :=
    Topology.IsUpperSet.monotone_iff_continuous.2 u.continuous
  have key : ∀ u v : C(α, α), Relation.EqvGen (fun u v : C(α, α) ↦ ∀ x, u x ≤ v x) u v →
      (u = ContinuousMap.id α ↔ v = ContinuousMap.id α) := by
    intro u v huv
    induction huv with
    | rel u v hle =>
      constructor
      · rintro rfl
        exact ContinuousMap.ext (eq_of_self_le hup (hmono v) hle)
      · rintro rfl
        exact ContinuousMap.ext (eq_of_le_self hdown (hmono u) hle)
    | refl => exact Iff.rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2
  exact (key _ _ (eqvGen_le_of_homotopic h)).2 rfl

/-- A contractible finite space with the topology of upper sets and without beat points has at
most one point. -/
theorem subsingleton_of_contractibleSpace [Finite α] (hcore : ∀ x : α, ¬ IsBeatPoint x)
    [ContractibleSpace α] : Subsingleton α := by
  obtain ⟨c, hc⟩ := id_nullhomotopic α
  have := eq_id_of_homotopic hcore hc.symm
  exact ⟨fun a b ↦ by
    have ha := DFunLike.congr_fun this a
    have hb := DFunLike.congr_fun this b
    simp only [ContinuousMap.const_apply, ContinuousMap.id_apply] at ha hb
    rw [← ha, ← hb]⟩

/-- A finite space with the topology of upper sets, without beat points and with two points, is
not contractible. -/
theorem not_contractibleSpace_of_nontrivial [Finite α] (hcore : ∀ x : α, ¬ IsBeatPoint x)
    [Nontrivial α] : ¬ ContractibleSpace α := fun _ ↦
  not_subsingleton α (subsingleton_of_contractibleSpace hcore)

end Stong

section Finsets

variable {α : Type*} [PartialOrder α]

/-- A point of a finset is a down beat point of the subposet exactly when it is a down beat
point of the finset in the relative sense. -/
theorem isDownBeatPoint_subtype_iff {s : Finset α} (x : s) :
    IsDownBeatPoint x ↔ IsDownBeatPointIn s x := by
  simp only [IsDownBeatPoint, IsDownBeatPointIn, Subtype.exists, Subtype.forall,
    Subtype.mk_le_mk, x.property, true_and]
  constructor
  · rintro ⟨y, hy, hyx, h⟩
    exact ⟨y, hy, hyx, h⟩
  · rintro ⟨y, hy, hyx, h⟩
    exact ⟨y, hy, hyx, h⟩

/-- A point of a finset is an up beat point of the subposet exactly when it is an up beat point
of the finset in the relative sense. -/
theorem isUpBeatPoint_subtype_iff {s : Finset α} (x : s) :
    IsUpBeatPoint x ↔ IsUpBeatPointIn s x := by
  simp only [IsUpBeatPoint, IsUpBeatPointIn, Subtype.exists, Subtype.forall,
    Subtype.mk_le_mk, x.property, true_and]
  constructor
  · rintro ⟨y, hy, hyx, h⟩
    exact ⟨y, hy, hyx, h⟩
  · rintro ⟨y, hy, hyx, h⟩
    exact ⟨y, hy, hyx, h⟩

/-- A finset has no beat points exactly when its subposet has none. -/
theorem hasNoBeatPointIn_iff {s : Finset α} :
    HasNoBeatPointIn s ↔ ∀ x : s, ¬ IsBeatPoint x := by
  simp only [HasNoBeatPointIn, IsBeatPoint, IsBeatPointIn, isDownBeatPoint_subtype_iff,
    isUpBeatPoint_subtype_iff, Subtype.forall]

variable [DecidableEq α]

/-- Every finset dismantles onto a finset without beat points. -/
theorem exists_dismantles_core (s : Finset α) : ∃ c, Dismantles s c ∧ HasNoBeatPointIn c := by
  induction s using Finset.strongInduction with
  | H s ih =>
    by_cases hs : HasNoBeatPointIn s
    · exact ⟨s, .refl s, hs⟩
    · simp only [HasNoBeatPointIn, not_forall, not_not] at hs
      obtain ⟨x, hx, hbeat⟩ := hs
      obtain ⟨c, hc, hcore⟩ := ih (s.erase x) (Finset.erase_ssubset hx)
      exact ⟨c, .erase hbeat hc, hcore⟩

/-- Dismantling never empties a nonempty finset. -/
theorem Dismantles.nonempty {s t : Finset α} (h : Dismantles s t) (hs : s.Nonempty) :
    t.Nonempty := by
  induction h with
  | refl s => exact hs
  | erase hx _ ih =>
    apply ih
    rcases hx with ⟨-, y, hy, hyx, -⟩ | ⟨-, y, hy, hxy, -⟩
    · exact ⟨y, Finset.mem_erase.2 ⟨hyx.ne, hy⟩⟩
    · exact ⟨y, Finset.mem_erase.2 ⟨hxy.ne', hy⟩⟩

/-- Restricting a dismantling to a subset that is both an upper and a lower set. -/
theorem Dismantles.inter {s t P : Finset α} (h : Dismantles s t)
    (hup : IsUpperSet (P : Set α)) (hlow : IsLowerSet (P : Set α)) :
    Dismantles (s ∩ P) (t ∩ P) := by
  induction h with
  | refl s => exact .refl _
  | @erase s t x hx _ ih =>
    by_cases hxP : x ∈ P
    · have heq : s.erase x ∩ P = (s ∩ P).erase x := Finset.erase_inter _ _ _
      rw [heq] at ih
      refine .erase ?_ ih
      rcases hx with ⟨hxs, y, hy, hyx, hmax⟩ | ⟨hxs, y, hy, hxy, hmin⟩
      · refine Or.inl ⟨Finset.mem_inter.2 ⟨hxs, hxP⟩, y,
          Finset.mem_inter.2 ⟨hy, hlow hyx.le hxP⟩, hyx, fun z hz hzx ↦ ?_⟩
        exact hmax z (Finset.mem_inter.1 hz).1 hzx
      · refine Or.inr ⟨Finset.mem_inter.2 ⟨hxs, hxP⟩, y,
          Finset.mem_inter.2 ⟨hy, hup hxy.le hxP⟩, hxy, fun z hz hxz ↦ ?_⟩
        exact hmin z (Finset.mem_inter.1 hz).1 hxz
    · have heq : s.erase x ∩ P = s ∩ P := by
        ext z
        simp only [Finset.mem_inter, Finset.mem_erase]
        constructor
        · rintro ⟨⟨-, hz⟩, hzP⟩
          exact ⟨hz, hzP⟩
        · rintro ⟨hz, hzP⟩
          exact ⟨⟨fun h ↦ hxP (h ▸ hzP), hz⟩, hzP⟩
      rwa [heq] at ih

/-- Intersecting a finset without beat points with an upper and lower set leaves no beat
points. -/
theorem HasNoBeatPointIn.inter {c P : Finset α} (hc : HasNoBeatPointIn c)
    (hup : IsUpperSet (P : Set α)) (hlow : IsLowerSet (P : Set α)) :
    HasNoBeatPointIn (c ∩ P) := by
  intro x hx hbeat
  obtain ⟨hxc, hxP⟩ := Finset.mem_inter.1 hx
  apply hc x hxc
  rcases hbeat with ⟨-, y, hy, hyx, hmax⟩ | ⟨-, y, hy, hxy, hmin⟩
  · exact Or.inl ⟨hxc, y, (Finset.mem_inter.1 hy).1, hyx, fun z hz hzx ↦
      hmax z (Finset.mem_inter.2 ⟨hz, hlow hzx.le hxP⟩) hzx⟩
  · exact Or.inr ⟨hxc, y, (Finset.mem_inter.1 hy).1, hxy, fun z hz hxz ↦
      hmin z (Finset.mem_inter.2 ⟨hz, hup hxz.le hxP⟩) hxz⟩

variable [TopologicalSpace α] [Topology.IsUpperSet α]

omit [DecidableEq α] in
/-- A finset without beat points whose subspace is contractible is a single point. -/
theorem HasNoBeatPointIn.eq_singleton_of_contractibleSpace {c : Finset α}
    (hc : HasNoBeatPointIn c) [ContractibleSpace c] : ∃ e, c = {e} := by
  have := subsingleton_of_contractibleSpace (hasNoBeatPointIn_iff.1 hc)
  obtain ⟨⟨e, he⟩⟩ := (inferInstance : Nonempty c)
  exact ⟨e, Finset.eq_singleton_iff_unique_mem.2 ⟨he, fun z hz ↦
    congrArg Subtype.val (Subsingleton.elim (⟨z, hz⟩ : c) ⟨e, he⟩)⟩⟩

/-- A finite subspace is contractible exactly when it dismantles to a point. -/
theorem Finset.contractibleSpace_iff_exists_dismantles (s : Finset α) :
    ContractibleSpace s ↔ ∃ e, Dismantles s {e} := by
  constructor
  · intro hs
    obtain ⟨c, hsc, hc⟩ := exists_dismantles_core s
    have : ContractibleSpace c := hsc.homotopyEquiv.symm.contractibleSpace
    obtain ⟨e, rfl⟩ := hc.eq_singleton_of_contractibleSpace
    exact ⟨e, hsc⟩
  · rintro ⟨e, h⟩
    exact h.contractibleSpace

/-- If a finite subspace dismantles onto `c` without beat points, it is contractible exactly
when `c` is a single point. -/
theorem Dismantles.contractibleSpace_iff {s c : Finset α} (h : Dismantles s c)
    (hc : HasNoBeatPointIn c) : ContractibleSpace s ↔ ∃ e, c = {e} := by
  constructor
  · intro _
    have : ContractibleSpace c := h.homotopyEquiv.symm.contractibleSpace
    exact hc.eq_singleton_of_contractibleSpace
  · rintro ⟨e, rfl⟩
    exact h.contractibleSpace

/-- A finite space with the topology of upper sets is contractible exactly when it dismantles to
a point. -/
theorem contractibleSpace_iff_exists_dismantles [Fintype α] :
    ContractibleSpace α ↔ ∃ e : α, Dismantles Finset.univ {e} :=
  univHomeomorph.contractibleSpace_iff.symm.trans
    (Finset.contractibleSpace_iff_exists_dismantles _)

/-- A finite space with the topology of upper sets dismantling onto a finset without beat
points and with at least two points is not contractible. -/
theorem not_contractibleSpace_of_dismantles [Fintype α] {c : Finset α}
    (h : Dismantles Finset.univ c) (hc : HasNoBeatPointIn c) (hcard : 1 < c.card) :
    ¬ ContractibleSpace α := by
  intro hα
  have : ContractibleSpace (Finset.univ : Finset α) := univHomeomorph.contractibleSpace
  obtain ⟨e, rfl⟩ := (h.contractibleSpace_iff hc).1 this
  simp only [Finset.card_singleton, lt_self_iff_false] at hcard

omit [DecidableEq α] in
/-- The topology of upper sets of a partial order is T₀. -/
theorem t0Space_of_isUpperSet : T0Space α :=
  t0Space_iff_inseparable α |>.2 fun _ _ h ↦ le_antisymm
    (Topology.IsUpperSet.specializes_iff_le.1 h.specializes')
    (Topology.IsUpperSet.specializes_iff_le.1 h.specializes)

omit [DecidableEq α] in
/-- A finset is clopen in the topology of upper sets when it is an upper and a lower set. -/
theorem isClopen_finset_iff {s : Finset α} :
    IsClopen (s : Set α) ↔ IsUpperSet (s : Set α) ∧ IsLowerSet (s : Set α) := by
  rw [IsClopen, Topology.IsUpperSet.isClosed_iff_isLower, Topology.IsUpperSet.isOpen_iff_isUpperSet,
    and_comm]

/-- A finite space with the topology of upper sets admits an H-space structure if one of its
clopen subspaces dismantles to a point. -/
theorem admitsHSpaceStructure_of_clopen_dismantles {s : Finset α} {e : α}
    (hup : IsUpperSet (s : Set α)) (hlow : IsLowerSet (s : Set α)) (h : Dismantles s {e}) :
    AdmitsHSpaceStructure α := by
  obtain ⟨⟨hs⟩⟩ := h.admitsHSpaceStructure
  exact ⟨⟨FiniteT0.hSpaceOfClopenSubtype (s := (s : Set α)) (isClopen_finset_iff.2 ⟨hup, hlow⟩)
    hs⟩⟩

/-- A finite space with the topology of upper sets admits an H-space structure if and only if
one of its clopen subspaces dismantles to a point. -/
theorem admitsHSpaceStructure_iff_exists_clopen_dismantles [Finite α] :
    AdmitsHSpaceStructure α ↔ ∃ (s : Finset α) (e : α),
      IsUpperSet (s : Set α) ∧ IsLowerSet (s : Set α) ∧ Dismantles s {e} := by
  constructor
  · intro h
    have := t0Space_of_isUpperSet (α := α)
    obtain ⟨x, hx⟩ := FiniteT0.exists_contractible_pathComponent h
    classical
    let s : Finset α := (Set.toFinite (pathComponent x)).toFinset
    have hcoe : (s : Set α) = pathComponent x := Set.Finite.coe_toFinset _
    have hclopen : IsClopen (s : Set α) := hcoe ▸ FiniteT0.isClopen_pathComponent x
    have h1 : ContractibleSpace (s : Set α) :=
      (Homeomorph.setCongr hcoe).contractibleSpace
    have : ContractibleSpace s := h1
    obtain ⟨e, he⟩ := (Finset.contractibleSpace_iff_exists_dismantles s).1 this
    exact ⟨s, e, (isClopen_finset_iff.1 hclopen).1, (isClopen_finset_iff.1 hclopen).2, he⟩
  · rintro ⟨s, e, hup, hlow, h⟩
    exact admitsHSpaceStructure_of_clopen_dismantles hup hlow h

/-- A point of a finset comparable with no other point of it. -/
def IsIsolatedIn (c : Finset α) (q : α) : Prop :=
  q ∈ c ∧ ∀ z ∈ c, z ≤ q ∨ q ≤ z → z = q

instance [DecidableLE α] (c : Finset α) (q : α) : Decidable (IsIsolatedIn c q) := by
  unfold IsIsolatedIn
  infer_instance

/-- If a finite space admits an H-space structure, any finset without beat points it dismantles
onto has an isolated point. -/
theorem exists_isIsolatedIn_of_admitsHSpaceStructure [Fintype α] {c : Finset α}
    (h : Dismantles Finset.univ c) (hc : HasNoBeatPointIn c) (hH : AdmitsHSpaceStructure α) :
    ∃ q, IsIsolatedIn c q := by
  obtain ⟨P, e, hup, hlow, hP⟩ := admitsHSpaceStructure_iff_exists_clopen_dismantles.1 hH
  have hPc : Dismantles P (c ∩ P) := by
    simpa only [Finset.subset_univ, inf_of_le_right] using h.inter hup hlow
  have : ContractibleSpace P := hP.contractibleSpace
  obtain ⟨q, hq⟩ := (hPc.contractibleSpace_iff (hc.inter hup hlow)).1 this
  have hqcP : q ∈ c ∩ P := hq ▸ Finset.mem_singleton_self q
  obtain ⟨hqc, hqP⟩ := Finset.mem_inter.1 hqcP
  refine ⟨q, hqc, fun z hz hcomp ↦ ?_⟩
  have hzP : z ∈ P := hcomp.elim (fun hzq ↦ hlow hzq hqP) (fun hqz ↦ hup hqz hqP)
  have : z ∈ c ∩ P := Finset.mem_inter.2 ⟨hz, hzP⟩
  rw [hq] at this
  exact Finset.mem_singleton.1 this

/-- A finite space dismantling onto a finset without beat points with no isolated point admits
no H-space structure. -/
theorem not_admitsHSpaceStructure_of_dismantles [Fintype α] {c : Finset α}
    (h : Dismantles Finset.univ c) (hc : HasNoBeatPointIn c) (hiso : ∀ q ∈ c, ¬ IsIsolatedIn c q) :
    ¬ AdmitsHSpaceStructure α := fun hH ↦ by
  obtain ⟨q, hq⟩ := exists_isIsolatedIn_of_admitsHSpaceStructure h hc hH
  exact hiso q hq.1 hq

/-- A finite space with the topology of upper sets admits an H-space structure if a finset it
dismantles onto has an isolated point. The path component of that point dismantles onto it. -/
theorem admitsHSpaceStructure_of_isIsolatedIn [Fintype α] {c : Finset α} {q : α}
    (h : Dismantles Finset.univ c) (hq : IsIsolatedIn c q) : AdmitsHSpaceStructure α := by
  classical
  let P : Finset α := (Set.toFinite (pathComponent q)).toFinset
  have hcoe : (P : Set α) = pathComponent q := Set.Finite.coe_toFinset _
  have hclopen : IsClopen (P : Set α) := hcoe ▸ FiniteT0.isClopen_pathComponent q
  obtain ⟨hup, hlow⟩ := isClopen_finset_iff.1 hclopen
  have hPc : Dismantles P (c ∩ P) := by
    simpa only [Finset.subset_univ, inf_of_le_right] using h.inter hup hlow
  have hqP : q ∈ P := by
    rw [← Finset.mem_coe, hcoe]
    exact mem_pathComponent_self q
  have hqcP : q ∈ c ∩ P := Finset.mem_inter.2 ⟨hq.1, hqP⟩
  suffices hcP : c ∩ P = {q} by
    exact admitsHSpaceStructure_of_clopen_dismantles hup hlow (hcP ▸ hPc)
  obtain ⟨r, hr, -⟩ := hPc.homotopicRel
  have hPconn : PreconnectedSpace P := by
    have : IsPreconnected (P : Set α) := hcoe ▸
      (isPathConnected_pathComponent (x := q)).isConnected.isPreconnected
    exact isPreconnected_iff_preconnectedSpace.1 this
  have hsurj : Function.Surjective r := fun a ↦ ⟨_, hr a⟩
  have hconn : PreconnectedSpace (c ∩ P : Finset α) := ⟨by
    rw [← hsurj.range_eq]
    exact isPreconnected_range r.continuous⟩
  let q' : (c ∩ P : Finset α) := ⟨q, hqcP⟩
  have hiso (w : (c ∩ P : Finset α)) (hw : q' ≤ w ∨ w ≤ q') : w = q' :=
    Subtype.ext (hq.2 w (Finset.mem_inter.1 w.property).1 hw.symm)
  have hcl : IsClopen ({q'} : Set (c ∩ P : Finset α)) := by
    refine ⟨Topology.IsUpperSet.isClosed_iff_isLower.2 ?_,
      Topology.IsUpperSet.isOpen_iff_isUpperSet.2 ?_⟩
    · intro a b hab ha
      rw [Set.mem_singleton_iff] at ha ⊢
      subst ha
      exact hiso b (Or.inr hab)
    · intro a b hab ha
      rw [Set.mem_singleton_iff] at ha ⊢
      subst ha
      exact hiso b (Or.inl hab)
  have huniv := hcl.eq_univ ⟨q', rfl⟩
  refine Finset.eq_singleton_iff_unique_mem.2 ⟨hqcP, fun z hz ↦ ?_⟩
  have : (⟨z, hz⟩ : (c ∩ P : Finset α)) ∈ ({q'} : Set (c ∩ P : Finset α)) := huniv ▸ mem_univ _
  exact congrArg Subtype.val (Set.mem_singleton_iff.1 this)

/-- **Certificate form.** If a finite space with the topology of upper sets dismantles onto a
finset `c` without beat points, it admits an H-space structure if and only if some point of `c`
is comparable with no other point of `c`. -/
theorem admitsHSpaceStructure_iff_of_dismantles_core [Fintype α] {c : Finset α}
    (h : Dismantles Finset.univ c) (hc : HasNoBeatPointIn c) :
    AdmitsHSpaceStructure α ↔ ∃ q, IsIsolatedIn c q :=
  ⟨exists_isIsolatedIn_of_admitsHSpaceStructure h hc,
    fun ⟨_, hq⟩ ↦ admitsHSpaceStructure_of_isIsolatedIn h hq⟩

end Finsets

end TopologyByExample.FinitePoset

end

end _Consolidated_011

-- Source: TopologyByExample.Slices.FiniteT0.DismantleCode
section _Consolidated_012

/-!
# Dismantling certificates on poset codes

A subset of the points of a poset code is held as a bit mask. A *dismantling certificate* lists
pairs `(x, y)`: each `x` is a beat point of the current subset, with `y` the greatest point
strictly below it (when `y < x` as labels) or the least point strictly above it (otherwise), and
is removed. The checks use the down masks of the code and a list `ups` of its up masks, checked
once against the code (`Code.upsOK`), so that every test is a bounded number of operations on
numerals and runs under `decide +kernel`.

From a dismantling of the whole space onto a subset `t` the file derives:

* the fixed-point property, from the order fixed-point property of a second code `k` matched
  with `t` by an order isomorphism given as a list of labels (`Code.embedCheck`), or directly
  when `t` is a single point;
* an H-space structure when `t` has a point comparable with no other point of `t`;
* the absence of an H-space structure when `t` has no beat point (`Code.coreCheck`) and no such
  point (`Code.noIsolated`), by Stong's description of finite H-spaces.

## Main results

* `TopologyByExample.FinitePoset.Code.dismantles_of_checkDismantle`: soundness of the
  dismantling check.
* `TopologyByExample.FinitePoset.Code.fixedPointProperty_of_core`,
  `TopologyByExample.FinitePoset.Code.fixedPointProperty_of_dismantle_point`.
* `TopologyByExample.FinitePoset.Code.admitsHSpaceStructure_of_check`,
  `TopologyByExample.FinitePoset.Code.not_admitsHSpaceStructure_of_check`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Topology

/-- A bijection that preserves and reflects the order transfers the order fixed-point
property. -/
theorem orderFixedPointProperty_of_equiv {α β : Type*} [Preorder α] [Preorder β] (e : α ≃ β)
    (he : ∀ a b, e a ≤ e b ↔ a ≤ b) (h : OrderFixedPointProperty α) :
    OrderFixedPointProperty β := by
  intro f hf
  obtain ⟨a, ha⟩ := h (fun a ↦ e.symm (f (e a))) fun a b hab ↦ by
    rw [← he, e.apply_symm_apply, e.apply_symm_apply]
    exact hf _ _ ((he a b).2 hab)
  exact ⟨e a, e.symm_apply_eq.mp ha⟩

/-- Whether every bit of `a` is a bit of `b`. -/
def subMask (a b : ℕ) : Bool := Nat.beq (Nat.land a b) a

theorem subMask_eq_true {a b : ℕ} :
    subMask a b = true ↔ ∀ j, a.testBit j = true → b.testBit j = true := by
  rw [subMask, Nat.beq_eq]
  change a &&& b = a ↔ _
  constructor
  · intro h j hj
    have := congrArg (fun m ↦ m.testBit j) h
    simp only [Nat.testBit_land, hj, Bool.true_and] at this
    exact this
  · intro h
    refine Nat.eq_of_testBit_eq fun j ↦ ?_
    rw [Nat.testBit_land]
    cases ha : a.testBit j
    · rfl
    · rw [h j ha]; rfl

/-- The bits of a conjunction of masks. -/
theorem testBit_land' (a b j : ℕ) : (Nat.land a b).testBit j = (a.testBit j && b.testBit j) :=
  Nat.testBit_land a b j

/-- The bits of `s` other than `x`, when `x` is a bit of `s`. -/
theorem testBit_xor_two_pow {s x j : ℕ} (hs : s.testBit x = true) :
    (Nat.xor s (2 ^ x)).testBit j = (s.testBit j && !decide (x = j)) := by
  change (s ^^^ 2 ^ x).testBit j = _
  rw [Nat.testBit_xor, Nat.testBit_two_pow]
  by_cases h : x = j
  · subst h
    simp only [hs, decide_true, bne_self_eq_false, Bool.not_true, Bool.and_false]
  · simp only [h, decide_false, Bool.bne_false, Bool.not_false, Bool.and_true]

/-- The bits of `m` and `s` other than `x`, when `x` is a bit of both. -/
theorem testBit_land_xor {m s x j : ℕ} (hm : m.testBit x = true) (hs : s.testBit x = true) :
    (Nat.xor (Nat.land m s) (2 ^ x)).testBit j =
      (m.testBit j && s.testBit j && !decide (x = j)) := by
  rw [testBit_xor_two_pow (by rw [testBit_land', hm, hs]; rfl), testBit_land']

namespace Code

variable (c : Code)

/-- The points of `c` whose labels are bits of the mask `m`. -/
def maskSet (m : ℕ) : Finset c.Space := Finset.univ.filter fun x ↦ m.testBit x.val = true

/-- Whether `ups` lists the up masks of the points of `c`. -/
def upsOK (ups : List ℕ) : Bool :=
  Nat.beq ups.length c.n && allIdx (fun i u ↦ Nat.beq u (c.up i)) ups 0

/-- Whether `x` is a down beat point of the points of the mask `s`, with `y` the greatest point
of `s` strictly below it. -/
def downBeat (s x y : ℕ) : Bool :=
  bit s x && bit s y && Nat.blt y x && bit (c.row x) y &&
    subMask (Nat.xor (Nat.land (c.row x) s) (2 ^ x)) (c.row y)

/-- Whether `x` is an up beat point of the points of the mask `s`, with `y` the least point of
`s` strictly above it; `ux` and `uy` are the up masks of `x` and `y`. -/
def upBeat (ux uy s x y : ℕ) : Bool :=
  bit s x && bit s y && Nat.blt x y && bit ux y &&
    subMask (Nat.xor (Nat.land ux s) (2 ^ x)) uy

/-- Whether `x` is a beat point of the points of the mask `s` with neighbour `y`: a down beat
point when `y < x` as labels, an up beat point otherwise. -/
def beatStep (ups : List ℕ) (s x y : ℕ) : Bool :=
  bif Nat.blt y x then c.downBeat s x y else upBeat (ups.getD x 0) (ups.getD y 0) s x y

/-- Whether removing the listed beat points one after another dismantles the points of the
mask `s` onto those of the mask `t`. -/
def checkDismantle (ups : List ℕ) : ℕ → List (ℕ × ℕ) → ℕ → Bool
  | s, [], t => Nat.beq s t
  | s, (x, y) :: l, t => c.beatStep ups s x y && checkDismantle ups (Nat.xor s (2 ^ x)) l t

/-- No point of `c` is the greatest element of the set `D`. -/
def noTopIn (D : ℕ) : Bool :=
  allIdx (fun y r ↦ !bit D y || !subMask D r) c.rows 0

/-- No point of `ups` is the least element of the set `U`, the masks being up masks. -/
def noBottomIn (ups : List ℕ) (U : ℕ) : Bool :=
  allIdx (fun y u ↦ !bit U y || !subMask U u) ups 0

/-- Whether the points of the mask `t` have no beat point. -/
def coreCheck (ups : List ℕ) (t : ℕ) : Bool :=
  allIdx (fun x r ↦ !bit t x || (c.noTopIn (Nat.xor (Nat.land r t) (2 ^ x)) &&
    noBottomIn ups (Nat.xor (Nat.land (ups.getD x 0) t) (2 ^ x)))) c.rows 0

/-- Whether `q` is a point of the mask `t` comparable with no other point of `t`. -/
def isolated (ups : List ℕ) (t q : ℕ) : Bool :=
  bit t q && Nat.beq (Nat.land (c.row q) t) (2 ^ q) &&
    Nat.beq (Nat.land (ups.getD q 0) t) (2 ^ q)

/-- Whether no point of the mask `t` is comparable with no other point of `t`. -/
def noIsolated (ups : List ℕ) (t : ℕ) : Bool :=
  allIdx (fun q _ ↦ !c.isolated ups t q) c.rows 0

/-- Whether the list `emb` of labels of `c` matches the points of the code `k` with the points
of the mask `t`, preserving and reflecting the order: the point `i` of `k` is the point
`emb[i]` of `c`. -/
def embedCheck (k : Code) (emb : List ℕ) (t : ℕ) : Bool :=
  Nat.beq emb.length k.n && allIdx (fun _ e ↦ Nat.blt e c.n) emb 0 &&
    Nat.beq (orIdx (fun _ e ↦ 2 ^ e) emb 0) t &&
    allIdx (fun i e ↦ allIdx (fun j f ↦ Nat.beq i j || !Nat.beq e f) emb 0) emb 0 &&
    allIdx (fun j r ↦
      let rowJ := c.row (emb.getD j 0)
      allIdx (fun i e ↦ bit r i == bit rowJ e) emb 0)
      k.rows 0

variable {c}

@[simp] theorem mem_maskSet {m : ℕ} {x : c.Space} :
    x ∈ c.maskSet m ↔ m.testBit x.val = true := by
  simp only [maskSet, Finset.mem_filter, Finset.mem_univ, true_and]

/-- The mask of all labels gives all points. -/
theorem maskSet_full : c.maskSet (2 ^ c.n - 1) = Finset.univ := by
  ext x
  simp only [mem_maskSet, Nat.testBit_two_pow_sub_one, x.lt, decide_true, Finset.mem_univ]

/-- Removing a bit removes the point. -/
theorem maskSet_xor {s : ℕ} (x : c.Space) (hs : s.testBit x.val = true) :
    c.maskSet (Nat.xor s (2 ^ x.val)) = (c.maskSet s).erase x := by
  ext z
  simp only [mem_maskSet, testBit_xor_two_pow hs, Finset.mem_erase, Bool.and_eq_true,
    Bool.not_eq_true', decide_eq_false_iff_not, ne_eq]
  constructor
  · rintro ⟨h, hne⟩
    exact ⟨fun hz ↦ hne (by rw [hz]), h⟩
  · rintro ⟨hne, h⟩
    exact ⟨h, fun hz ↦ hne (Space.ext hz.symm)⟩

/-- A mask of one label gives one point. -/
theorem maskSet_two_pow (x : c.Space) : c.maskSet (2 ^ x.val) = {x} := by
  ext z
  simp only [mem_maskSet, Nat.testBit_two_pow, decide_eq_true_eq, Finset.mem_singleton]
  exact ⟨fun h ↦ Space.ext h.symm, fun h ↦ by rw [h]⟩

theorem lt_of_bit_row {x y : ℕ} (h : (c.row x).testBit y = true) : x < c.n := by
  by_contra hx
  rw [c.row_of_le (not_lt.mp hx), Nat.zero_testBit] at h
  exact Bool.false_ne_true h

/-- The up masks of a checked list. -/
theorem getD_of_upsOK {ups : List ℕ} (h : c.upsOK ups = true) (x : c.Space) :
    ups.getD x.val 0 = c.up x.val := by
  simp only [upsOK, Bool.and_eq_true, Nat.beq_eq] at h
  have hx : x.val < ups.length := h.1 ▸ x.lt
  have := allIdx_eq_true.mp h.2 x.val hx
  rw [Nat.zero_add, Nat.beq_eq] at this
  rw [List.getD_eq_getElem _ _ hx, this]

/-- A checked list of up masks has one entry for each point. -/
theorem length_of_upsOK {ups : List ℕ} (h : c.upsOK ups = true) : ups.length = c.n := by
  simp only [upsOK, Bool.and_eq_true, Nat.beq_eq] at h
  exact h.1

/-- The bits of a checked up mask are the points above. -/
theorem testBit_getD_of_upsOK {ups : List ℕ} (h : c.upsOK ups = true) (x : c.Space) {j : ℕ} :
    (ups.getD x.val 0).testBit j = true ↔ ∃ hj : j < c.n, x ≤ (⟨j, hj⟩ : c.Space) := by
  rw [getD_of_upsOK h, testBit_up_iff]

theorem isDownBeatPointIn_of_downBeat {s x y : ℕ} (h : c.downBeat s x y = true) :
    ∃ hx : x < c.n, IsDownBeatPointIn (c.maskSet s) (⟨x, hx⟩ : c.Space) := by
  simp only [downBeat, Bool.and_eq_true, bit_eq_testBit, Nat.blt_eq] at h
  obtain ⟨⟨⟨⟨hxs, hys⟩, hyx⟩, hrow⟩, hsub⟩ := h
  have hx : x < c.n := lt_of_bit_row hrow
  have hy : y < c.n := c.lt_of_testBit_row hrow
  refine ⟨hx, by simpa using hxs, ⟨y, hy⟩, by simpa using hys, ?_, fun z hz hzx ↦ ?_⟩
  · refine lt_of_le_of_ne hrow fun he ↦ ?_
    have := congrArg Space.val he
    simp only at this
    omega
  · rw [subMask_eq_true] at hsub
    refine hsub z.val ?_
    have hzx' : z ≤ (⟨x, hx⟩ : c.Space) := hzx.le
    rw [testBit_land_xor (c.wf_spec hx).1 hxs, hzx', (mem_maskSet).mp hz]
    simp only [Bool.and_self, Bool.true_and, Bool.not_eq_eq_eq_not, Bool.not_true,
      decide_eq_false_iff_not]
    intro he
    exact hzx.ne (Space.ext he.symm)

theorem isUpBeatPointIn_of_upBeat {ups : List ℕ} (hups : c.upsOK ups = true) {s x y : ℕ}
    (hx : x < c.n) (hy : y < c.n)
    (h : upBeat (ups.getD x 0) (ups.getD y 0) s x y = true) :
    IsUpBeatPointIn (c.maskSet s) (⟨x, hx⟩ : c.Space) := by
  simp only [upBeat, Bool.and_eq_true, bit_eq_testBit, Nat.blt_eq] at h
  obtain ⟨⟨⟨⟨hxs, hys⟩, hxy⟩, hup⟩, hsub⟩ := h
  obtain ⟨_, hle⟩ := (testBit_getD_of_upsOK hups (⟨x, hx⟩ : c.Space)).mp hup
  have hxx : (ups.getD x 0).testBit x = true :=
    (testBit_getD_of_upsOK hups (⟨x, hx⟩ : c.Space)).mpr ⟨hx, le_rfl⟩
  refine ⟨by simpa using hxs, ⟨y, hy⟩, by simpa using hys, ?_, fun z hz hxz ↦ ?_⟩
  · refine lt_of_le_of_ne hle fun he ↦ ?_
    have := congrArg Space.val he
    simp only at this
    omega
  · rw [subMask_eq_true] at hsub
    have := hsub z.val ?_
    · obtain ⟨_, h⟩ := (testBit_getD_of_upsOK hups (⟨y, hy⟩ : c.Space)).mp this
      exact h
    rw [testBit_land_xor hxx hxs,
      (testBit_getD_of_upsOK hups (⟨x, hx⟩ : c.Space)).mpr ⟨z.lt, hxz.le⟩, (mem_maskSet).mp hz]
    simp only [Bool.and_self, Bool.true_and, Bool.not_eq_eq_eq_not, Bool.not_true,
      decide_eq_false_iff_not]
    intro he
    exact hxz.ne (Space.ext he)

theorem isBeatPointIn_of_beatStep {ups : List ℕ} (hups : c.upsOK ups = true) {s x y : ℕ}
    (h : c.beatStep ups s x y = true) :
    ∃ hx : x < c.n, IsBeatPointIn (c.maskSet s) (⟨x, hx⟩ : c.Space) := by
  unfold beatStep at h
  cases hyx : Nat.blt y x
  · rw [hyx, Bool.cond_false] at h
    have h' := h
    simp only [upBeat, Bool.and_eq_true, bit_eq_testBit] at h'
    obtain ⟨⟨⟨⟨-, -⟩, hxy⟩, hup⟩, -⟩ := h'
    have hx : x < c.n := by
      by_contra hx
      have : ups.getD x 0 = 0 := by
        rw [List.getD_eq_default _ _ (by rw [length_of_upsOK hups]; omega)]
      rw [this, Nat.zero_testBit] at hup
      exact Bool.false_ne_true hup
    have hy : y < c.n := by
      obtain ⟨hy, -⟩ := (testBit_getD_of_upsOK hups (⟨x, hx⟩ : c.Space)).mp hup
      exact hy
    exact ⟨hx, Or.inr (isUpBeatPointIn_of_upBeat hups hx hy h)⟩
  · rw [hyx, Bool.cond_true] at h
    obtain ⟨hx, hb⟩ := isDownBeatPointIn_of_downBeat h
    exact ⟨hx, Or.inl hb⟩

/-- **Soundness of the dismantling check.** -/
theorem dismantles_of_checkDismantle {ups : List ℕ} (hups : c.upsOK ups = true) :
    ∀ (l : List (ℕ × ℕ)) (s t : ℕ), c.checkDismantle ups s l t = true →
      Dismantles (c.maskSet s) (c.maskSet t)
  | [], s, t, h => by
    rw [checkDismantle, Nat.beq_eq] at h
    rw [h]
    exact .refl _
  | (x, y) :: l, s, t, h => by
    rw [checkDismantle, Bool.and_eq_true] at h
    obtain ⟨hx, hb⟩ := isBeatPointIn_of_beatStep hups h.1
    have ih := dismantles_of_checkDismantle hups l _ t h.2
    rw [maskSet_xor (⟨x, hx⟩ : c.Space) (mem_maskSet.mp (hb.elim (·.1) (·.1)))] at ih
    exact .erase hb ih

/-- A checked dismantling of the whole space. -/
theorem dismantles_univ {ups : List ℕ} (hups : c.upsOK ups = true) {l : List (ℕ × ℕ)} {t : ℕ}
    (h : c.checkDismantle ups (2 ^ c.n - 1) l t = true) :
    Dismantles Finset.univ (c.maskSet t) :=
  maskSet_full (c := c) ▸ dismantles_of_checkDismantle hups l _ t h

/-- **Soundness of the core check.** -/
theorem hasNoBeatPointIn_of_coreCheck {ups : List ℕ} (hups : c.upsOK ups = true) {t : ℕ}
    (h : c.coreCheck ups t = true) : HasNoBeatPointIn (c.maskSet t) := by
  have hlen : ups.length = c.n := by
    simp only [upsOK, Bool.and_eq_true, Nat.beq_eq] at hups
    exact hups.1
  intro x hx hbeat
  have hxt : t.testBit x.val = true := mem_maskSet.mp hx
  have hcx := (allIdx_points (P := fun x : c.Space ↦ t.testBit x.val = true →
      c.noTopIn (Nat.xor (Nat.land (c.row x.val) t) (2 ^ x.val)) = true ∧
      noBottomIn ups (Nat.xor (Nat.land (ups.getD x.val 0) t) (2 ^ x.val)) = true)
    fun x ↦ by
      simp only [bit_eq_testBit, Bool.or_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true,
        Bool.and_eq_true]
      cases t.testBit x.val <;> simp).mp h x hxt
  rcases hbeat with ⟨-, y, hy, hyx, hmax⟩ | ⟨-, y, hy, hxy, hmin⟩
  · have hn := hcx.1
    rw [noTopIn, allIdx_points (P := fun y : c.Space ↦
        (Nat.xor (Nat.land (c.row x.val) t) (2 ^ x.val)).testBit y.val = true →
        subMask (Nat.xor (Nat.land (c.row x.val) t) (2 ^ x.val)) (c.row y.val) = false)
      fun y ↦ by
        simp only [bit_eq_testBit, Bool.or_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true]
        cases (Nat.xor (Nat.land (c.row x.val) t) (2 ^ x.val)).testBit y.val <;> simp] at hn
    have hD (z : c.Space) :
        (Nat.xor (Nat.land (c.row x.val) t) (2 ^ x.val)).testBit z.val = true ↔
          z ∈ c.maskSet t ∧ z < x := by
      rw [testBit_land_xor (c.wf_spec x.lt).1 hxt, mem_maskSet, lt_iff_le_and_ne]
      simp only [Bool.and_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true,
        decide_eq_false_iff_not]
      constructor
      · rintro ⟨⟨hzx, hzt⟩, hne⟩
        exact ⟨hzt, hzx, fun he ↦ hne (by rw [he])⟩
      · rintro ⟨hzt, hzx, hne⟩
        exact ⟨⟨hzx, hzt⟩, fun he ↦ hne (Space.ext he.symm)⟩
    have := hn y ((hD y).mpr ⟨hy, hyx⟩)
    rw [← Bool.not_eq_true, subMask_eq_true] at this
    refine this fun j hj ↦ ?_
    have hjn : j < c.n := by
      rw [testBit_land_xor (c.wf_spec x.lt).1 hxt] at hj
      simp only [Bool.and_eq_true] at hj
      exact c.lt_of_testBit_row hj.1.1
    exact hmax ⟨j, hjn⟩ ((hD ⟨j, hjn⟩).mp hj).1 ((hD ⟨j, hjn⟩).mp hj).2
  · have hn := hcx.2
    have hxx : (ups.getD x.val 0).testBit x.val = true :=
      (testBit_getD_of_upsOK hups x).mpr ⟨x.lt, le_rfl⟩
    rw [noBottomIn, allIdx_eq_true] at hn
    have hU (z : c.Space) :
        (Nat.xor (Nat.land (ups.getD x.val 0) t) (2 ^ x.val)).testBit z.val = true ↔
          z ∈ c.maskSet t ∧ x < z := by
      rw [testBit_land_xor hxx hxt, mem_maskSet, lt_iff_le_and_ne, getD_of_upsOK hups]
      simp only [Bool.and_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true,
        decide_eq_false_iff_not, testBit_up_iff_le]
      constructor
      · rintro ⟨⟨hxz, hzt⟩, hne⟩
        exact ⟨hzt, hxz, fun he ↦ hne (by rw [he])⟩
      · rintro ⟨hzt, hxz, hne⟩
        exact ⟨⟨hxz, hzt⟩, fun he ↦ hne (Space.ext he)⟩
    have hyl : y.val < ups.length := hlen ▸ y.lt
    have := hn y.val hyl
    rw [Nat.zero_add, ← List.getD_eq_getElem _ 0 hyl] at this
    simp only [bit_eq_testBit, Bool.or_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true] at this
    rcases this with h1 | h1
    · rw [(hU y).mpr ⟨hy, hxy⟩] at h1
      exact Bool.false_ne_true h1.symm
    · rw [← Bool.not_eq_true, subMask_eq_true] at h1
      refine h1 fun j hj ↦ ?_
      have hjn : j < c.n := by
        rw [testBit_land_xor hxx hxt] at hj
        simp only [Bool.and_eq_true] at hj
        exact ((testBit_getD_of_upsOK hups x).mp hj.1.1).1
      rw [testBit_getD_of_upsOK hups y]
      exact ⟨hjn, hmin ⟨j, hjn⟩ ((hU ⟨j, hjn⟩).mp hj).1 ((hU ⟨j, hjn⟩).mp hj).2⟩

theorem isolated_iff {ups : List ℕ} (hups : c.upsOK ups = true) (t : ℕ) (q : c.Space) :
    c.isolated ups t q.val = true ↔ IsIsolatedIn (c.maskSet t) q := by
  simp only [isolated, Bool.and_eq_true, bit_eq_testBit, Nat.beq_eq, IsIsolatedIn, mem_maskSet]
  have hrow (j : ℕ) : (Nat.land (c.row q.val) t).testBit j = true ↔
      ∃ hj : j < c.n, (⟨j, hj⟩ : c.Space) ≤ q ∧ t.testBit j = true := by
    change (c.row q.val &&& t).testBit j = true ↔ _
    rw [Nat.testBit_land, Bool.and_eq_true, testBit_row_iff]
    exact ⟨fun ⟨⟨hj, h⟩, h'⟩ ↦ ⟨hj, h, h'⟩, fun ⟨hj, h, h'⟩ ↦ ⟨⟨hj, h⟩, h'⟩⟩
  have hup (j : ℕ) : (Nat.land (ups.getD q.val 0) t).testBit j = true ↔
      ∃ hj : j < c.n, q ≤ (⟨j, hj⟩ : c.Space) ∧ t.testBit j = true := by
    change (ups.getD q.val 0 &&& t).testBit j = true ↔ _
    rw [Nat.testBit_land, Bool.and_eq_true, testBit_getD_of_upsOK hups]
    exact ⟨fun ⟨⟨hj, h⟩, h'⟩ ↦ ⟨hj, h, h'⟩, fun ⟨hj, h, h'⟩ ↦ ⟨⟨hj, h⟩, h'⟩⟩
  constructor
  · rintro ⟨⟨hq, hd⟩, hu⟩
    refine ⟨hq, fun z hz hc ↦ ?_⟩
    rcases hc with hc | hc
    · have := (hrow z.val).mpr ⟨z.lt, hc, hz⟩
      rw [hd, Nat.testBit_two_pow, decide_eq_true_eq] at this
      exact Space.ext this.symm
    · have := (hup z.val).mpr ⟨z.lt, hc, hz⟩
      rw [hu, Nat.testBit_two_pow, decide_eq_true_eq] at this
      exact Space.ext this.symm
  · rintro ⟨hq, h⟩
    refine ⟨⟨hq, Nat.eq_of_testBit_eq fun j ↦ ?_⟩, Nat.eq_of_testBit_eq fun j ↦ ?_⟩
    · rw [Nat.testBit_two_pow]
      by_cases hj : (Nat.land (c.row q.val) t).testBit j = true
      · obtain ⟨hjn, hle, hjt⟩ := (hrow j).mp hj
        have := h ⟨j, hjn⟩ hjt (Or.inl hle)
        rw [hj, show q.val = j from congrArg Space.val this.symm]
        simp only [decide_true]
      · rw [Bool.not_eq_true] at hj
        rw [hj]
        symm
        rw [decide_eq_false_iff_not]
        rintro rfl
        exact absurd ((hrow q.val).mpr ⟨q.lt, le_rfl, hq⟩) (by rw [hj]; decide)
    · rw [Nat.testBit_two_pow]
      by_cases hj : (Nat.land (ups.getD q.val 0) t).testBit j = true
      · obtain ⟨hjn, hle, hjt⟩ := (hup j).mp hj
        have := h ⟨j, hjn⟩ hjt (Or.inr hle)
        rw [hj, show q.val = j from congrArg Space.val this.symm]
        simp only [decide_true]
      · rw [Bool.not_eq_true] at hj
        rw [hj]
        symm
        rw [decide_eq_false_iff_not]
        rintro rfl
        exact absurd ((hup q.val).mpr ⟨q.lt, le_rfl, hq⟩) (by rw [hj]; decide)

/-- An order isomorphism from a checked embedding. -/
theorem exists_equiv_of_embedCheck {k : Code} {emb : List ℕ} {t : ℕ}
    (h : c.embedCheck k emb t = true) :
    ∃ e : k.Space ≃ c.maskSet t, ∀ a b, e a ≤ e b ↔ a ≤ b := by
  simp only [embedCheck, Bool.and_eq_true, Nat.beq_eq] at h
  obtain ⟨⟨⟨⟨hlen, hlt⟩, hor⟩, hnd⟩, hord⟩ := h
  have hlt' (i : ℕ) (hi : i < emb.length) : emb[i] < c.n := by
    have := allIdx_eq_true.mp hlt i hi
    simpa only [gt_iff_lt, Nat.blt_eq] using this
  have hmem (a : k.Space) : (emb.getD a.val 0) < c.n ∧
      t.testBit (emb.getD a.val 0) = true := by
    have ha : a.val < emb.length := hlen ▸ a.lt
    rw [List.getD_eq_getElem _ _ ha]
    refine ⟨hlt' _ ha, ?_⟩
    rw [← hor, testBit_orIdx]
    exact ⟨a.val, ha, by simp only [Nat.testBit_two_pow_self]⟩
  let f : k.Space → c.maskSet t := fun a ↦
    ⟨⟨emb.getD a.val 0, (hmem a).1⟩, mem_maskSet.mpr (hmem a).2⟩
  have hf (a b : k.Space) : f a ≤ f b ↔ a ≤ b := by
    change (c.row (emb.getD b.val 0)).testBit (emb.getD a.val 0) = true ↔
      (k.row b.val).testBit a.val = true
    have hb := allIdx_eq_true.mp hord b.val b.lt
    rw [Nat.zero_add, ← k.row_eq_getElem b.lt] at hb
    have ha : a.val < emb.length := hlen ▸ a.lt
    have := allIdx_eq_true.mp hb a.val ha
    rw [Nat.zero_add, beq_iff_eq, bit_eq_testBit, bit_eq_testBit,
      ← List.getD_eq_getElem _ 0 ha] at this
    rw [this]
  have hinj : Function.Injective f := by
    intro a b hab
    have hv : emb.getD a.val 0 = emb.getD b.val 0 := congrArg (fun x ↦ x.val.val) hab
    have ha : a.val < emb.length := hlen ▸ a.lt
    have hb : b.val < emb.length := hlen ▸ b.lt
    have := allIdx_eq_true.mp (allIdx_eq_true.mp hnd a.val ha) b.val hb
    simp only [Nat.zero_add, Bool.or_eq_true, Nat.beq_eq, Bool.not_eq_eq_eq_not,
      Bool.not_true] at this
    rcases this with h | h
    · exact Space.ext h
    · rw [List.getD_eq_getElem _ _ ha, List.getD_eq_getElem _ _ hb] at hv
      rw [hv] at h
      simp only [Nat.beq_refl, Bool.true_eq_false] at h
  have hsurj : Function.Surjective f := by
    rintro ⟨x, hx⟩
    have := mem_maskSet.mp hx
    rw [← hor, testBit_orIdx] at this
    obtain ⟨i, hi, hb⟩ := this
    rw [Nat.testBit_two_pow, decide_eq_true_eq] at hb
    refine ⟨⟨i, hlen ▸ hi⟩, Subtype.ext (Space.ext ?_)⟩
    change emb.getD i 0 = x.val
    rw [List.getD_eq_getElem _ _ hi, hb]
  exact ⟨Equiv.ofBijective f ⟨hinj, hsurj⟩, hf⟩

/-- **The fixed-point property from a dismantling onto a matched code.** -/
theorem fixedPointProperty_of_core {ups : List ℕ} (hups : c.upsOK ups = true)
    {l : List (ℕ × ℕ)} {t : ℕ} (hd : c.checkDismantle ups (2 ^ c.n - 1) l t = true)
    {k : Code} {emb : List ℕ} (he : c.embedCheck k emb t = true)
    (hk : OrderFixedPointProperty k.Space) : FixedPointProperty c.Space := by
  rw [fixedPointProperty_iff_of_dismantles (dismantles_univ hups hd)]
  obtain ⟨e, he⟩ := exists_equiv_of_embedCheck he
  exact orderFixedPointProperty_of_equiv e he hk

/-- **The fixed-point property from a dismantling onto a point.** -/
theorem fixedPointProperty_of_dismantle_point {ups : List ℕ} (hups : c.upsOK ups = true)
    {l : List (ℕ × ℕ)} {q : ℕ} (hq : q < c.n)
    (hd : c.checkDismantle ups (2 ^ c.n - 1) l (2 ^ q) = true) : FixedPointProperty c.Space := by
  have := dismantles_univ hups hd
  rw [show q = (⟨q, hq⟩ : c.Space).val from rfl, maskSet_two_pow] at this
  exact fixedPointProperty_of_dismantles this

/-- **An H-space structure from a dismantling onto a set with an isolated point.** -/
theorem admitsHSpaceStructure_of_check {ups : List ℕ} (hups : c.upsOK ups = true)
    {l : List (ℕ × ℕ)} {t q : ℕ} (hd : c.checkDismantle ups (2 ^ c.n - 1) l t = true)
    (hq : c.isolated ups t q = true) : AdmitsHSpaceStructure c.Space := by
  have hqn : q < c.n := by
    simp only [isolated, Bool.and_eq_true, Nat.beq_eq] at hq
    have := congrArg (fun m ↦ m.testBit q) hq.1.2
    simp only [Nat.testBit_two_pow_self] at this
    change (c.row q &&& t).testBit q = true at this
    rw [Nat.testBit_land, Bool.and_eq_true] at this
    exact lt_of_bit_row this.1
  exact admitsHSpaceStructure_of_isIsolatedIn (dismantles_univ hups hd)
    ((isolated_iff hups t ⟨q, hqn⟩).mp hq)

/-- **No H-space structure from a dismantling onto a core without isolated points.** -/
theorem not_admitsHSpaceStructure_of_check {ups : List ℕ} (hups : c.upsOK ups = true)
    {l : List (ℕ × ℕ)} {t : ℕ} (hd : c.checkDismantle ups (2 ^ c.n - 1) l t = true)
    (hc : c.coreCheck ups t = true) (hn : c.noIsolated ups t = true) :
    ¬AdmitsHSpaceStructure c.Space := by
  refine not_admitsHSpaceStructure_of_dismantles (dismantles_univ hups hd)
    (hasNoBeatPointIn_of_coreCheck hups hc) fun q _ hq ↦ ?_
  rw [noIsolated, allIdx_points (P := fun q : c.Space ↦ c.isolated ups t q.val = false)
    fun q ↦ by simp only [Bool.not_eq_eq_eq_not, Bool.not_true]] at hn
  rw [← isolated_iff hups, hn q] at hq
  exact Bool.false_ne_true hq

end Code

end TopologyByExample.FinitePoset

end

end _Consolidated_012

-- Source: TopologyByExample.Slices.FiniteT0.Symmetry
section _Consolidated_013

/-!
# Fixed-point-free homeomorphisms of completely normal semiregular finite spaces

Let `X` be a finite T₀ space that is completely normal and semiregular, ordered by
specialization. If `X` is not discrete, choose a point `p` that is maximal among the points that
are not maximal. Semiregularity gives two distinct points `c` and `d` above `p`, both maximal.
Complete normality makes the points below any point a chain, so every point strictly below `c`
or `d` lies below `p`, and the transposition of `c` and `d` is a homeomorphism.

A fixed-point-free homeomorphism `σ` commuting with this transposition sends `c` to `d`. Then
`σ p` lies strictly below `d`, hence below `p`. An order automorphism of a finite poset that moves
a point downwards fixes it, which contradicts the choice of `σ`.

## Main results

* `TopologyByExample.FinitePoset.PreservesOrder.eq_of_apply_le`: an order automorphism of a
  finite poset fixes every point that it does not move upwards.
* `TopologyByExample.FinitePoset.discreteTopology_of_not_homeomorphismFixedPointProperty`:
  a completely normal, semiregular finite T₀ space with an abelian homeomorphism group and a
  fixed-point-free homeomorphism is discrete.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Topology

section Order

variable {α : Type*} [PartialOrder α]

/-- An order automorphism of a finite poset fixes every point that it sends below itself. -/
theorem PreservesOrder.eq_of_apply_le [Finite α] {e : Equiv.Perm α} (he : PreservesOrder e)
    {p : α} (hp : e p ≤ p) : e p = p := by
  have hiter (q : α) (hq : e q ≤ q) (m : ℕ) : (e ^ m) q ≤ q := by
    induction m with
    | zero => simp only [pow_zero, Equiv.Perm.coe_one, id_eq, Std.le_refl]
    | succ m ih =>
      rw [pow_succ', Equiv.Perm.mul_apply]
      exact ((he _ _).2 ih).trans hq
  obtain ⟨k, hk⟩ : ∃ k, orderOf e = k + 1 :=
    Nat.exists_eq_succ_of_ne_zero (orderOf_pos e).ne'
  have hcycle : (e ^ (k + 1)) p = p := by
    rw [← hk, pow_orderOf_eq_one, Equiv.Perm.one_apply]
  rw [pow_succ, Equiv.Perm.mul_apply] at hcycle
  have hle := hiter (e p) ((he _ _).2 hp) k
  rw [hcycle] at hle
  exact hp.antisymm hle

/-- In a finite poset where any two points below a common point are comparable and the
semiregularity test holds, commuting order automorphisms together with a fixed-point-free one
force the order to be trivial. -/
theorem eq_of_le_of_fixedPointFree [Finite α]
    (hcn : ∀ x a b : α, a ≤ x → b ≤ x → a ≤ b ∨ b ≤ a)
    (hsr : ∀ x y : α, (∀ z, y ≤ z → ∃ w, x ≤ w ∧ z ≤ w) → x ≤ y)
    (hcomm : OrderAutomorphismsCommute α) {σ : Equiv.Perm α} (hσ : PreservesOrder σ)
    (hfree : ∀ a, σ a ≠ a) (a b : α) (hab : a ≤ b) : a = b := by
  classical
  by_contra hne
  obtain ⟨p, -, hp⟩ := Finite.exists_le_maximal (p := fun x : α ↦ ¬ IsMax x) (a := a)
    (not_isMax_iff.2 ⟨b, hab.lt_of_ne hne⟩)
  have hmax (q : α) (hpq : p < q) : IsMax q := by
    by_contra hq
    exact hpq.not_ge (hp.2 hq hpq.le)
  have hbelow (c : α) (hpc : p < c) (z : α) (hzc : z < c) : z ≤ p := by
    rcases hcn c z p hzc.le hpc.le with h | h
    · exact h
    · rcases h.eq_or_lt with h | h
      · exact h.ge
      · exact absurd hzc ((hmax z h).not_lt)
  obtain ⟨c, hpc⟩ := not_isMax_iff.1 hp.1
  obtain ⟨d, hpd, hdc⟩ : ∃ d, p < d ∧ d ≠ c := by
    by_contra! h
    refine hpc.not_ge (hsr c p fun z hz ↦ ⟨c, le_rfl, ?_⟩)
    rcases hz.eq_or_lt with rfl | hz
    · exact hpc.le
    · exact (h z hz).le
  have hmono (x y : α) (hxy : x ≤ y) : Equiv.swap c d x ≤ Equiv.swap c d y := by
    by_cases hxc : x = c
    · rw [hxc] at hxy ⊢
      rw [← (hmax c hpc).eq_of_le hxy]
    by_cases hxd : x = d
    · rw [hxd] at hxy ⊢
      rw [← (hmax d hpd).eq_of_le hxy]
    rw [Equiv.swap_apply_of_ne_of_ne hxc hxd]
    by_cases hyc : y = c
    · rw [hyc] at hxy ⊢
      rw [Equiv.swap_apply_left]
      exact (hbelow c hpc x (hxy.lt_of_ne hxc)).trans hpd.le
    by_cases hyd : y = d
    · rw [hyd] at hxy ⊢
      rw [Equiv.swap_apply_right]
      exact (hbelow d hpd x (hxy.lt_of_ne hxd)).trans hpc.le
    rwa [Equiv.swap_apply_of_ne_of_ne hyc hyd]
  have hτ : PreservesOrder (Equiv.swap c d) := fun x y ↦
    ⟨fun h ↦ by simpa only [Equiv.swap_apply_self] using hmono _ _ h, hmono x y⟩
  have hσc : σ c = d := by
    by_contra h
    have hc := hcomm σ (Equiv.swap c d) hσ hτ c
    rw [Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne (hfree c) h] at hc
    exact hdc (σ.injective hc)
  have hσp : σ p < d := by
    rw [← hσc]
    exact ((hσ p c).2 hpc.le).lt_of_ne fun h ↦ hpc.ne (σ.injective h)
  exact hfree p (hσ.eq_of_apply_le (hbelow d hpd _ hσp))

end Order

/-- A completely normal, semiregular finite T₀ space with an abelian homeomorphism group and a
homeomorphism without fixed points is discrete. -/
theorem discreteTopology_of_not_homeomorphismFixedPointProperty
    (X : Type*) [TopologicalSpace X] [Finite X] [T0Space X] [CompletelyNormalSpace X]
    [SemiregularSpace X] [AbelianHomeomorphismGroup X]
    (h : ¬ HomeomorphismFixedPointProperty X) : DiscreteTopology X := by
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  rw [homeomorphismFixedPointProperty_iff] at h
  simp only [OrderAutomorphismFixedPointProperty, not_forall, not_exists] at h
  obtain ⟨σ, hσ, hfree⟩ := h
  exact FiniteT0.discreteTopology_iff_le_eq.2 fun a b hab ↦ eq_of_le_of_fixedPointFree
    (FiniteT0.completelyNormalSpace_iff_comparable_below.1 ‹_›)
    (FiniteT0.semiregularSpace_iff_common_upper_bounds.1 ‹_›)
    (abelianHomeomorphismGroup_iff.1 ‹_›) hσ hfree a b hab

end TopologyByExample.FinitePoset

end

end _Consolidated_013

-- Source: TopologyByExample.Slices.FiniteT0.MapSearchOrder
section _Consolidated_014

/-!
# Map properties of finite posets from search certificates

Let `α` be a partial order identified with the relation read from the blocks of a
`MapSearch.Problem` by an equivalence `e : α ≃ Fin P.n` (`IsModel`). This file turns checked
certificates into the order-theoretic map properties of `Slices/FiniteT0/Maps.lean`.

* The fixed-point property: a monotone self-map `φ` with `a ≤ φ a` or `φ a ≤ a` has a fixed
  point (iterate), so a fixed-point-free monotone map sends every point to an incomparable
  one. A certificate from the state of incomparable points (`incomparableState`), with no
  accepted maps, proves `OrderFixedPointProperty α`.
* Automorphisms: an order automorphism preserves the numbers of points below and above each
  point, so it lies in `degreeState`. A strict certificate from that state shows every
  automorphism is one of the accepted maps, given as lists of images. Rigidity, commutation
  and the fixed-point property for automorphisms then reduce to finite checks on the accepted
  maps. A strict certificate from `hfppState`, with no
  accepted maps, proves the fixed-point property for automorphisms directly.
* The negations follow from explicit maps: a monotone map without fixed points, or
  automorphisms that move a point, move every point, or fail to commute.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.MapSearch

/-! ### Masks, counts and lists -/

/-- The mask of the points `v < k` satisfying `p`. -/
def maskOf (p : ℕ → Bool) (k : ℕ) : ℕ :=
  k.rec 0 fun v ih ↦ Nat.lor ih (cond (p v) (Nat.shiftLeft 1 v) 0)

theorem testBit_maskOf (p : ℕ → Bool) (b : ℕ) :
    ∀ k, (maskOf p k).testBit b = (decide (b < k) && p b)
  | 0 => by simp only [maskOf, Nat.shiftLeft_eq', cond_eq_ite, Nat.lor_eq, Nat.rec_zero,
      Nat.zero_testBit, not_lt_zero, decide_false, Bool.false_and]
  | k + 1 => by
    change (maskOf p k ||| cond (p k) (1 <<< k) 0).testBit b = _
    rw [Nat.testBit_or, testBit_maskOf p b k]
    by_cases h : b = k
    · subst h
      cases p b <;> simp [Nat.one_shiftLeft]
    · have : (cond (p k) (1 <<< k) 0).testBit b = false := by
        cases p k <;> simp [Nat.one_shiftLeft, Ne.symm h]
      rw [this, Bool.or_false]
      by_cases h' : b < k
      · simp only [h', decide_true, Bool.true_and, Nat.lt_succ_of_lt h']
      · simp only [h', decide_false, Bool.false_and, show ¬b < k + 1 by omega]

/-- The number of bits of `m` below `k`. -/
def pcBelow (m k : ℕ) : ℕ := popc k m

theorem pcBelow_eq_card (m k : ℕ) :
    pcBelow m k = ((Finset.range k).filter fun b ↦ m.testBit b = true).card :=
  popc_eq_card k m

/-- Whether `p i (l[i])` holds for every entry of `l`, indices counted from `k`. -/
def listAll (p : ℕ → ℕ → Bool) : ℕ → List ℕ → Bool
  | _, [] => true
  | k, a :: l => p k a && listAll p (k + 1) l

theorem listAll_sound {p : ℕ → ℕ → Bool} :
    ∀ {k : ℕ} {l : List ℕ}, listAll p k l = true → ∀ i < l.length, p (k + i) (getL l i) = true
  | _, [], _, i, hi => absurd hi (Nat.not_lt_zero i)
  | k, a :: l, h, i, hi => by
    rw [listAll, Bool.and_eq_true] at h
    cases i with
    | zero => exact h.1
    | succ i =>
      have := listAll_sound h.2 i (by simpa using hi)
      rwa [show k + 1 + i = k + (i + 1) by omega] at this

theorem exists_of_natAll_eq_false {p : ℕ → Bool} :
    ∀ {k : ℕ}, natAll p k = false → ∃ i < k, p i = false
  | 0, h => by simp only [natAll, Bool.true_eq_false] at h
  | k + 1, h => by
    rw [natAll, Bool.and_eq_false_iff] at h
    rcases h with h | h
    · exact ⟨k, Nat.lt_succ_self k, h⟩
    · obtain ⟨i, hi, hp⟩ := exists_of_natAll_eq_false h
      exact ⟨i, Nat.lt_succ_of_lt hi, hp⟩

namespace Problem

variable (P : Problem)

/-- The state of the points incomparable with each point. -/
def incomparableState : ℕ :=
  buildState P.n (fun x ↦ Nat.xor (full P.n) (Nat.lor (blk P.n P.downs x) (blk P.n P.ups x))) P.n

/-- The numbers of points below the points, as blocks. -/
def downDegrees : ℕ := buildState P.n (fun v ↦ pcBelow (blk P.n P.downs v) P.n) P.n

/-- The numbers of points above the points, as blocks. -/
def upDegrees : ℕ := buildState P.n (fun v ↦ pcBelow (blk P.n P.ups v) P.n) P.n

/-- The points with as many points below and above them as the point `x`. -/
def degreeClass (x : ℕ) : ℕ :=
  maskOf (fun v ↦ Nat.beq (blk P.n P.downDegrees v) (blk P.n P.downDegrees x) &&
    Nat.beq (blk P.n P.upDegrees v) (blk P.n P.upDegrees x)) P.n

/-- The state of the points with the same numbers of points below and above. -/
def degreeState : ℕ := buildState P.n P.degreeClass P.n

/-- The state of the points incomparable with each point and with the same numbers of points
below and above. -/
def hfppState : ℕ :=
  buildState P.n (fun x ↦ Nat.land (P.degreeClass x)
    (Nat.xor (full P.n) (Nat.lor (blk P.n P.downs x) (blk P.n P.ups x)))) P.n

/-- Whether every accepted map is the identity. -/
def acceptedIdentity : Bool :=
  P.accepted.all fun g ↦ natAll (fun i ↦ Nat.beq (getL g i) i) P.n

/-- Whether the accepted maps commute. -/
def acceptedCommute : Bool :=
  P.accepted.all fun g ↦ P.accepted.all fun h ↦
    natAll (fun i ↦ Nat.beq (getL g (getL h i)) (getL h (getL g i))) P.n

/-- Whether every accepted map has a fixed point. -/
def acceptedFixPoints : Bool :=
  P.accepted.all fun g ↦ !natAll (fun i ↦ !Nat.beq (getL g i) i) P.n

/-- Whether `g` lists `n` images, all points. -/
def isMap (g : List ℕ) : Bool :=
  Nat.beq g.length P.n && listAll (fun _ v ↦ Nat.blt v P.n) 0 g

/-- Whether the map `g` preserves the order. -/
def monotoneMap (g : List ℕ) : Bool :=
  listAll (fun j gj ↦ listAll (fun i gi ↦ !bit (blk P.n P.downs j) i ||
    bit (blk P.n P.downs gj) gi) 0 g) 0 g

/-- Whether `g` is a monotone map without fixed points. -/
def isFreeMap (g : List ℕ) : Bool :=
  P.isMap g && P.monotoneMap g && listAll (fun i gi ↦ !Nat.beq gi i) 0 g

/-- Whether `g` is an injective map that preserves and reflects the order. -/
def isAutMap (g : List ℕ) : Bool :=
  P.isMap g &&
    listAll (fun j gj ↦ listAll (fun i gi ↦ Nat.beq i j || !Nat.beq gi gj) 0 g) 0 g &&
    listAll (fun j gj ↦ listAll (fun i gi ↦ !xor (bit (blk P.n P.downs j) i)
      (bit (blk P.n P.downs gj) gi)) 0 g) 0 g

/-! ### Models -/

instance (i j : ℕ) : Decidable (P.Rel i j) :=
  inferInstanceAs (Decidable ((blk P.n P.downs j).testBit i = true))

variable {P} in
theorem blk_downDegrees {i : ℕ} (hi : i < P.n) :
    blk P.n P.downDegrees i =
      ((Finset.range P.n).filter fun b ↦ P.Rel b i).card &&& full P.n := by
  apply Nat.eq_of_testBit_eq
  intro b
  rw [downDegrees, testBit_blk_buildState, decide_eq_true hi, Bool.and_true, pcBelow_eq_card,
    Nat.testBit_and, testBit_full, Bool.and_comm]
  rfl

variable {P} in
theorem blk_upDegrees {S : ℕ} {tokens : List ℕ} (h : P.run S tokens = true) {i : ℕ}
    (hi : i < P.n) :
    blk P.n P.upDegrees i =
      ((Finset.range P.n).filter fun b ↦ P.Rel i b).card &&& full P.n := by
  apply Nat.eq_of_testBit_eq
  intro b
  rw [upDegrees, testBit_blk_buildState, decide_eq_true hi, Bool.and_true, pcBelow_eq_card,
    Nat.testBit_and, testBit_full, Bool.and_comm]
  congr 3
  apply Finset.filter_congr
  intro c hc
  rw [Finset.mem_range] at hc
  rw [ups_spec_of_run h hi hc]
  rfl

variable {α : Type*} [PartialOrder α] (e : α ≃ Fin P.n)

/-- The equivalence `e` identifies the order of `α` with the relation read from the blocks. -/
def IsModel : Prop := ∀ a b : α, a ≤ b ↔ P.Rel (e a) (e b)

/-- A self-map of `α` as a map of point indices. -/
def toNat (φ : α → α) (i : ℕ) : ℕ := if h : i < P.n then (e (φ (e.symm ⟨i, h⟩)) : ℕ) else 0

variable {P e}

omit [PartialOrder α] in
theorem toNat_apply (φ : α → α) (a : α) : P.toNat e φ (e a) = e (φ a) := by
  simp only [toNat, Fin.is_lt, ↓reduceDIte, Fin.eta, Equiv.symm_apply_apply]

omit [PartialOrder α] in
theorem toNat_lt (φ : α → α) {i : ℕ} (hi : i < P.n) : P.toNat e φ i < P.n := by
  simp only [toNat, hi, ↓reduceDIte, Fin.is_lt]

omit [PartialOrder α] in
theorem exists_eq_of_lt {i : ℕ} (hi : i < P.n) : ∃ a : α, (e a : ℕ) = i :=
  ⟨e.symm ⟨i, hi⟩, by simp only [Equiv.apply_symm_apply]⟩

/-- With a model, the relation between points is that of `α`, transported. -/
theorem rel_iff (he : P.IsModel e) (a b : α) : P.Rel (e a) (e b) ↔ a ≤ b := (he a b).symm

section Run

variable {S : ℕ} {tokens : List ℕ} (h : P.run S tokens = true) (he : P.IsModel e)
include h he

theorem admissible_of_monotone (hs : P.strict = false) {φ : α → α}
    (hφ : ∀ a b, a ≤ b → φ a ≤ φ b) : P.Admissible (P.toNat e φ) where
  lt _ hi := toNat_lt φ hi
  mono i j hij := by
    obtain ⟨hi, hj⟩ := rel_lt_of_run h hij
    obtain ⟨a, rfl⟩ := exists_eq_of_lt (e := e) hi
    obtain ⟨b, rfl⟩ := exists_eq_of_lt (e := e) hj
    rw [toNat_apply, toNat_apply, rel_iff he] at *
    exact hφ a b hij
  reflect hs' := absurd (hs.symm.trans hs') (by decide)
  inj hs' := absurd (hs.symm.trans hs') (by decide)

theorem admissible_of_preservesOrder {σ : Equiv.Perm α} (hσ : PreservesOrder σ) :
    P.Admissible (P.toNat e σ) where
  lt _ hi := toNat_lt σ hi
  mono i j hij := by
    obtain ⟨hi, hj⟩ := rel_lt_of_run h hij
    obtain ⟨a, rfl⟩ := exists_eq_of_lt (e := e) hi
    obtain ⟨b, rfl⟩ := exists_eq_of_lt (e := e) hj
    rw [toNat_apply, toNat_apply, rel_iff he] at *
    exact (hσ a b).mpr hij
  reflect _ i j hi hj hij := by
    obtain ⟨a, rfl⟩ := exists_eq_of_lt (e := e) hi
    obtain ⟨b, rfl⟩ := exists_eq_of_lt (e := e) hj
    rw [toNat_apply, toNat_apply, rel_iff he] at *
    exact (hσ a b).mp hij
  inj _ i j hi hj hij := by
    obtain ⟨a, rfl⟩ := exists_eq_of_lt (e := e) hi
    obtain ⟨b, rfl⟩ := exists_eq_of_lt (e := e) hj
    rw [toNat_apply, toNat_apply, Fin.val_inj, e.apply_eq_iff_eq, σ.apply_eq_iff_eq] at hij
    rw [hij]

/-- Bit `b` of block `x` of `ups`, for points `x` and `b`, is the relation `x ≤ b`. -/
theorem testBit_ups (a b : α) :
    (blk P.n P.ups (e a)).testBit (e b) = true ↔ a ≤ b := by
  rw [ups_spec_of_run h (e a).isLt (e b).isLt, he]
  rfl

omit h in
theorem testBit_downs (a b : α) :
    (blk P.n P.downs (e a)).testBit (e b) = true ↔ b ≤ a := by
  rw [he]
  rfl

end Run

/-! ### The fixed-point property -/

/-- A monotone self-map of a finite partial order that moves some point up has a fixed point. -/
theorem exists_fixed_of_le_apply [Finite α] {φ : α → α} (hφ : ∀ a b, a ≤ b → φ a ≤ φ b) {a : α}
    (ha : a ≤ φ a) : ∃ b, φ b = b := by
  obtain ⟨m, -, hm⟩ := Finite.exists_le_maximal (p := fun y : α ↦ y ≤ φ y) ha
  exact ⟨m, le_antisymm (hm.2 (hφ _ _ hm.1) hm.1) hm.1⟩

/-- A monotone self-map of a finite partial order that moves some point down has a fixed
point. -/
theorem exists_fixed_of_apply_le [Finite α] {φ : α → α} (hφ : ∀ a b, a ≤ b → φ a ≤ φ b)
    {a : α} (ha : φ a ≤ a) : ∃ b, φ b = b :=
  exists_fixed_of_le_apply (α := αᵒᵈ) (φ := φ) (fun a b h ↦ hφ b a h) ha

/-- **The fixed-point property from a certificate.** -/
theorem orderFixedPointProperty_of_run (he : P.IsModel e) (hs : P.strict = false)
    (hacc : P.accepted = []) {tokens : List ℕ} (h : P.run P.incomparableState tokens = true) :
    OrderFixedPointProperty α := by
  have : Finite α := Finite.of_equiv _ e.symm
  intro φ hφ
  by_contra hfree
  push Not at hfree
  have hinc (a : α) : ¬a ≤ φ a ∧ ¬φ a ≤ a := by
    refine ⟨fun ha ↦ ?_, fun ha ↦ ?_⟩
    · obtain ⟨b, hb⟩ := exists_fixed_of_le_apply hφ ha
      exact hfree b hb
    · obtain ⟨b, hb⟩ := exists_fixed_of_apply_le hφ ha
      exact hfree b hb
  have hS : Sat P.n P.incomparableState (P.toNat e φ) := by
    intro i hi
    obtain ⟨a, rfl⟩ := exists_eq_of_lt (e := e) hi
    rw [incomparableState, testBit_blk_buildState, toNat_apply, decide_eq_true (e (φ a)).isLt,
      decide_eq_true hi, Bool.true_and, Bool.true_and]
    change (full P.n ^^^ (blk P.n P.downs (e a) ||| blk P.n P.ups (e a))).testBit _ = true
    rw [Nat.testBit_xor, Nat.testBit_or, testBit_full, decide_eq_true (e (φ a)).isLt]
    have h₁ := (testBit_downs he a (φ a)).not.mpr (hinc a).2
    have h₂ := (testBit_ups h he a (φ a)).not.mpr (hinc a).1
    rw [Bool.not_eq_true] at h₁ h₂
    rw [h₁, h₂]
    rfl
  obtain ⟨G, hG, -⟩ := run_sound h (admissible_of_monotone h he hs hφ) hS
  rw [hacc] at hG
  exact absurd hG List.not_mem_nil

/-! ### Explicit maps -/

theorem isMap_spec {g : List ℕ} (hg : P.isMap g = true) :
    g.length = P.n ∧ ∀ i < P.n, getL g i < P.n := by
  unfold isMap at hg
  rw [Bool.and_eq_true, Nat.beq_eq] at hg
  refine ⟨hg.1, fun i hi ↦ ?_⟩
  have := listAll_sound hg.2 i (hg.1 ▸ hi)
  rwa [Nat.blt_eq] at this

/-- The self-map of `α` given by a list of images. -/
def mapOf {g : List ℕ} (hg : ∀ i < P.n, getL g i < P.n) (a : α) : α :=
  e.symm ⟨getL g (e a), hg _ (e a).isLt⟩

omit [PartialOrder α] in
theorem mapOf_apply {g : List ℕ} (hg : ∀ i < P.n, getL g i < P.n) (a : α) :
    (e (mapOf (e := e) hg a) : ℕ) = getL g (e a) := by
  simp only [mapOf, Equiv.apply_symm_apply]

/-- Two nested `listAll` checks over a list of length `n`, at a pair of points. -/
theorem listAll₂_sound {p : ℕ → ℕ → ℕ → ℕ → Bool} {g : List ℕ} (hlen : g.length = P.n)
    (h : listAll (fun j gj ↦ listAll (fun i gi ↦ p j gj i gi) 0 g) 0 g = true) {i j : ℕ}
    (hi : i < P.n) (hj : j < P.n) : p j (getL g j) i (getL g i) = true := by
  have := listAll_sound h j (hlen ▸ hj)
  rw [Nat.zero_add] at this
  have := listAll_sound this i (hlen ▸ hi)
  rwa [Nat.zero_add] at this

/-- **Failure of the fixed-point property from an explicit map.** -/
theorem not_orderFixedPointProperty_of_isFreeMap (he : P.IsModel e) {g : List ℕ}
    (hg : P.isFreeMap g = true) : ¬OrderFixedPointProperty α := by
  unfold isFreeMap at hg
  rw [Bool.and_eq_true, Bool.and_eq_true] at hg
  obtain ⟨⟨hmap, hmono⟩, hfree⟩ := hg
  obtain ⟨hlen, hlt⟩ := isMap_spec hmap
  intro hfpp
  obtain ⟨a, ha⟩ := hfpp (mapOf (e := e) hlt) fun a b hab ↦ by
    rw [he, Rel, mapOf_apply hlt, mapOf_apply hlt]
    have := listAll₂_sound hlen hmono (e a).isLt (e b).isLt
    rw [Bool.or_eq_true, bit_eq, bit_eq, Bool.not_eq_true'] at this
    rcases this with h | h
    · rw [(he a b).mp hab] at h
      exact absurd h (by decide)
    · exact h
  have := listAll_sound hfree (e a) (by rw [hlen]; exact (e a).isLt)
  rw [Nat.zero_add, ← mapOf_apply hlt, ha, Nat.beq_refl] at this
  exact absurd this (by decide)

/-- An explicit automorphism: a list of images checked by `isAutMap` gives an order automorphism
of `α`. -/
theorem exists_perm_of_isAutMap (he : P.IsModel e) {g : List ℕ} (hg : P.isAutMap g = true) :
    ∃ σ : Equiv.Perm α, PreservesOrder σ ∧ ∀ a, (e (σ a) : ℕ) = getL g (e a) := by
  unfold isAutMap at hg
  rw [Bool.and_eq_true, Bool.and_eq_true] at hg
  obtain ⟨⟨hmap, hinj⟩, hiff⟩ := hg
  obtain ⟨hlen, hlt⟩ := isMap_spec hmap
  let F : Fin P.n → Fin P.n := fun i ↦ ⟨getL g i, hlt i i.isLt⟩
  have hF : Function.Injective F := fun i j hij ↦ by
    have := listAll₂_sound hlen hinj i.isLt j.isLt
    rw [Bool.or_eq_true, Bool.not_eq_true', Nat.beq_eq] at this
    rcases this with h | h
    · exact Fin.ext h
    · rw [show getL g i = getL g j from congrArg Fin.val hij, Nat.beq_refl] at h
      exact absurd h (by decide)
  let σ : Equiv.Perm α :=
    e.trans ((Equiv.ofBijective F (Finite.injective_iff_bijective.mp hF)).trans e.symm)
  have hσ (a : α) : (e (σ a) : ℕ) = getL g (e a) := by simp only [Equiv.trans_apply,
      Equiv.ofBijective_apply, Equiv.apply_symm_apply, σ, F]
  refine ⟨σ, fun a b ↦ ?_, hσ⟩
  rw [he, he, Rel, Rel, hσ, hσ]
  have := listAll₂_sound hlen hiff (e a).isLt (e b).isLt
  rw [Bool.not_eq_true', bit_eq, bit_eq] at this
  revert this
  cases (blk P.n P.downs (e b)).testBit (e a) <;>
    cases (blk P.n P.downs (getL g (e b))).testBit (getL g (e a)) <;> simp

/-- **Failure of rigidity from an explicit automorphism** moving a point. -/
theorem not_orderRigid_of_isAutMap (he : P.IsModel e) {g : List ℕ} (hg : P.isAutMap g = true)
    (hmove : natAll (fun i ↦ Nat.beq (getL g i) i) P.n = false) : ¬OrderRigid α := by
  obtain ⟨σ, hσ, hσg⟩ := exists_perm_of_isAutMap he hg
  obtain ⟨i, hi, hgi⟩ := exists_of_natAll_eq_false hmove
  obtain ⟨a, rfl⟩ := exists_eq_of_lt (e := e) hi
  intro hrigid
  rw [← hσg, hrigid σ hσ a, Nat.beq_refl] at hgi
  exact absurd hgi (by decide)

/-- **Failure of the fixed-point property for automorphisms from an explicit automorphism**
without fixed points. -/
theorem not_orderAutomorphismFixedPointProperty_of_isAutMap (he : P.IsModel e) {g : List ℕ}
    (hg : P.isAutMap g = true) (hfree : natAll (fun i ↦ !Nat.beq (getL g i) i) P.n = true) :
    ¬OrderAutomorphismFixedPointProperty α := by
  obtain ⟨σ, hσ, hσg⟩ := exists_perm_of_isAutMap he hg
  intro hfpp
  obtain ⟨a, ha⟩ := hfpp σ hσ
  have := natAll_sound hfree (e a) (e a).isLt
  rw [← hσg, ha, Nat.beq_refl] at this
  exact absurd this (by decide)

/-- **Failure of commutation from two explicit automorphisms** that do not commute. -/
theorem not_orderAutomorphismsCommute_of_isAutMap (he : P.IsModel e) {g k : List ℕ}
    (hg : P.isAutMap g = true) (hk : P.isAutMap k = true)
    (hnc : natAll (fun i ↦ Nat.beq (getL g (getL k i)) (getL k (getL g i))) P.n = false) :
    ¬OrderAutomorphismsCommute α := by
  obtain ⟨σ, hσ, hσg⟩ := exists_perm_of_isAutMap he hg
  obtain ⟨τ, hτ, hτk⟩ := exists_perm_of_isAutMap he hk
  obtain ⟨i, hi, hgi⟩ := exists_of_natAll_eq_false hnc
  obtain ⟨a, rfl⟩ := exists_eq_of_lt (e := e) hi
  intro hcomm
  rw [← hτk, ← hσg, ← hσg, ← hτk, hcomm σ τ hσ hτ a, Nat.beq_refl] at hgi
  exact absurd hgi (by decide)

/-! ### Automorphisms -/

section Automorphisms

theorem card_filter_rel_eq {f : ℕ → ℕ} (hs : P.strict = true) (hf : P.Admissible f)
    (hsurj : ∀ c < P.n, ∃ b < P.n, f b = c) {i : ℕ} (hi : i < P.n) :
    ((Finset.range P.n).filter fun b ↦ P.Rel b (f i)).card =
      ((Finset.range P.n).filter fun b ↦ P.Rel b i).card ∧
    ((Finset.range P.n).filter fun b ↦ P.Rel (f i) b).card =
      ((Finset.range P.n).filter fun b ↦ P.Rel i b).card := by
  constructor
  · refine (Finset.card_bij (fun b _ ↦ f b) (fun b hb ↦ ?_) (fun b hb b' hb' hbb' ↦ ?_)
      (fun c hc ↦ ?_)).symm
    · simp only [Finset.mem_filter, Finset.mem_range] at hb ⊢
      exact ⟨hf.lt b hb.1, hf.mono _ _ hb.2⟩
    · simp only [Finset.mem_filter, Finset.mem_range] at hb hb'
      exact hf.inj hs b b' hb.1 hb'.1 hbb'
    · simp only [Finset.mem_filter, Finset.mem_range] at hc
      obtain ⟨b, hb, rfl⟩ := hsurj c hc.1
      exact ⟨b, by simpa [hb] using hf.reflect hs b i hb hi hc.2, rfl⟩
  · refine (Finset.card_bij (fun b _ ↦ f b) (fun b hb ↦ ?_) (fun b hb b' hb' hbb' ↦ ?_)
      (fun c hc ↦ ?_)).symm
    · simp only [Finset.mem_filter, Finset.mem_range] at hb ⊢
      exact ⟨hf.lt b hb.1, hf.mono _ _ hb.2⟩
    · simp only [Finset.mem_filter, Finset.mem_range] at hb hb'
      exact hf.inj hs b b' hb.1 hb'.1 hbb'
    · simp only [Finset.mem_filter, Finset.mem_range] at hc
      obtain ⟨b, hb, rfl⟩ := hsurj c hc.1
      exact ⟨b, by simpa [hb] using hf.reflect hs i b hi hb hc.2, rfl⟩

variable {S : ℕ} {tokens : List ℕ} (h : P.run S tokens = true) (he : P.IsModel e)
include h he

omit [PartialOrder α] he in
theorem testBit_degreeClass {f : ℕ → ℕ} (hs : P.strict = true) (hf : P.Admissible f)
    (hsurj : ∀ c < P.n, ∃ b < P.n, f b = c) {i : ℕ} (hi : i < P.n) :
    (P.degreeClass i).testBit (f i) = true := by
  obtain ⟨h₁, h₂⟩ := card_filter_rel_eq hs hf hsurj hi
  rw [degreeClass, testBit_maskOf, decide_eq_true (hf.lt i hi), Bool.true_and,
    blk_downDegrees (hf.lt i hi), blk_downDegrees hi, h₁,
    blk_upDegrees h (hf.lt i hi), blk_upDegrees h hi, h₂]
  simp only [Nat.beq_refl, Bool.and_self]

omit [PartialOrder α] h he in
theorem surj_toNat (σ : Equiv.Perm α) {c : ℕ} (hc : c < P.n) :
    ∃ b < P.n, P.toNat e σ b = c := by
  obtain ⟨a, rfl⟩ := exists_eq_of_lt (e := e) hc
  exact ⟨e (σ.symm a), (e _).isLt, by rw [toNat_apply, σ.apply_symm_apply]⟩

/-- Every order automorphism lies in the degree state. -/
theorem sat_degreeState (hs : P.strict = true) {σ : Equiv.Perm α} (hσ : PreservesOrder σ) :
    Sat P.n P.degreeState (P.toNat e σ) := by
  intro i hi
  rw [degreeState, testBit_blk_buildState, decide_eq_true (toNat_lt σ hi), decide_eq_true hi,
    Bool.true_and, Bool.true_and]
  exact testBit_degreeClass h hs (admissible_of_preservesOrder h he hσ)
    (fun c hc ↦ surj_toNat σ hc) hi

/-- **Completeness of the accepted maps.** Every order automorphism is one of the accepted
maps. -/
theorem exists_accepted_of_run (hs : P.strict = true) (hS : S = P.degreeState)
    {σ : Equiv.Perm α} (hσ : PreservesOrder σ) :
    ∃ g ∈ P.accepted, ∀ a, (e (σ a) : ℕ) = getL g (e a) := by
  subst hS
  obtain ⟨g, hg, hfg⟩ := run_sound h (admissible_of_preservesOrder h he hσ)
    (sat_degreeState h he hs hσ)
  exact ⟨g, hg, fun a ↦ by rw [← toNat_apply]; exact hfg _ (e a).isLt⟩

/-- **Rigidity from a certificate** whose accepted maps are identities. -/
theorem orderRigid_of_run (hs : P.strict = true) (hS : S = P.degreeState)
    (hid : P.acceptedIdentity = true) : OrderRigid α := by
  intro σ hσ a
  obtain ⟨g, hg, hσg⟩ := exists_accepted_of_run h he hs hS hσ
  have := natAll_sound (List.all_eq_true.mp hid g hg) (e a) (e a).isLt
  rw [Nat.beq_eq, ← hσg, Fin.val_inj, e.apply_eq_iff_eq] at this
  exact this

/-- **Commuting automorphisms from a certificate** whose accepted maps commute. -/
theorem orderAutomorphismsCommute_of_run (hs : P.strict = true) (hS : S = P.degreeState)
    (hcomm : P.acceptedCommute = true) : OrderAutomorphismsCommute α := by
  intro σ τ hσ hτ a
  obtain ⟨g, hg, hσg⟩ := exists_accepted_of_run h he hs hS hσ
  obtain ⟨k, hk, hτk⟩ := exists_accepted_of_run h he hs hS hτ
  have := natAll_sound (List.all_eq_true.mp (List.all_eq_true.mp hcomm g hg) k hk) (e a)
    (e a).isLt
  rw [Nat.beq_eq, ← hτk, ← hσg, ← hσg, ← hτk, Fin.val_inj, e.apply_eq_iff_eq] at this
  exact this

/-- **The fixed-point property for automorphisms from a certificate** whose accepted maps all
have fixed points. -/
theorem orderAutomorphismFixedPointProperty_of_run_accepted (hs : P.strict = true)
    (hS : S = P.degreeState) (hfix : P.acceptedFixPoints = true) :
    OrderAutomorphismFixedPointProperty α := by
  intro σ hσ
  obtain ⟨g, hg, hσg⟩ := exists_accepted_of_run h he hs hS hσ
  have := List.all_eq_true.mp hfix g hg
  rw [Bool.not_eq_true'] at this
  obtain ⟨i, hi, hfi⟩ := exists_of_natAll_eq_false this
  rw [Bool.not_eq_false', Nat.beq_eq] at hfi
  obtain ⟨a, rfl⟩ := exists_eq_of_lt (e := e) hi
  refine ⟨a, ?_⟩
  rw [← hσg] at hfi
  exact e.injective (Fin.ext hfi)

omit h he in
/-- An order automorphism of a finite poset that moves a point to a comparable point fixes
it. -/
theorem eq_of_le_or_le_of_preservesOrder [Finite α] {σ : Equiv.Perm α}
    (hσ : PreservesOrder σ) {a : α} (ha : a ≤ σ a ∨ σ a ≤ a) : σ a = a := by
  rcases ha with ha | ha
  · have hσ' : PreservesOrder σ⁻¹ := fun x y ↦ by
      rw [← hσ]
      simp only [Equiv.Perm.coe_inv, Equiv.apply_symm_apply]
    have hle : σ⁻¹ a ≤ a := by
      have := (hσ' a (σ a)).mpr ha
      simpa only [Equiv.Perm.coe_inv, ge_iff_le, Equiv.symm_apply_apply] using this
    have := hσ'.eq_of_apply_le hle
    calc σ a = σ (σ⁻¹ a) := by rw [this]
      _ = a := by simp only [Equiv.Perm.coe_inv, Equiv.apply_symm_apply]
  · exact hσ.eq_of_apply_le ha

/-- **The fixed-point property for automorphisms from a certificate** from `hfppState` with no
accepted maps. -/
theorem orderAutomorphismFixedPointProperty_of_run (hs : P.strict = true)
    (hS : S = P.hfppState) (hacc : P.accepted = []) : OrderAutomorphismFixedPointProperty α := by
  have : Finite α := Finite.of_equiv _ e.symm
  subst hS
  intro σ hσ
  by_contra hfree
  push Not at hfree
  have hsat : Sat P.n P.hfppState (P.toNat e σ) := by
    intro i hi
    obtain ⟨a, rfl⟩ := exists_eq_of_lt (e := e) hi
    have hdeg := sat_degreeState h he hs hσ (e a) hi
    rw [degreeState, testBit_blk_buildState] at hdeg
    rw [hfppState, testBit_blk_buildState]
    simp only [Bool.and_eq_true] at hdeg ⊢
    refine ⟨hdeg.1, ?_⟩
    change (P.degreeClass (e a) &&& (full P.n ^^^ (blk P.n P.downs (e a) |||
      blk P.n P.ups (e a)))).testBit _ = true
    rw [toNat_apply] at hdeg ⊢
    rw [Nat.testBit_and, hdeg.2, Nat.testBit_xor, Nat.testBit_or, testBit_full,
      decide_eq_true (e (σ a)).isLt]
    have h₁ := (testBit_downs he a (σ a)).not.mpr fun h' ↦
      hfree a (eq_of_le_or_le_of_preservesOrder hσ (.inr h'))
    have h₂ := (testBit_ups h he a (σ a)).not.mpr fun h' ↦
      hfree a (eq_of_le_or_le_of_preservesOrder hσ (.inl h'))
    rw [Bool.not_eq_true] at h₁ h₂
    rw [h₁, h₂]
    rfl
  obtain ⟨g, hg, -⟩ := run_sound h (admissible_of_preservesOrder h he hσ) hsat
  rw [hacc] at hg
  exact absurd hg List.not_mem_nil

end Automorphisms

end Problem

end TopologyByExample.FinitePoset.MapSearch

end

end _Consolidated_014

-- Source: TopologyByExample.Slices.FiniteT0.MapSearchCode
section _Consolidated_015

/-!
# Search problems for poset codes

A `MapSearch.Problem` *matches* a poset code `c` when it has as many points and its blocks of
`downs` are the down masks of `c`. The labels then identify the points of `c.Space` with the
points of the problem (`isModel_of_matches`), so the certificate theorems of
`Slices.FiniteT0.MapSearchOrder` apply to `c.Space`. This file restates them for codes, with every
hypothesis a Boolean check run by `decide +kernel`.

## Main statements

* `Code.orderFixedPointProperty_of_run`, `Code.not_orderFixedPointProperty_of_isFreeMap`.
* `Code.orderRigid_of_run`, `Code.not_orderRigid_of_isAutMap`.
* `Code.orderAutomorphismsCommute_of_run`, `Code.not_orderAutomorphismsCommute_of_isAutMap`.
* `Code.orderAutomorphismFixedPointProperty_of_run`,
  `Code.orderAutomorphismFixedPointProperty_of_run_accepted`,
  `Code.not_orderAutomorphismFixedPointProperty_of_isAutMap`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.MapSearch

namespace Problem

/-- Whether the problem has the points of the code `c` and its blocks of `downs` are the down
masks of `c`. -/
def Matches (P : Problem) (c : Code) : Bool :=
  Nat.beq P.n c.rows.length && natAll (fun j ↦ Nat.beq (blk P.n P.downs j) (c.row j)) P.n

variable {P : Problem} {c : Code}

theorem n_eq_of_matches (h : P.Matches c = true) : c.n = P.n := by
  unfold Matches at h
  rw [Bool.and_eq_true, Nat.beq_eq] at h
  exact h.1.symm

/-- The labels of the points of `c`, as points of a matching problem. -/
def codeEquiv (h : P.Matches c = true) : c.Space ≃ Fin P.n :=
  c.equivFin.trans (finCongr (n_eq_of_matches h))

theorem codeEquiv_apply (h : P.Matches c = true) (a : c.Space) :
    (codeEquiv h a : ℕ) = a.val :=
  rfl

theorem isModel_of_matches (h : P.Matches c = true) : P.IsModel (codeEquiv h) := by
  intro a b
  rw [Code.le_iff_testBit, Rel, codeEquiv_apply, codeEquiv_apply]
  unfold Matches at h
  rw [Bool.and_eq_true] at h
  have hb : b.val < P.n := n_eq_of_matches (c := c) (by unfold Matches; rw [h.1, h.2]; rfl) ▸ b.lt
  rw [Nat.beq_eq.mp (natAll_sound h.2 _ hb)]

end Problem

namespace Code

open Problem

variable {c : Code} {P : Problem} (hm : P.Matches c = true)
include hm

theorem orderFixedPointProperty_of_run {tokens : List ℕ}
    (h : P.run P.incomparableState tokens = true) (hs : P.strict = false)
    (hacc : P.accepted = []) : OrderFixedPointProperty c.Space :=
  Problem.orderFixedPointProperty_of_run (isModel_of_matches hm) hs hacc h

theorem not_orderFixedPointProperty_of_isFreeMap {g : List ℕ} (hg : P.isFreeMap g = true) :
    ¬OrderFixedPointProperty c.Space :=
  Problem.not_orderFixedPointProperty_of_isFreeMap (isModel_of_matches hm) hg

theorem orderRigid_of_run {tokens : List ℕ} (h : P.run P.degreeState tokens = true)
    (hs : P.strict = true) (hid : P.acceptedIdentity = true) : OrderRigid c.Space :=
  Problem.orderRigid_of_run h (isModel_of_matches hm) hs rfl hid

theorem not_orderRigid_of_isAutMap {g : List ℕ} (hg : P.isAutMap g = true)
    (hmove : natAll (fun i ↦ Nat.beq (getL g i) i) P.n = false) : ¬OrderRigid c.Space :=
  Problem.not_orderRigid_of_isAutMap (isModel_of_matches hm) hg hmove

theorem orderAutomorphismsCommute_of_run {tokens : List ℕ}
    (h : P.run P.degreeState tokens = true) (hs : P.strict = true)
    (hcomm : P.acceptedCommute = true) : OrderAutomorphismsCommute c.Space :=
  Problem.orderAutomorphismsCommute_of_run h (isModel_of_matches hm) hs rfl hcomm

theorem not_orderAutomorphismsCommute_of_isAutMap {g k : List ℕ} (hg : P.isAutMap g = true)
    (hk : P.isAutMap k = true)
    (hnc : natAll (fun i ↦ Nat.beq (getL g (getL k i)) (getL k (getL g i))) P.n = false) :
    ¬OrderAutomorphismsCommute c.Space :=
  Problem.not_orderAutomorphismsCommute_of_isAutMap (isModel_of_matches hm) hg hk hnc

theorem orderAutomorphismFixedPointProperty_of_run {tokens : List ℕ}
    (h : P.run P.hfppState tokens = true) (hs : P.strict = true) (hacc : P.accepted = []) :
    OrderAutomorphismFixedPointProperty c.Space :=
  Problem.orderAutomorphismFixedPointProperty_of_run h (isModel_of_matches hm) hs rfl hacc

theorem orderAutomorphismFixedPointProperty_of_run_accepted {tokens : List ℕ}
    (h : P.run P.degreeState tokens = true) (hs : P.strict = true)
    (hfix : P.acceptedFixPoints = true) : OrderAutomorphismFixedPointProperty c.Space :=
  Problem.orderAutomorphismFixedPointProperty_of_run_accepted h (isModel_of_matches hm) hs rfl
    hfix

theorem not_orderAutomorphismFixedPointProperty_of_isAutMap {g : List ℕ}
    (hg : P.isAutMap g = true) (hfree : natAll (fun i ↦ !Nat.beq (getL g i) i) P.n = true) :
    ¬OrderAutomorphismFixedPointProperty c.Space :=
  Problem.not_orderAutomorphismFixedPointProperty_of_isAutMap (isModel_of_matches hm) hg hfree

end Code

end TopologyByExample.FinitePoset.MapSearch

end

end _Consolidated_015

-- Source: TopologyByExample.Slices.FiniteT0.MapSearchExamples
section _Consolidated_016

/-!
# Examples of map-property certificates

Certificates produced by `tools/finite_t0_certificates.py --theorems`, checked by
`decide +kernel`:

* the 14-point circle model has the fixed-point property; its automorphism group has four
  elements, commutes, and every automorphism fixes a point; it is not rigid;
* a 15-point decorated circle model is rigid;
* the 4-point pseudocircle fails the fixed-point property, by an explicit map.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.MapSearch.Examples

/-! ### The circle model -/

/-- The poset code of `circleFpp`. -/
def circleFppCode : Code := ⟨[1, 2, 4, 8, 19, 38, 76, 137, 383, 735, 1029, 2058, 7263, 11439],
    by decide +kernel⟩

/-- The search problem `circleFpp`. -/
def circleFpp : Problem where
  n := 14
  downs := 70123583425773792100731925474227986781501954051690425516033
  ups := 50218346706029233025229579881711406821961700532814256846737
  edges := [(0, 4), (1, 4), (1, 5), (2, 5), (2, 6), (3, 6), (0, 7), (3, 7), (4, 8), (5, 8), (6,
      8), (4, 9), (6, 9), (7, 9), (0, 10), (2, 10), (1, 11), (3, 11), (4, 12), (6, 12), (10, 12),
      (11, 12), (5, 13), (7, 13), (10, 13), (11, 13)]
  strict := false
  accepted := []
  fuel := 64

theorem circleFpp_matches : circleFpp.Matches circleFppCode = true := by decide +kernel

/-- The certificate of `circleFpp`. -/
def circleFppTokens : List ℕ := [2, 12, 5, 0, 2, 12, 7, 0, 2, 12, 8, 0, 2, 12, 9, 0, 2, 0, 1, 2,
    2, 1, 2, 4, 5, 0, 2, 4, 11, 0, 0, 0, 2, 0, 2, 0, 2, 0, 3, 2, 10, 3, 2, 6, 7, 0, 2, 6, 11, 0,
    0, 0, 0]

theorem circleFpp_fpp : OrderFixedPointProperty circleFppCode.Space :=
  Code.orderFixedPointProperty_of_run circleFpp_matches (tokens := circleFppTokens)
    (by decide +kernel) rfl rfl

/-! ### Automorphisms of the circle model -/

/-- The poset code of `circleAut`. -/
def circleAutCode : Code := ⟨[1, 2, 4, 8, 19, 38, 76, 137, 383, 735, 1029, 2058, 7263, 11439],
    by decide +kernel⟩

/-- The search problem `circleAut`. -/
def circleAut : Problem where
  n := 14
  downs := 70123583425773792100731925474227986781501954051690425516033
  ups := 50218346706029233025229579881711406821961700532814256846737
  edges := [(0, 4), (1, 4), (1, 5), (2, 5), (2, 6), (3, 6), (0, 7), (3, 7), (4, 8), (5, 8), (6,
      8), (4, 9), (6, 9), (7, 9), (0, 10), (2, 10), (1, 11), (3, 11), (4, 12), (6, 12), (10, 12),
      (11, 12), (5, 13), (7, 13), (10, 13), (11, 13)]
  strict := true
  accepted := [[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13], [1, 0, 3, 2, 4, 7, 6, 5, 9, 8, 11,
      10, 12, 13], [2, 3, 0, 1, 6, 7, 4, 5, 9, 8, 10, 11, 12, 13], [3, 2, 1, 0, 6, 5, 4, 7, 8, 9,
      11, 10, 12, 13]]
  fuel := 64

theorem circleAut_matches : circleAut.Matches circleAutCode = true := by decide +kernel

/-- The certificate of `circleAut`. -/
def circleAutTokens : List ℕ := [2, 4, 4, 2, 0, 0, 1, 0, 1, 1, 2, 0, 2, 1, 2, 1, 3]

theorem circleAut_run : circleAut.run circleAut.degreeState circleAutTokens = true := by
  decide +kernel

theorem circleAut_not_rigid : ¬OrderRigid circleAutCode.Space :=
  Code.not_orderRigid_of_isAutMap circleAut_matches (g := [1, 0, 3, 2, 4, 7, 6, 5, 9, 8, 11, 10,
      12, 13])
    (by decide +kernel) (by decide +kernel)

theorem circleAut_commute : OrderAutomorphismsCommute circleAutCode.Space :=
  Code.orderAutomorphismsCommute_of_run circleAut_matches circleAut_run rfl (by decide +kernel)

theorem circleAut_hfpp : OrderAutomorphismFixedPointProperty circleAutCode.Space :=
  Code.orderAutomorphismFixedPointProperty_of_run_accepted circleAut_matches circleAut_run rfl
    (by decide +kernel)

/-! ### A rigid decorated circle model -/

/-- The poset code of `decorated`. -/
def decoratedCode : Code := ⟨[1, 2, 4, 8, 17, 35, 70, 140, 265, 517, 1034, 2287, 4527, 9903,
    18255], by decide +kernel⟩

/-- The search problem `decorated`. -/
def decorated : Problem where
  n := 15
  downs := 30039182997944214847447298473889227458086614401355493851710259003393
  ups := 26960358049567167649074172408555466259824821235426092896734554454833
  edges := [(0, 4), (0, 5), (1, 5), (1, 6), (2, 6), (2, 7), (3, 7), (0, 8), (3, 8), (0, 9), (2,
      9), (1, 10), (3, 10), (5, 11), (6, 11), (7, 11), (5, 12), (7, 12), (8, 12), (5, 13), (7,
      13), (9, 13), (10, 13), (6, 14), (8, 14), (9, 14), (10, 14)]
  strict := true
  accepted := [[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14]]
  fuel := 64

theorem decorated_matches : decorated.Matches decoratedCode = true := by decide +kernel

/-- The certificate of `decorated`. -/
def decoratedTokens : List ℕ := [1, 0]

theorem decorated_run : decorated.run decorated.degreeState decoratedTokens = true := by
  decide +kernel

theorem decorated_rigid : OrderRigid decoratedCode.Space :=
  Code.orderRigid_of_run decorated_matches decorated_run rfl (by decide +kernel)

theorem decorated_commute : OrderAutomorphismsCommute decoratedCode.Space :=
  Code.orderAutomorphismsCommute_of_run decorated_matches decorated_run rfl (by decide +kernel)

theorem decorated_hfpp : OrderAutomorphismFixedPointProperty decoratedCode.Space :=
  Code.orderAutomorphismFixedPointProperty_of_run_accepted decorated_matches decorated_run rfl
    (by decide +kernel)

/-! ### The pseudocircle -/

/-- The poset code of `pseudo`. -/
def pseudoCode : Code := ⟨[1, 2, 7, 11], by decide +kernel⟩

/-- The search problem `pseudo`. -/
def pseudo : Problem where
  n := 4
  downs := 46881
  ups := 34029
  edges := [(0, 2), (1, 2), (0, 3), (1, 3)]
  strict := false
  accepted := []
  fuel := 64

theorem pseudo_matches : pseudo.Matches pseudoCode = true := by decide +kernel

theorem pseudo_not_fpp : ¬OrderFixedPointProperty pseudoCode.Space :=
  Code.not_orderFixedPointProperty_of_isFreeMap pseudo_matches (g := [1, 0, 3, 2])
    (by decide +kernel)

end TopologyByExample.FinitePoset.MapSearch.Examples

namespace TopologyByExample.FinitePoset.MapSearch

/-- Whether each accepted map squares to the identity. -/
def Problem.acceptedInvolutions (P : Problem) : Bool :=
  P.accepted.all fun g ↦ natAll (fun i ↦ Nat.beq (getL g (getL g i)) i) P.n

namespace Code

open Problem

theorem orderAutomorphismsCommute_of_involutions {c : Code} {P : Problem}
    (hm : P.Matches c = true) {tokens : List ℕ} (h : P.run P.degreeState tokens = true)
    (hs : P.strict = true) (hi : P.acceptedInvolutions = true) :
    OrderAutomorphismsCommute c.Space := by
  have square (σ : Equiv.Perm c.Space) (hσ : PreservesOrder σ) (a : c.Space) : σ (σ a) = a := by
    obtain ⟨g, hg, he⟩ := exists_accepted_of_run h (isModel_of_matches hm) hs rfl hσ
    have := natAll_sound (List.all_eq_true.mp hi g hg) (codeEquiv hm a) (codeEquiv hm a).isLt
    rw [Nat.beq_eq, ← he, ← he, Fin.val_inj, Equiv.apply_eq_iff_eq] at this
    exact this
  intro σ τ hσ hτ a
  have hστ : PreservesOrder (τ.trans σ) := fun x y ↦ (hσ _ _).trans (hτ x y)
  have hprod : σ (τ (σ (τ (τ a)))) = τ a := square _ hστ (τ a)
  rw [square τ hτ] at hprod
  exact σ.injective (by rw [square σ hσ, hprod])

end Code

end TopologyByExample.FinitePoset.MapSearch

end

end _Consolidated_016
