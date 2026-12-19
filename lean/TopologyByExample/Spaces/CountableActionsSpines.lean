/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin024
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
import Mathlib.Analysis.SpecialFunctions.Log.Base

/-!
# Motions of the countable metric hedgehog

Spine interchanges and increasing powers already cover the three point orbits
of the hedgehog. Compact sets away from the centre meet only finitely many spines.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric
open scoped unitInterval

namespace TopologyByExample.Spaces.CountableMetricHedgehog

theorem proj_other {i j : ℕ} (hne : i ≠ j) (t : I) : proj i (spine j t) = 0 :=
  Subtype.ext (lp.single_apply_ne (E := fun _ : ℕ ↦ ℝ) 1 j _ hne)

theorem spine_injective (i : ℕ) : Injective (spine i) :=
  LeftInverse.injective (g := proj i) (proj_spine i)

theorem connected : PreconnectedSpace Hedgehog := by
  constructor
  apply isPreconnected_of_forall zero
  intro x _
  obtain ⟨i, t, rfl⟩ := exists_spine x
  exact ⟨range (spine i), subset_univ _, ⟨0, spine_zero i⟩, mem_range_self t,
    isPreconnected_range (continuous_spine i)⟩

/-- Change one coordinate of a hedgehog point. -/
def move (i : ℕ) (f : I ≃ₜ I) (x : Hedgehog) : E :=
  x.val - (spine i (proj i x)).val + (spine i (f (proj i x))).val

theorem move_spine (i : ℕ) (f : I ≃ₜ I) (t : I) :
    move i f (spine i t) = (spine i (f t)).val := by simp [move]

theorem move_else (i : ℕ) (f : I ≃ₜ I) (hf : f 0 = 0)
    (x : Hedgehog) (hx : proj i x = 0) : move i f x = x.val := by
  simp only [move, hx, hf, sub_add_cancel]

/-- Apply a pointed interval map without leaving the hedgehog. -/
def applyOn (i : ℕ) (f : I ≃ₜ I) (hf : f 0 = 0) (x : Hedgehog) : Hedgehog :=
  ⟨move i f x, by
    by_cases hx : proj i x = 0
    · rw [move_else i f hf x hx]
      exact x.property
    rw [eq_spine hx, move_spine]
    exact (spine _ _).property⟩

theorem continuous_applyOn (i : ℕ) (f : I ≃ₜ I) (hf : f 0 = 0) :
    Continuous (applyOn i f hf) := by
  have h := continuous_subtypeVal.comp (continuous_spine i)
  exact ((continuous_subtypeVal.sub (h.comp (continuous_proj i))).add
    (h.comp (f.continuous.comp (continuous_proj i)))).subtype_mk _

theorem undo (i : ℕ) (f g : I ≃ₜ I) (hf : f 0 = 0) (hg : g 0 = 0)
    (h : LeftInverse g f) : LeftInverse (applyOn i g hg) (applyOn i f hf) := by
  intro x
  by_cases hx : proj i x = 0
  · rw [show applyOn i f hf x = x from Subtype.ext (move_else i f hf x hx)]
    exact Subtype.ext (move_else i g hg x hx)
  rw [eq_spine hx, show applyOn i f hf (spine i (proj i x)) = spine i (f (proj i x))
    from Subtype.ext (move_spine i f _)]
  exact Subtype.ext ((move_spine i g _).trans (congrArg (fun t ↦ (spine i t).val) (h _)))

/-- A pointed homeomorphism of the interval, acting on a single spine. -/
def onSpine (i : ℕ) (f : I ≃ₜ I) (hf : f 0 = 0) : Hedgehog ≃ₜ Hedgehog where
  toFun := applyOn i f hf
  invFun := applyOn i f.symm (f.symm_apply_eq.mpr hf.symm)
  left_inv := undo i f f.symm _ _ f.symm_apply_apply
  right_inv := undo i f.symm f _ _ f.apply_symm_apply
  continuous_toFun := continuous_applyOn i f hf
  continuous_invFun := continuous_applyOn i f.symm _

theorem onSpine_apply (i : ℕ) (f : I ≃ₜ I) (hf : f 0 = 0) (t : I) :
    onSpine i f hf (spine i t) = spine i (f t) :=
  Subtype.ext (move_spine i f t)

theorem onSpine_else (i : ℕ) (f : I ≃ₜ I) (hf : f 0 = 0)
    {x : Hedgehog} (hx : proj i x = 0) : onSpine i f hf x = x :=
  Subtype.ext (move_else i f hf x hx)

