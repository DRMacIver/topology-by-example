/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Topology.UrysohnsLemma

/-!
# Deforming a space off a point

An instantaneous deformation away from a point gives arbitrarily small deformations
whose last maps omit it. The displacement estimate only uses continuity at the
distinguished point at time zero. Small deformations can in turn be localised
to any specified neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.UnstablePoint

/-- A deformation of the identity missing the point at every positive time. -/
def InstantPush {X : Type*} [TopologicalSpace X] (a : X) : Prop :=
  ∃ H : X × I → X, Continuous H ∧ (∀ x, H (x, 0) = x) ∧
    ∀ (x : X) (t : I), 0 < (t : ℝ) → H (x, t) ≠ a

/-- The point has a singleton fibre under a retraction of the cylinder onto its base. -/
theorem instantPush_iff_retraction {X : Type*} [TopologicalSpace X] (a : X) :
    InstantPush a ↔ ∃ r : X × I → X, Continuous r ∧ (∀ x, r (x, 0) = x) ∧
      ∀ p : X × I, r p = a ↔ p = (a, 0) := by
  constructor
  · rintro ⟨H, hH, h₀, hm⟩
    refine ⟨H, hH, h₀, fun ⟨x, t⟩ ↦ ?_⟩
    constructor
    · intro h
      by_cases ht : t = 0
      · subst t
        rw [h₀] at h
        rw [h]
      · exact (hm x t (unitInterval.pos_iff_ne_zero.mpr ht) h).elim
    · rintro h
      rw [h, h₀]
  · rintro ⟨r, hr, h₀, hf⟩
    refine ⟨r, hr, h₀, fun x t ht h ↦ ?_⟩
    exact (ne_of_gt (unitInterval.coe_pos.mp ht)) (congrArg Prod.snd ((hf _).mp h))

variable {X : Type*} [MetricSpace X] {a : X}

/-- Arbitrarily small deformations of the identity whose last maps omit the point. -/
def SmallPushes (a : X) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ H : X × I → X, Continuous H ∧ (∀ x, H (x, 0) = x) ∧
    (∀ x t, dist x (H (x, t)) < ε) ∧ ∀ x, H (x, 1) ≠ a

/-- A time function which is one on a closed set and zero outside an open neighbourhood. -/
theorem timeCutoff {K U : Set X} (hc : IsClosed K) (ho : IsOpen U) (hs : K ⊆ U) :
    ∃ u : X → I, Continuous u ∧ (∀ x ∈ K, u x = 1) ∧ ∀ x ∉ U, u x = 0 := by
  obtain ⟨f, hz, ho', hf⟩ := exists_continuous_zero_one_of_isClosed ho.isClosed_compl hc
    (Set.disjoint_left.mpr fun _ hx hk ↦ hx (hs hk))
  exact ⟨fun x ↦ ⟨f x, hf x⟩, f.continuous.subtype_mk _, fun _ hx ↦ Subtype.ext (ho' hx),
    fun _ hx ↦ Subtype.ext (hz hx)⟩

/-- An instantaneous deformation gives a small one by slowing it down near the point
and switching it off everywhere else. No compactness is required. -/
theorem InstantPush.smallPushes (h : InstantPush a) : SmallPushes a := by
  obtain ⟨H, hH, h₀, hm⟩ := h
  intro ε hε
  have hnear : {p : X × I | dist p.1 (H p) < ε} ∈ 𝓝 (a, (0 : I)) := by
    apply (isOpen_lt (continuous_fst.dist hH) continuous_const).mem_nhds
    change dist a (H (a, 0)) < ε
    rwa [h₀, dist_self]
  obtain ⟨U, V, ho, ha, hV, hz, hs⟩ := mem_nhds_prod_iff'.mp hnear
  obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.mp (hV.mem_nhds hz)
  let s : I := ⟨min 1 (r / 2), le_min zero_le_one (half_pos hr).le, min_le_left _ _⟩
  have hpos : 0 < (s : ℝ) := lt_min zero_lt_one (half_pos hr)
  obtain ⟨u, hu, hu₁, hu₀⟩ := timeCutoff isClosed_singleton ho (singleton_subset_iff.mpr ha)
  refine ⟨fun p ↦ H (p.1, s * (u p.1 * p.2)),
    hH.comp (continuous_fst.prodMk (continuous_const.mul
      ((hu.comp continuous_fst).mul continuous_snd))), fun x ↦ ?_, fun x t ↦ ?_, fun x ↦ ?_⟩
  · simp only [mul_zero, h₀]
  · dsimp only
    by_cases hx : x ∈ U
    · refine @hs (x, s * (u x * t)) ⟨hx, hb ?_⟩
      change s * (u x * t) ∈ ball (0 : I) r
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, Set.Icc.coe_zero, sub_zero,
        abs_of_nonneg (s * (u x * t)).property.1]
      have hle : (↑(s * (u x * t)) : ℝ) ≤ ↑s := unitInterval.mul_le_left
      exact hle.trans_lt ((min_le_right 1 (r / 2)).trans_lt (half_lt_self hr))
    · rwa [hu₀ x hx, zero_mul, mul_zero, h₀, dist_self]
  · dsimp only
    by_cases hxt : s * (u x * 1) = 0
    · rw [hxt, h₀]
      intro he
      rw [he, hu₁ a rfl, one_mul, mul_one] at hxt
      exact hpos.ne' (congrArg Subtype.val hxt)
    · exact hm x _ (unitInterval.pos_iff_ne_zero.mpr hxt)

