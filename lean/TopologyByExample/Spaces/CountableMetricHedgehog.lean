/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Topology.MetricSpace.Polish

/-!
# A noncompact locally connected Polish space with the fixed-point property

Take all positive coordinate unit segments in a countable sequence space.
They meet only at the origin. A ball about the origin is a union of intervals
through that point. Every point away from the origin has neighborhoods inside
a single interval. The endpoints on distinct axes have no cluster point.

If a continuous self-map moves the origin into a spine, restrict the map to that
spine and then project back to it. The interval fixed-point theorem gives a
positive fixed coordinate, which determines the entire image point. This is the
metric hedgehog example in V. L. Klee, Jr., *Some topological properties of
convex sets*, Trans. Amer. Math. Soc. 78 (1955), §2. We use the positive spines
and the norm of ℓ¹.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/
public section

open Set Topology TopologicalSpace Function Metric Filter

namespace TopologyByExample.Spaces.CountableMetricHedgehog

/-- The Banach space `ℓ¹(ℕ)`. -/
public abbrev E := lp (fun _ : ℕ ↦ ℝ) 1

/-- The carrier set of the countable metric hedgehog inside `ℓ¹(ℕ)`. -/
public abbrev carrier : Set E :=
  {x | (∀ i, x i ∈ Icc (0 : ℝ) 1) ∧ ∀ i j, i ≠ j → x i = 0 ∨ x j = 0}

/-- The countable metric hedgehog with unit spines in `ℓ¹`. -/
public abbrev Hedgehog := ↥carrier

private theorem coordinate_continuous (i : ℕ) : Continuous (fun x : E ↦ x i) :=
  (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 1 i).continuous

/-- The carrier of the hedgehog is closed in `ℓ¹`. -/
public theorem closed_carrier : IsClosed carrier := by
  simp only [carrier, ofPred_and, ofPred_forall, ofPred_or]
  apply IsClosed.inter
  · exact isClosed_iInter (fun i ↦ isClosed_Icc.preimage (coordinate_continuous i))
  · exact isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ : i ≠ j ↦
      (isClosed_eq (coordinate_continuous i) continuous_const).union
        (isClosed_eq (coordinate_continuous j) continuous_const)

private noncomputable def zero : Hedgehog :=
  ⟨0, fun _ ↦ ⟨le_rfl, zero_le_one⟩, fun _ _ _ ↦ Or.inl rfl⟩

private noncomputable def spine (i : ℕ) (t : unitInterval) : Hedgehog :=
  ⟨lp.single 1 i (t : ℝ), fun j ↦ by
    by_cases h : j = i
    · subst j; simp
    · rw [lp.single_apply_ne 1 i _ h]; exact ⟨le_rfl, zero_le_one⟩, fun j k hjk ↦ by
    by_cases hj : j = i
    · exact Or.inr (lp.single_apply_ne _ _ _ (hjk.symm.trans_eq hj))
    · exact Or.inl (lp.single_apply_ne _ _ _ hj)⟩

private def proj (i : ℕ) (x : Hedgehog) : unitInterval := ⟨x.val i, x.property.1 i⟩

private theorem continuous_proj (i : ℕ) : Continuous (proj i) :=
  ((coordinate_continuous i).comp continuous_subtypeVal).subtype_mk _

private theorem continuous_spine (i : ℕ) : Continuous (spine i) :=
  ((lp.isometry_single (E := fun _ : ℕ ↦ ℝ) (p := 1) i).continuous.comp
    continuous_subtypeVal).subtype_mk _

@[simp] private theorem proj_spine (i : ℕ) (t : unitInterval) : proj i (spine i t) = t :=
  Subtype.ext (lp.single_apply_self (E := fun _ : ℕ ↦ ℝ) 1 i _)

@[simp] private theorem spine_zero (i : ℕ) : spine i 0 = zero := Subtype.ext (lp.single_zero ..)