theorem onSpine_zero (i : ℕ) (f : I ≃ₜ I) (hf : f 0 = 0) :
    onSpine i f hf zero = zero := onSpine_else i f hf rfl

/-- Exchange two coordinates in the ambient space. -/
def exchange (i j : ℕ) (x : Hedgehog) : E :=
  x.val + lp.single 1 i (x.val j - x.val i) + lp.single 1 j (x.val i - x.val j)

theorem exchange_at (i j : ℕ) (x : Hedgehog) (k : ℕ) :
    exchange i j x k = x.val (Equiv.swap i j k) := by
  simp only [exchange, lp.coeFn_add, Pi.add_apply, lp.coeFn_single]
  by_cases he : i = j
  · subst j
    simp
  by_cases hk : k = i
  · subst k
    simp [he]
  by_cases hl : k = j
  · subst k
    simp [hk]
  simp [hk, hl, Equiv.swap_apply_of_ne_of_ne hk hl]

/-- Restrict the two-coordinate permutation to the hedgehog. -/
def flip (i j : ℕ) (x : Hedgehog) : Hedgehog :=
  ⟨exchange i j x, fun k ↦ by rw [exchange_at]; exact x.property.1 _,
    fun a b hab ↦ by
      rw [exchange_at, exchange_at]
      exact x.property.2 _ _ ((Equiv.swap i j).injective.ne hab)⟩

/-- Exchange two whole spines. -/
def swapSpines (i j : ℕ) : Hedgehog ≃ₜ Hedgehog :=
  let h : Involutive (flip i j) := fun x ↦ by
    apply Subtype.ext
    ext k
    change exchange i j (flip i j x) k = _
    rw [exchange_at]
    exact (exchange_at i j x _).trans (congrArg x.val (Equiv.swap_apply_self i j k))
  let hc (n : ℕ) : Continuous (fun x : Hedgehog ↦ x.val n) :=
    continuous_subtypeVal.comp (continuous_proj n)
  let hs (n : ℕ) := (lp.isometry_single (E := fun _ : ℕ ↦ ℝ) (p := 1) n).continuous
  let hf : Continuous (flip i j) := ((continuous_subtypeVal.add
    ((hs i).comp ((hc j).sub (hc i)))).add ((hs j).comp ((hc i).sub (hc j)))).subtype_mk _
  ⟨h.toPerm _, hf, hf⟩

theorem swapSpines_apply (i j : ℕ) (t : I) :
    swapSpines i j (spine i t) = spine j t := by
  apply Subtype.ext
  ext k
  change exchange i j (spine i t) k = _
  rw [exchange_at]
  by_cases hk : k = j
  · subst k
    simp [spine]
  have hn : Equiv.swap i j k ≠ i := fun he ↦ hk ((Equiv.swap i j).injective
    (he.trans (Equiv.swap_apply_right i j).symm))
  exact (lp.single_apply_ne 1 i _ hn).trans (lp.single_apply_ne (E := fun _ : ℕ ↦ ℝ) 1 j _ hk).symm

/-- A convenient interior point. -/
def half : I := ⟨1 / 2, by norm_num, by norm_num⟩

