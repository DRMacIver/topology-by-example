/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Lifting
import Mathlib.Tactic.Linarith

/-!
# Embedding a compact closure into a dense linear image, relative to a closed set

Suppose the closure of the image of an open convex set under an injective
operator is compact. We can embed the whole closure arbitrarily close to the
identity, fixing a prescribed closed set and sending every other point into
the image. The tolerance on the complement is at most the distance to the
fixed set. This gives both injectivity and continuity across the fixed set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.Banach

variable {X : Type*} [MetricSpace X] {C : Set X}

private theorem extend_identity (hC : IsClosed C)
    {g : ↥(Cᶜ) → X} (hg : Continuous g) (hi : Function.Injective g)
    (hd : ∀ x, ∀ y ∈ C, dist (g x) x.val < dist x.val y) :
    ∃ f : X → X, Continuous f ∧ Function.Injective f ∧ EqOn f id C ∧
      ∀ x : ↥(Cᶜ), f x = g x := by
  classical
  let f := fun x ↦ if h : x ∈ C then x else g ⟨x, h⟩
  have hfix (x) (hx : x ∈ C) : f x = x := dite_eq_left hx
  have he (x : ↥(Cᶜ)) : f x = g x := dite_eq_right x.property
  have hh : ContinuousOn f Cᶜ :=
    continuousOn_iff_continuous_domRestrict.mpr (hg.congr fun x ↦ (he x).symm)
  have hm (x : ↥(Cᶜ)) : g x ∉ C := fun h ↦ (hd x _ h).ne (dist_comm ..)
  refine ⟨f, continuous_iff_continuousAt.mpr fun x ↦ ?_, ?_, fun x hx ↦ hfix x hx, he⟩
  · by_cases hx : x ∈ C
    · rw [ContinuousAt, hfix x hx]
      refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
      filter_upwards [ball_mem_nhds x (half_pos hε)] with y hy
      rw [mem_ball] at hy
      by_cases hy' : y ∈ C
      · rw [hfix y hy']
        exact hy.trans (half_lt_self hε)
      rw [he ⟨y, hy'⟩]
      exact (dist_triangle _ y _).trans_lt (by
        have := hd ⟨y, hy'⟩ x hx
        change dist (g ⟨y, hy'⟩) y < dist y x at this
        linarith)
    exact hh.continuousAt (hC.isOpen_compl.mem_nhds hx)
  · intro x y hxy
    by_cases hx : x ∈ C
    · rw [hfix x hx] at hxy
      by_cases hy : y ∈ C
      · exact hxy.trans (hfix y hy)
      rw [he ⟨y, hy⟩] at hxy
      exact (hm _ (hxy ▸ hx)).elim
    rw [he ⟨x, hx⟩] at hxy
    by_cases hy : y ∈ C
    · rw [hfix y hy] at hxy
      exact (hm _ (hxy.symm ▸ hy)).elim
    rw [he ⟨y, hy⟩] at hxy
    exact congrArg Subtype.val (hi hxy)

private theorem tolerance (hC : IsClosed C) {ε : ℝ} (hε : 0 < ε) :
    ∃ r : ↥(Cᶜ) → ℝ, Continuous r ∧ (∀ x, 0 < r x) ∧
      (∀ x, r x ≤ ε) ∧ ∀ x, ∀ y ∈ C, r x ≤ dist x.val y := by
  rcases eq_empty_or_nonempty C with he | hn
  · exact ⟨fun _ ↦ ε, continuous_const, fun _ ↦ hε, fun _ ↦ le_rfl,
      fun _ _ hy ↦ (he ▸ hy : _ ∈ (∅ : Set X)).elim⟩
  exact ⟨fun x ↦ min ε (infDist x.val C),
    continuous_const.min ((continuous_infDist_pt C).comp continuous_subtypeVal),
    fun x ↦ lt_min hε ((hC.notMem_iff_infDist_pos hn).mp x.property),
    fun _ ↦ min_le_left .., fun _ _ hy ↦ (min_le_right ..).trans (infDist_le_dist_of_mem hy)⟩

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- A compact closure can be embedded arbitrarily close to the identity
into the image of the open convex set together with any prescribed closed
subset, fixing that subset pointwise. -/
theorem exists_relative_embedding [CompleteSpace E] (hi : ¬ FiniteDimensional ℝ E)
    {L : E →L[ℝ] F} (hl : Function.Injective L) {U : Set E} (ho : IsOpen U) (hc : Convex ℝ U)
    {K : Set F} (hk : IsCompact K) (he : K = closure (L '' U))
    {A : Set K} (ha : IsClosed A) {ε : ℝ} (hε : 0 < ε) :
    ∃ f : K → K, IsEmbedding f ∧ EqOn f id A ∧ (∀ x, dist (f x) x < ε) ∧
      ∀ x, f x ∈ A ∨ (f x).val ∈ L '' U := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let : LocallyCompactSpace ↥(Aᶜ) := ha.isOpen_compl.locallyCompactSpace
  obtain ⟨r, hr, hp, hle, hd⟩ := tolerance ha hε
  have hm (x : ↥(Aᶜ)) : x.val.val ∈ closure (L '' U) := he ▸ x.val.property
  obtain ⟨g, hg, hgi, hgd⟩ := exists_injective_lift hi ho hc L
    (continuous_subtypeVal.comp continuous_subtypeVal) hm hr hp
  have hu (x) : L (g x) ∈ L '' U := mem_image_of_mem L (hgd x).1
  let k := fun x ↦ (⟨L (g x), he.symm ▸ subset_closure (hu x)⟩ : K)
  have hki : Function.Injective k := fun _ _ h ↦ hgi (hl (congrArg Subtype.val h))
  have hkd (x) : dist (k x) x.val < r x := (hgd x).2
  obtain ⟨f, hf, hfi, hfix, hfk⟩ := extend_identity ha
    ((L.continuous.comp hg).subtype_mk _) hki (fun x y hy ↦ (hkd x).trans_le (hd x y hy))
  refine ⟨f, (hf.isClosedEmbedding hfi).isEmbedding, hfix, fun x ↦ ?_, fun x ↦ ?_⟩
  · by_cases hx : x ∈ A
    · simpa only [hfix hx, id, dist_self] using hε
    rw [hfk ⟨x, hx⟩]
    exact (hkd _).trans_le (hle _)
  · by_cases hx : x ∈ A
    · exact Or.inl ((hfix hx).symm ▸ hx)
    rw [hfk ⟨x, hx⟩]
    exact Or.inr (hu _)

end TopologyByExample.Banach
