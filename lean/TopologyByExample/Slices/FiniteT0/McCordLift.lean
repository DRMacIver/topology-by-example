/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.McCord
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.TietzeExtension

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
  · simp [hb, h b hb]
  · simp [hb, h a le_rfl]

private theorem lt_minInside (d : α → ℝ) {a : α} {r : ℝ} (h : ∀ b ≤ a, r < d b) :
    r < minInside d a := by
  classical
  unfold minInside
  apply (Finset.lt_inf'_iff ⟨a, Finset.mem_univ a⟩).2
  intro b _
  by_cases hb : b ≤ a
  · simp [hb, h b hb]
  · simp [hb, h a le_rfl]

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
  · simp [hb, hr]
  · simp [hb, h b hb]

private theorem levelWeight_pos_iff (d : α → ℝ) (a : α) :
    0 < levelWeight d a ↔ maxOutside d a < minInside d a := by
  simp [levelWeight]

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
  · simpa [hb] using h b
  · simpa [hb] using h a

private theorem continuous_maxOutside {X : Type v} [TopologicalSpace X] {d : X → α → ℝ}
    (h : ∀ a, Continuous (d · a)) (a : α) :
    Continuous (fun x ↦ maxOutside (d x) a) := by
  classical
  unfold maxOutside
  apply Continuous.finset_sup'_apply
  intro b _
  by_cases hb : b ≤ a
  · simpa [hb] using (continuous_const : Continuous (fun _ : X ↦ (0 : ℝ)))
  · simpa [hb] using h b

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
  · simpa [h] using continuous_weight b
  · simpa [h] using (continuous_const : Continuous (fun _ : Realization α ↦ (0 : ℝ)))

private theorem cumulative_mono (w : Realization α) {a b : α} (h : a ≤ b) :
    cumulative w b ≤ cumulative w a := by
  classical
  apply Finset.sum_le_sum
  intro c _
  by_cases hc : b ≤ c
  · simp [hc, h.trans hc]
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
      · simp [hb]
    simp only [cumulative, hzero, Finset.sum_const_zero, lt_irrefl] at hp
  · intro h
    refine w.weight_greatestVertex_pos.trans_le ?_
    have hsum := Finset.single_le_sum
      (f := fun b ↦ if a ≤ b then w.weight b else 0)
      (s := Finset.univ) (fun b _ ↦ by by_cases hb : a ≤ b <;> simp [hb, w.weight_nonneg])
      (Finset.mem_univ w.greatestVertex)
    simpa [h, cumulative] using hsum

private def strictTail (w : Realization α) (a : α) : ℝ := by
  classical
  exact ∑ b, if a < b then w.weight b else 0

private theorem strictTail_nonneg (w : Realization α) (a : α) : 0 ≤ strictTail w a := by
  classical
  exact Finset.sum_nonneg fun b _ ↦ by by_cases h : a < b <;> simp [h, w.weight_nonneg]

private theorem cumulative_eq_add_tail (w : Realization α) (a : α) :
    cumulative w a = w.weight a + strictTail w a := by
  classical
  have hsum : (∑ b, (if b = a then w.weight b else 0)) = w.weight a := by simp
  rw [← hsum, cumulative, strictTail, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro b _
  by_cases hab : a ≤ b
  · by_cases h : b = a
    · subst b
      simp
    · simp [h, hab, lt_of_le_of_ne hab (Ne.symm h)]
  · have hne : b ≠ a := fun h ↦ hab (h ▸ le_rfl)
    have hlt : ¬ a < b := fun h ↦ hab h.le
    simp [hne, hab, hlt]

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
          simp [hc, hbc]
        · have hz : w.weight c = 0 := le_antisymm (le_of_not_gt hp) (w.weight_nonneg _)
          simp [hz]
      · have hbc : ¬ b ≤ c := fun hbc ↦ hc (hb.1.1.trans_le hbc)
        simp [hc, hbc]
    rw [heq]
    exact le_maxOutside _ hb.1.1.not_ge
  · have hz : strictTail w a = 0 := by
      unfold strictTail
      apply Finset.sum_eq_zero
      intro b _
      by_cases hb : a < b
      · rw [ite_eq_left hb]
        exact le_antisymm (le_of_not_gt fun hp ↦ h ⟨b, hb, hp⟩) (w.weight_nonneg _)
      · simp [hb]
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
      simp [hc, hac]
    · have hz : w.weight c = 0 := le_antisymm (le_of_not_gt hp) (w.weight_nonneg _)
      simp [hz]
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
  simp [totalLevelWeight, levelWeight_cumulative, w.sum_weight]

private def cozero {X : Type v} [MetricSpace X] (U : Set X) (x : X) : ℝ :=
  if Uᶜ = ∅ then 1 else Metric.infDist x Uᶜ

private theorem cozero_nonneg {X : Type v} [MetricSpace X] (U : Set X) (x : X) :
    0 ≤ cozero U x := by simp [cozero, apply_ite, Metric.infDist_nonneg]

private theorem continuous_cozero {X : Type v} [MetricSpace X] (U : Set X) :
    Continuous (cozero U) := by
  by_cases h : Uᶜ = ∅
  · convert (continuous_const : Continuous (fun _ : X ↦ (1 : ℝ))) using 1
    ext x
    simp [cozero, h]
  · convert (Metric.continuous_infDist_pt (s := Uᶜ)) using 1
    ext x
    simp [cozero, h]

private theorem cozero_pos_iff {X : Type v} [MetricSpace X] {U : Set X}
    (hU : IsOpen U) (x : X) : 0 < cozero U x ↔ x ∈ U := by
  by_cases h : Uᶜ = ∅
  · have h' : U = univ := compl_empty_iff.mp h
    simp [h', cozero]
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
    simp at hg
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
    simp [Cube.boundary]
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
    simp [L, ht']
  have h₁ (t : Z) (ht : t ∈ A₁) : L t = q t.2 := by
    have ht' : t.1 = 1 := ht
    simp [L, ht']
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