/-- Small pushes can be supported in any neighbourhood of the distinguished point. -/
theorem SmallPushes.localize (h : SmallPushes a) {U : Set X} (ho : IsOpen U) (ha : a ∈ U)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ H : X × I → X, Continuous H ∧ (∀ x, H (x, 0) = x) ∧
      (∀ x t, dist x (H (x, t)) < ε) ∧ (∀ x, H (x, 1) ≠ a) ∧
      ∀ x ∉ U, ∀ t, H (x, t) = x := by
  obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.mp (ho.mem_nhds ha)
  obtain ⟨H, hH, h₀, hs, hm⟩ := h (min ε (r / 2)) (lt_min hε (half_pos hr))
  obtain ⟨u, hu, hu₁, hu₀⟩ := timeCutoff isClosed_closedBall ho
    ((closedBall_subset_ball (half_lt_self hr)).trans hb)
  refine ⟨fun p ↦ H (p.1, u p.1 * p.2),
    hH.comp (continuous_fst.prodMk ((hu.comp continuous_fst).mul continuous_snd)),
    fun x ↦ ?_, fun x t ↦ (hs x _).trans_le (min_le_left _ _), fun x hxa ↦ ?_, fun x hx t ↦ ?_⟩
  · simp only [mul_zero, h₀]
  · dsimp only at hxa
    have hd := (hs x (u x * 1)).trans_le (min_le_right _ _)
    rw [hxa] at hd
    rw [hu₁ _ (Metric.mem_closedBall.mpr hd.le), one_mul] at hxa
    exact hm x hxa
  · simp only [hu₀ x hx, zero_mul, h₀]

/-- Push a map off a point relative to any set whose image closure misses it.
In particular this applies to compact parts of the domain already missing the point. -/
theorem SmallPushes.relative {Y : Type*} [TopologicalSpace Y] (h : SmallPushes a)
    {f : Y → X} (hf : Continuous f) {K : Set Y} (ha : a ∉ closure (f '' K))
    {ε : ℝ} (hε : 0 < ε) :
    ∃ H : Y × I → X, Continuous H ∧ (∀ y, H (y, 0) = f y) ∧
      (∀ y t, dist (f y) (H (y, t)) < ε) ∧ (∀ y, H (y, 1) ≠ a) ∧
      ∀ y ∈ K, ∀ t, H (y, t) = f y := by
  obtain ⟨H, hH, h₀, hs, hm, hr⟩ := h.localize isClosed_closure.isOpen_compl ha hε
  refine ⟨fun p ↦ H (f p.1, p.2), hH.comp ((hf.comp continuous_fst).prodMk continuous_snd),
    fun y ↦ h₀ (f y), fun y ↦ hs (f y), fun y ↦ hm (f y), fun y hy ↦ ?_⟩
  exact hr _ (fun hn ↦ hn (subset_closure (mem_image_of_mem f hy)))

end TopologyByExample.UnstablePoint