private theorem eq_spine {x : Hedgehog} {i : ℕ} (hi : proj i x ≠ 0) : x = spine i (proj i x) := by
  apply Subtype.ext
  ext j
  by_cases h : j = i
  · subst j; exact (lp.single_apply_self (E := fun _ : ℕ ↦ ℝ) 1 i _).symm
  · have hne : x.val i ≠ 0 := fun he ↦ hi (Subtype.ext he)
    exact ((x.property.2 j i h).resolve_right hne).trans
      (lp.single_apply_ne (E := fun _ : ℕ ↦ ℝ) 1 i (x.val i) h).symm

private theorem exists_spine (x : Hedgehog) : ∃ i t, x = spine i t := by
  by_cases h : ∃ i, proj i x ≠ 0
  · obtain ⟨i, hi⟩ := h; exact ⟨i, _, eq_spine hi⟩
  · push Not at h
    refine ⟨0, 0, ?_⟩
    rw [spine_zero]; apply Subtype.ext; ext i; exact congrArg Subtype.val (h i)

private theorem radius (i : ℕ) (t : unitInterval) : dist (spine i t) zero = t := by
  change dist (lp.single (E := fun _ : ℕ ↦ ℝ) 1 i (t : ℝ)) 0 = _
  rw [dist_zero_right, lp.norm_single (by norm_num : (0 : ENNReal) < 1),
    Real.norm_eq_abs, abs_of_nonneg t.property.1]

private theorem cover_spines : (⋃ i, range (spine i)) = univ :=
  eq_univ_of_forall fun x ↦ by
    obtain ⟨i, t, rfl⟩ := exists_spine x
    exact mem_iUnion.2 ⟨i, mem_range_self t⟩

/-- The countable metric hedgehog is separable. -/
public theorem separable : SeparableSpace Hedgehog := by
  apply isSeparable_univ_iff.1
  rw [← cover_spines]
  exact IsSeparable.iUnion fun i ↦ isSeparable_range (continuous_spine i)

private theorem preconnected_center_ball {r : ℝ} (hr : 0 < r) :
    IsPreconnected (ball zero r) := by
  let J : Set unitInterval := {t | (t : ℝ) < r}
  have hJ : IsPreconnected J := Set.OrdConnected.isPreconnected
    ⟨fun _ _ b hb z hz ↦ lt_of_le_of_lt (show (z : ℝ) ≤ (b : ℝ) from hz.2) hb⟩
  have he : ball zero r = ⋃ i, spine i '' J := by
    ext x; constructor
    · intro hx
      obtain ⟨i, t, rfl⟩ := exists_spine x
      exact mem_iUnion.2 ⟨i, t, by simpa [J, mem_ball, radius] using hx, rfl⟩
    · intro hx
      obtain ⟨i, t, ht, rfl⟩ := mem_iUnion.1 hx
      rw [mem_ball, radius]; exact ht
  rw [he]
  exact isPreconnected_iUnion ⟨zero, mem_iInter.2 fun i ↦ ⟨0, hr, spine_zero i⟩⟩
    fun i ↦ hJ.image _ (continuous_spine i).continuousOn

/-- The countable metric hedgehog is locally connected. -/
public theorem locallyConnected : LocallyConnectedSpace Hedgehog := by
  apply locallyConnectedSpace_iff_connected_subsets.2
  intro x U hU
  by_cases hz : x = zero
  · subst x
    obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.1 hU
    exact ⟨ball zero r, ball_mem_nhds _ hr, preconnected_center_ball hr, hsub⟩
  obtain ⟨i, t, rfl⟩ := exists_spine x
  have ht : 0 < t := bot_lt_iff_ne_bot.mpr fun he ↦ hz (he ▸ spine_zero i)
  have hW : spine i ⁻¹' U ∩ Ioi 0 ∈ 𝓝 t :=
    inter_mem ((continuous_spine i).continuousAt hU) (Ioi_mem_nhds ht)
  obtain ⟨J, hJ, hJc, hsub⟩ := locallyConnectedSpace_iff_connected_subsets.1
    (locallyConnectedSpace_of_orderTopology : LocallyConnectedSpace unitInterval) t _ hW
  refine ⟨spine i '' J, ?_, hJc.image _ (continuous_spine i).continuousOn,
    fun _ ⟨s, hs, he⟩ ↦ he ▸ (hsub hs).1⟩
  have hN : proj i ⁻¹' J ∈ 𝓝 (spine i t) :=
    (continuous_proj i).continuousAt (by simpa using hJ)
  refine mem_of_superset hN fun y hy ↦ ⟨proj i y, hy, (eq_spine ?_).symm⟩
  exact fun he ↦ (hsub hy).2.ne' (congrArg Subtype.val he)

