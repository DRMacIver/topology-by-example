/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3116.BaireCopy
public import Mathlib.Topology.TietzeExtension
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Logic.Equiv.Nat

/-!
# Convergent sequences in compact metrizable spaces and interpolation

Two facts used for TBE-OP-3116.

* An infinite compact metrizable space contains a convergent family `s : ℕ × ℕ → X` of distinct
  points, none equal to its limit `x₀` (`exists_injective_tendsto`).
* For such a family, every `y : ℕ × ℕ → ℝ` tending to `0` along the cofinite filter is the
  restriction of a continuous function `f : X → ℝ` vanishing at `x₀`, that is
  `f (s p) = y p` for all `p` (`exists_continuous_interpolate`). The function on the compact set
  `{x₀} ∪ range s` is continuous because the points `s p` are isolated in it, and Tietze's theorem
  extends it.

These are the elementary first steps of the proof of Proposition 5.4 of Krupski and
Marciszewski (arXiv:1503.04229), which was read directly: the restriction map from `C_p(X)` onto
the function space of a convergent sequence is surjective.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3116

variable {X : Type*} [TopologicalSpace X]

private theorem exists_strictAnti_seq {Y : Type*} [MetricSpace Y] {x : Y}
    (hx : ∀ r > 0, ∃ y, y ≠ x ∧ dist y x < r) :
    ∃ u : ℕ → Y, Function.Injective u ∧ (∀ n, u n ≠ x) ∧ Tendsto u atTop (𝓝 x) := by
  choose pick hpick using hx
  let r : ℕ → ℝ := fun n => 1 / ((n : ℝ) + 1)
  have hr : ∀ n, 0 < r n := fun n => by positivity
  let u : ℕ → {y : Y // y ≠ x ∧ dist y x < 1} := fun n => Nat.rec
    ⟨pick 1 one_pos, (hpick 1 one_pos).1, (hpick 1 one_pos).2⟩
    (fun n v => ⟨pick (min (dist v.val x) (r (n + 1)))
        (lt_min (dist_pos.2 v.property.1) (hr _)),
      (hpick _ _).1,
      lt_of_lt_of_le (hpick _ _).2 ((min_le_left _ _).trans v.property.2.le)⟩) n
  have hstep : ∀ n, dist (u (n + 1)).val x < min (dist (u n).val x) (r (n + 1)) :=
    fun n => (hpick _ _).2
  have hanti : StrictAnti fun n => dist (u n).val x :=
    strictAnti_nat_of_succ_lt fun n => (hstep n).trans_le (min_le_left _ _)
  have hlt : ∀ n, dist (u n).val x < r n := by
    intro n
    cases n with
    | zero => simpa [r] using (u 0).property.2
    | succ n => exact (hstep n).trans_le (min_le_right _ _)
  refine ⟨fun n => (u n).val, fun a b h => hanti.injective (by simp only [h]),
    fun n => (u n).property.1, ?_⟩
  refine tendsto_iff_dist_tendsto_zero.2 (squeeze_zero (fun _ => dist_nonneg)
    (fun n => (hlt n).le) ?_)
  exact tendsto_one_div_add_atTop_nhds_zero_nat

/-- An infinite compact metrizable space contains a family of distinct points indexed by
`ℕ × ℕ`, converging along the cofinite filter to a point different from all of them. -/
theorem exists_injective_tendsto [Infinite X] [CompactSpace X]
    [TopologicalSpace.MetrizableSpace X] :
    ∃ (x₀ : X) (s : ℕ × ℕ → X), Function.Injective s ∧ (∀ p, s p ≠ x₀) ∧
      Tendsto s cofinite (𝓝 x₀) := by
  let _ := TopologicalSpace.metrizableSpaceMetric X
  obtain ⟨x₀, -, hacc⟩ :=
    (Set.infinite_univ (α := X)).exists_accPt_of_subset_isCompact isCompact_univ (subset_univ _)
  have hx : ∀ r > 0, ∃ y, y ≠ x₀ ∧ dist y x₀ < r := by
    intro r hr
    obtain ⟨y, ⟨hy, -⟩, hne⟩ := accPt_iff_nhds.1 hacc _ (Metric.ball_mem_nhds x₀ hr)
    exact ⟨y, hne, hy⟩
  obtain ⟨u, hinj, hne, htends⟩ := exists_strictAnti_seq hx
  refine ⟨x₀, u ∘ Nat.pairEquiv, hinj.comp Nat.pairEquiv.injective, fun p => hne _, ?_⟩
  rw [← Nat.cofinite_eq_atTop] at htends
  exact htends.comp Nat.pairEquiv.injective.tendsto_cofinite

/-- Interpolation along a convergent family of distinct points: a real family tending to `0`
along the cofinite filter is the trace of a continuous function vanishing at the limit. -/
theorem exists_continuous_interpolate [T2Space X] [NormalSpace X] {x₀ : X}
    {s : ℕ × ℕ → X} (hs : Function.Injective s) (hne : ∀ p, s p ≠ x₀)
    (hlim : Tendsto s cofinite (𝓝 x₀)) {y : ℕ × ℕ → ℝ} (hy : Tendsto y cofinite (𝓝 0)) :
    ∃ f : C(X, ℝ), f x₀ = 0 ∧ ∀ p, f (s p) = y p := by
  classical
  set K : Set X := insert x₀ (range s) with hK
  have hKc : IsClosed K := (hlim.isCompact_insert_range_of_cofinite).isClosed
  let φ : X → ℝ := fun z => if h : ∃ p, s p = z then y h.choose else 0
  have hφs : ∀ p, φ (s p) = y p := by
    intro p
    have h : ∃ q, s q = s p := ⟨p, rfl⟩
    simp only [φ]
    rw [dite_eq_left_of_eq_true (eq_true h), hs h.choose_spec]
  have hφ0 : φ x₀ = 0 := by
    have h : ¬ ∃ p, s p = x₀ := fun ⟨p, hp⟩ => hne p hp
    simp only [φ]
    rw [dite_eq_right_of_eq_false (eq_false h)]
  have hcont : ContinuousOn φ K := by
    rintro z (rfl | ⟨p₀, rfl⟩)
    · refine Metric.tendsto_nhds.2 fun ε hε => ?_
      have hF : {p | ¬ dist (y p) 0 < ε}.Finite :=
        eventually_cofinite.1 (Metric.tendsto_nhds.1 hy ε hε)
      have hW : (s '' {p | ¬ dist (y p) 0 < ε})ᶜ ∈ 𝓝 z := by
        refine (hF.image s).isClosed.isOpen_compl.mem_nhds ?_
        rintro ⟨p, -, hp⟩
        exact hne p hp
      filter_upwards [mem_nhdsWithin_of_mem_nhds hW, self_mem_nhdsWithin] with w hw hwK
      rw [hφ0]
      rcases hwK with rfl | ⟨p, rfl⟩
      · simpa [hφ0] using hε
      · rw [hφs]
        by_contra h
        exact hw ⟨p, h, rfl⟩
    · -- `s p₀` is isolated in `K`
      let L : Set X := insert x₀ (range fun q : {q : ℕ × ℕ // q ≠ p₀} => s q.val)
      have hLc : IsClosed L := by
        refine (Tendsto.isCompact_insert_range_of_cofinite ?_).isClosed
        exact hlim.comp Subtype.val_injective.tendsto_cofinite
      have hnot : s p₀ ∉ L := by
        rintro (h | ⟨q, hq⟩)
        · exact hne p₀ h
        · exact q.property (hs hq)
      have hO : Lᶜ ∈ 𝓝 (s p₀) := hLc.isOpen_compl.mem_nhds hnot
      refine (continuousWithinAt_const (b := φ (s p₀))).congr_of_eventuallyEq ?_ rfl
      filter_upwards [mem_nhdsWithin_of_mem_nhds hO, self_mem_nhdsWithin] with w hw hwK
      rcases hwK with rfl | ⟨q, rfl⟩
      · exact (hw (mem_insert _ _)).elim
      · by_cases hq : q = p₀
        · rw [hq]
        · exact (hw (Or.inr ⟨⟨q, hq⟩, rfl⟩)).elim
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq hKc ⟨K.domRestrict φ, hcont.domRestrict⟩
  have hgK : ∀ z (hz : z ∈ K), g z = φ z := fun z hz => by
    exact congrArg (fun F : C(K, ℝ) => F ⟨z, hz⟩) hg
  refine ⟨g, by rw [hgK _ (mem_insert _ _), hφ0], fun p => ?_⟩
  rw [hgK _ (Or.inr ⟨p, rfl⟩), hφs]

end TopologyByExample.OpenProblems.Solutions.TbeOp3116