/-- The power with positive exponent on a single spine. -/
def power (i : ℕ) (c : ℝ) (hc : 0 < c) : Hedgehog ≃ₜ Hedgehog :=
  onSpine i (HomeoGroups.unitIntervalPow c hc) (Subtype.ext (Real.zero_rpow hc.ne'))

theorem power_zero (i : ℕ) (c : ℝ) (hc : 0 < c) : power i c hc zero = zero :=
  onSpine_zero _ _ _

theorem power_apply (i : ℕ) (c : ℝ) (hc : 0 < c) (t : I) :
    power i c hc (spine i t) = spine i (HomeoGroups.unitIntervalPow c hc t) :=
  onSpine_apply _ _ _ _

theorem move_half (i : ℕ) {t : I} (ha : 0 < t.val) (hb : t.val < 1) :
    ∃ f : Hedgehog ≃ₜ Hedgehog, f zero = zero ∧ f (spine i half) = spine i t := by
  have hc : 0 < Real.logb (1/2) t.val :=
    div_pos_of_neg_of_neg (Real.log_neg ha hb) (Real.log_neg (by norm_num) (by norm_num))
  refine ⟨_, power_zero i _ hc, ?_⟩
  rw [power_apply]
  exact congrArg (spine i) (Subtype.ext (Real.rpow_logb (by norm_num : (0 : ℝ) < 1 / 2)
    (by norm_num : (1/2 : ℝ) ≠ 1) ha))

theorem orbits : FinitelyManyOrbitsSpace Hedgehog := by
  apply finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
  refine ⟨{zero, spine 0 half, spine 0 1}, by simp, ?_⟩
  intro x
  obtain ⟨i, t, rfl⟩ := exists_spine x
  by_cases ha : t = 0
  · subst t
    exact ⟨zero, by simp, Homeomorph.refl _, (spine_zero i).symm⟩
  by_cases hb : t = 1
  · subst t
    exact ⟨spine 0 1, by simp, _, swapSpines_apply 0 i 1⟩
  obtain ⟨f, -, hf⟩ := move_half i (t := t)
    (t.property.1.lt_of_ne (fun h ↦ ha (Subtype.ext h.symm)))
    (t.property.2.lt_of_ne (fun h ↦ hb (Subtype.ext h)))
  refine ⟨spine 0 half, by simp, (swapSpines 0 i).trans f, ?_⟩
  rw [Homeomorph.trans_apply, swapSpines_apply, hf]

/-- Compact sets avoiding the centre meet only finitely many arms. -/
theorem eventually_zero {K : Set Hedgehog} (hK : IsCompact K) (ha : zero ∉ K) :
    ∀ᶠ n in atTop, ∀ x ∈ K, proj n x = 0 := by
  let U (i : ℕ) := {x | proj i x ≠ 0}
  have ho (i) : IsOpen (U i) := isClosed_singleton.isOpen_compl.preimage (continuous_proj i)
  have hsub : K ⊆ ⋃ i, U i := by
    intro x hx
    obtain ⟨i, t, rfl⟩ := exists_spine x
    refine mem_iUnion.mpr ⟨i, ?_⟩
    change proj i (spine i t) ≠ 0
    rw [proj_spine]
    exact fun h ↦ ha (by simpa [h] using hx)
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover U ho hsub
  filter_upwards [eventually_gt_atTop (s.sup id)] with n hn
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hs hx)
  obtain ⟨his, hix⟩ := mem_iUnion.mp hi
  have hne : n ≠ i := ((Finset.le_sup (f := id) his).trans_lt hn).ne'
  rw [eq_spine hix]
  exact proj_other hne _

theorem no_compact_hub {K : Set Hedgehog} (hK : IsCompact K) : K ∉ 𝓝 zero := by
  intro h
  obtain ⟨ε, he, hsub⟩ := Metric.mem_nhds_iff.mp h
  obtain ⟨r, hr, hr'⟩ := exists_between (lt_min he zero_lt_one)
  let t : I := ⟨r, hr.le, (hr'.trans_le (min_le_right _ _)).le⟩
  have hf := eventually_zero (hK.inter_right isOpen_ball.isClosed_compl)
    (show zero ∉ K \ ball zero r from fun hn ↦ hn.2 (mem_ball_self hr))
  obtain ⟨n, hn⟩ := hf.exists
  have hm : spine n t ∈ K := hsub (by rw [mem_ball, radius]; exact hr'.trans_le (min_le_left _ _))
  have heq := hn (spine n t) ⟨hm, by rw [mem_compl_iff, mem_ball, radius]; exact lt_irrefl _⟩
  rw [proj_spine] at heq
  exact hr.ne' (congrArg Subtype.val heq)

theorem hub_fixed (f : Hedgehog ≃ₜ Hedgehog) : f zero = zero := by
  by_contra hn
  obtain ⟨i, t, ht⟩ := exists_spine (f zero)
  have hm : proj i (f zero) ≠ 0 := by
    rw [ht, proj_spine]
    exact fun h ↦ hn (ht.trans (h ▸ spine_zero i))
  apply no_compact_hub ((isCompact_range (continuous_spine i)).image f.symm.continuous)
  have hh := (isClosed_singleton.isOpen_compl.preimage
    ((continuous_proj i).comp f.continuous)).mem_nhds hm
  refine mem_of_superset hh fun x hx ↦ ⟨f x, ⟨_, (eq_spine hx).symm⟩, f.symm_apply_apply x⟩

theorem not_homogeneous : ¬HomogeneousSpace Hedgehog := by
  intro h
  obtain ⟨f, hf⟩ := h.out zero (spine 0 1)
  exact one_ne_zero (spine_injective 0 (hf.symm.trans ((hub_fixed f).trans (spine_zero 0).symm)))

end TopologyByExample.Spaces.CountableMetricHedgehog