/-- The countable metric hedgehog is not compact. -/
public theorem not_compact : ¬ CompactSpace Hedgehog := by
  intro h
  let U (i : ℕ) := ball zero 1 ∪ proj i ⁻¹' Ioi 0
  have ho (i) : IsOpen (U i) := isOpen_ball.union (isOpen_Ioi.preimage (continuous_proj i))
  have hcover : univ ⊆ ⋃ i, U i := by
    intro x _
    obtain ⟨i, t, rfl⟩ := exists_spine x
    apply mem_iUnion.2; use i
    by_cases ht : t = 0
    · subst t; exact Or.inl (by simp)
    · right; change 0 < proj i (spine i t); rw [proj_spine]; exact bot_lt_iff_ne_bot.mpr ht
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover U ho hcover
  obtain ⟨i, hi⟩ := s.finite_toSet.exists_notMem
  obtain ⟨j, hj⟩ := mem_iUnion.1 (hs (mem_univ (spine i 1)))
  obtain ⟨hjs, hjU⟩ := mem_iUnion.1 hj
  have hne : j ≠ i := fun he ↦ hi (he ▸ hjs)
  rcases hjU with hb | hp
  · simp [mem_ball, radius] at hb
  · have he : proj j (spine i 1) = 0 :=
      Subtype.ext (lp.single_apply_ne (E := fun _ : ℕ ↦ ℝ) 1 i _ hne)
    exact (lt_irrefl (0 : unitInterval)) (he ▸ hp)

/-- The countable metric hedgehog has the fixed-point property. -/
public theorem fpp : FixedPointProperty Hedgehog := by
  refine ⟨fun f hf ↦ ?_⟩
  by_cases hz : f zero = zero
  · exact ⟨zero, hz⟩
  obtain ⟨i, u, hu⟩ := exists_spine (f zero)
  have hne : u ≠ 0 := fun he ↦ hz (hu.trans (he ▸ spine_zero i))
  let g := proj i ∘ f ∘ spine i
  have hg : Continuous g := (continuous_proj i).comp (hf.comp (continuous_spine i))
  obtain ⟨t, ht⟩ := intermediate_value_univ₂ continuous_id hg
    (a := (0 : unitInterval)) (b := (1 : unitInterval)) bot_le le_top
  have ht0 : t ≠ 0 := by
    rintro rfl
    apply hne
    simpa [g, hu] using ht.symm
  have hproj : proj i (f (spine i t)) = t := ht.symm
  have hneproj : proj i (f (spine i t)) ≠ 0 := fun he ↦ ht0 (hproj.symm.trans he)
  exact ⟨spine i t, (eq_spine hneproj).trans (congrArg (spine i) hproj)⟩

/-- The countable metric hedgehog is completely metrizable. -/
public theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace Hedgehog := by
  have : CompleteSpace Hedgehog := closed_carrier.isComplete.completeSpace_coe
  infer_instance

/-- The countable metric hedgehog is σ-compact, as the countable union of its compact spines. -/
public theorem sigmaCompactSpace : SigmaCompactSpace Hedgehog :=
  ⟨fun i ↦ range (spine i), fun i ↦ isCompact_range (continuous_spine i), by
    ext x
    simp only [mem_iUnion, mem_range, mem_univ, iff_true]
    obtain ⟨i, u, rfl⟩ := exists_spine x
    exact ⟨i, u, rfl⟩⟩

end TopologyByExample.Spaces.CountableMetricHedgehog
