/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointIsotopy
import Mathlib.Topology.UnitInterval

/-!
# Composing local isotopies that make progress in a common coordinate

Local motions need not commute. It suffices that near each point there is a single
real-valued function that strictly increases at every nonstationary step.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Filter Topology

namespace TopologyByExample.FixedPointIndex.Isotopy

open scoped unitInterval

variable {X : Type*} [TopologicalSpace X]

/-- Near each starting point and time zero, a step is stationary or strictly
increases the local test. At positive time it must move all inputs in `U`. -/
@[expose] def Advances (F : Isotopy X) (l : X → X → ℝ) (U : Set X) : Prop :=
  ∀ x, ∀ᶠ p : I × X in 𝓝 (0, x),
    (F.map p.1 p.2 = p.2 ∧ (p.1 = 0 ∨ p.2 ∉ U)) ∨ l x p.2 < l x (F.map p.1 p.2)

variable {F G : Isotopy X} {l : X → X → ℝ} {U V : Set X}

/-- Two simultaneous isotopies increase the test on the union of the moving regions. -/
theorem Advances.trans (hf : F.Advances l U) (hg : G.Advances l V) :
    (F.trans G).Advances l (U ∪ V) := by
  intro x
  have h : Tendsto (fun p : I × X ↦ (p.1, F.map p.1 p.2)) (𝓝 (0, x)) (𝓝 (0, x)) := by
    simpa only [F.start] using
      (continuous_fst.prodMk F.continuous).continuousAt.tendsto (x := (0, x))
  filter_upwards [hf x, h.eventually (hg x)] with ⟨t, y⟩ hy hz
  change (G.map t (F.map t y) = y ∧ (t = 0 ∨ y ∉ U ∪ V)) ∨
    l x y < l x (G.map t (F.map t y))
  rcases hy with ⟨hfy, hu⟩ | hfy
  · simp only [hfy] at hz ⊢
    rcases hz with ⟨hgy, hv⟩ | hgy
    · exact Or.inl ⟨hgy, by
        refine or_iff_not_imp_left.mpr fun h ↦ ?_
        exact fun hy ↦ hy.elim (hu.resolve_left h) (hv.resolve_left h)⟩
    · exact Or.inr hgy
  · right
    rcases hz with ⟨hgy, -⟩ | hgy
    · exact hfy.trans_eq (congrArg (l x) hgy.symm)
    · exact hfy.trans hgy

/-- Local motion detected by compatible tests gives simultaneous motion on a compact set. -/
theorem advances_on_compact {K : Set X} (hK : IsCompact K)
    (h : ∀ x ∈ K, ∃ U ∈ 𝓝 x, ∃ F : Isotopy X, F.Advances l U) :
    ∃ F : Isotopy X, F.Advances l K := by
  classical
  choose U hU F hF using fun x : K ↦ h x x.property
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover (fun x : K ↦ interior (U x))
    (fun _ ↦ isOpen_interior) (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, mem_interior_iff_mem_nhds.mpr
      (hU ⟨x, hx⟩)⟩)
  have aux (t : Finset K) : ∃ G : Isotopy X, G.Advances l (⋃ x ∈ t, U x) := by
    induction t using Finset.induction_on with
    | empty =>
      refine ⟨refl X, fun x ↦ Eventually.of_forall fun p ↦ Or.inl ⟨rfl, Or.inr ?_⟩⟩
      simp
    | @insert x t _ ih =>
      obtain ⟨G, hg⟩ := ih
      rw [Finset.set_biUnion_insert]
      exact ⟨_, (hF x).trans hg⟩
  obtain ⟨G, hg⟩ := aux s
  have hk : K ⊆ ⋃ x ∈ s, U x :=
    hs.trans (iUnion₂_mono fun _ _ ↦ interior_subset)
  refine ⟨G, fun x ↦ (hg x).mono ?_⟩
  exact fun _ hp ↦ hp.imp_left fun h ↦ ⟨h.1, h.2.imp_right (mt (fun hy ↦ hk hy))⟩

/-- With a compact parameter space the time interval is uniform in the starting point. -/
theorem Advances.eventually [CompactSpace X] (h : F.Advances l univ) :
    ∀ᶠ t in 𝓝 (0 : I), t ≠ 0 → ∀ x, F.map t x ≠ x := by
  have hv : ∀ᶠ t in 𝓝 (0 : I), ∀ x ∈ (univ : Set X), t ≠ 0 → F.map t x ≠ x := by
    refine isCompact_univ.eventually_forall_of_forall_eventually fun x _ ↦ ?_
    filter_upwards [h x] with p hp ht he
    rcases hp with ⟨-, hh⟩ | hh
    · exact hh.elim ht (fun hn ↦ hn (mem_univ _))
    · exact hh.ne (congrArg (l x) he.symm)
  exact hv.mono fun _ ht hn x ↦ ht x (mem_univ _) hn

/-- Multiplying the time coordinate by a fixed scalar is continuous. -/
theorem continuous_shorten (t : I) :
    Continuous fun p : I × X ↦ (p.1 * t, p.2) := by
  exact (((continuous_subtypeVal.comp continuous_fst).mul
    (continuous_const (y := (t : ℝ)))).subtype_mk _).prodMk continuous_snd

/-- Stop an isotopy at time `t`, rescaling the parameter interval. -/
@[expose] def stop (F : Isotopy X) (t : I) : Isotopy X where
  map s := F.map (s * t)
  start x := by rw [zero_mul, F.start]
  continuous := F.continuous.comp (continuous_shorten t)
  continuous_symm :=
    F.continuous_symm.comp (continuous_shorten t)

/-- A short initial segment is as small as desired and moves every point
at every positive time when the local tests cover the space. -/
theorem small_of_advances {Y : Type*} [MetricSpace Y] [CompactSpace Y] {G : Isotopy Y}
    {q : Y → Y → ℝ} (hG : G.Advances q univ) {ε : ℝ} (hε : 0 < ε) :
    ∃ H : Isotopy Y, (∀ t x, dist (H.map t x) x < ε) ∧
      ∀ t : I, t ≠ 0 → ∀ x, H.map t x ≠ x := by
  have hs : ∀ᶠ t in 𝓝 (0 : I), ∀ y ∈ (univ : Set Y), dist (G.map t y) y < ε := by
    refine isCompact_univ.eventually_forall_of_forall_eventually fun y _ ↦ ?_
    refine (G.continuous.dist continuous_snd).continuousAt.eventually (gt_mem_nhds ?_)
    simpa only [G.start, dist_self] using hε
  obtain ⟨δ, hδ, hd⟩ := Metric.mem_nhds_iff.mp (hs.and hG.eventually)
  obtain ⟨a, ha, ha'⟩ := exists_between (lt_min hδ one_pos)
  let t : I := ⟨a, ha.le, (lt_min_iff.mp ha').2.le⟩
  have hm (s : I) : s * t ∈ ball (0 : I) δ := by
    rw [mem_ball, Subtype.dist_eq, Real.dist_eq, show ((0 : I) : ℝ) = 0 from rfl,
      sub_zero,
      abs_of_nonneg (s * t).property.1]
    exact lt_of_le_of_lt (mul_le_of_le_one_left t.property.1 s.property.2) (lt_min_iff.mp ha').1
  refine ⟨G.stop t, fun s y ↦ (hd (hm s)).1 y (mem_univ _), fun s hn ↦ ?_⟩
  have ht : t ≠ 0 := fun he ↦ ha.ne' (congrArg Subtype.val he)
  exact (hd (hm s)).2 (mul_ne_zero hn ht)

end TopologyByExample.FixedPointIndex.Isotopy
