/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.MetricSpace.Sequences
public import Mathlib.Topology.Sequences
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Compact sets mapped onto a compact space

Let `f : E → Y` be a continuous map from a complete metric space onto a compact Hausdorff space,
and let `S ⊆ E` be a set with `f '' S = Y` on which `f` is "open at every point": for `x ∈ S` and
`r > 0`, the image of `ball x r ∩ S` is a neighbourhood of `f x`. Then some compact `K ⊆ closure S`
is still mapped onto `Y` (`exists_isCompact_image_eq_univ`). This is a variant, with `S` not
assumed complete, of a theorem in the article of Chaber and Pol in the *Encyclopedia of General
Topology* (p. 252), quoted as Theorem 1.3 in J. R. Prajs, *Uniformly path connected homogeneous
continua*, Topology Proc. 48 (2016). The Encyclopedia article was not consulted, and Prajs
only quotes the theorem; the variant and its proof are the agents' own and are not claimed to be
new.

Proof: build finite sets `A n ⊆ S` such that the images of the sets `ball a (2⁻ⁿ) ∩ S`, `a ∈ A n`,
cover `Y`, and every point of `A (n + 1)` lies within `2⁻ⁿ` of `A n`. The union of the `A n` is
totally bounded, so its closure `K` is compact. For `y ∈ Y` pick `a n ∈ A n` and `x n` within
`2⁻ⁿ` of `a n` with `f (x n) = y`; a subsequence of `a n` converges in `K`, the corresponding
`x n` converge to the same limit `a`, and `f a = y` by continuity.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Metric Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected

variable {E Y : Type*} [MetricSpace E] [TopologicalSpace Y]

/-- The covering condition: the images of the sets `ball a r ∩ S`, `a ∈ A`, cover `Y`. -/
def Covers (f : E → Y) (S : Set E) (A : Finset E) (r : ℝ) : Prop :=
  ∀ y : Y, ∃ a ∈ A, ∃ x ∈ ball a r ∩ S, f x = y

/-- One step of the construction: given points `P y ∈ S` over every `y`, finitely many of them
give a cover at any radius. -/
theorem exists_covers_of_section [CompactSpace Y] {f : E → Y} {S : Set E}
    (hopen : ∀ x ∈ S, ∀ r > 0, f '' (ball x r ∩ S) ∈ 𝓝 (f x)) (P : Y → E)
    (hP : ∀ y, P y ∈ S ∧ f (P y) = y) {r : ℝ} (hr : 0 < r) :
    ∃ A : Finset E, (↑A : Set E) ⊆ range P ∧ Covers f S A r := by
  obtain ⟨t, -, ht⟩ := isCompact_univ.elim_nhds_subcover
    (fun y ↦ f '' (ball (P y) r ∩ S)) (fun y _ ↦ by
      simpa [(hP y).2] using hopen (P y) (hP y).1 r hr)
  classical
  refine ⟨t.image P, by simp, fun y ↦ ?_⟩
  obtain ⟨y', hy't, hy⟩ := mem_iUnion₂.1 (ht (mem_univ y))
  obtain ⟨x, hx, rfl⟩ := hy
  exact ⟨P y', Finset.mem_image_of_mem _ hy't, x, hx, rfl⟩

/-- A continuous map from a complete metric space onto a compact Hausdorff space, which maps a set
`S` onto the target and is open at every point of `S` relative to `S`, maps some compact subset
of `closure S` onto the target. -/
theorem exists_isCompact_image_eq_univ {E Y : Type*} [MetricSpace E] [CompleteSpace E]
    [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] {f : E → Y} (hf : Continuous f)
    {S : Set E} (hS : f '' S = Set.univ)
    (hopen : ∀ x ∈ S, ∀ r > 0, f '' (Metric.ball x r ∩ S) ∈ 𝓝 (f x)) :
    ∃ K : Set E, IsCompact K ∧ K ⊆ closure S ∧ f '' K = Set.univ := by
  set r : ℕ → ℝ := fun n ↦ (1 / 2 : ℝ) ^ n with hr_def
  have hr : ∀ n, 0 < r n := fun n ↦ by positivity
  have hr_succ : ∀ n, r (n + 1) = r n / 2 := fun n ↦ by simp [hr_def, pow_succ]; ring
  -- the base step
  have base : ∃ A : Finset E, (↑A : Set E) ⊆ S ∧ Covers f S A (r 0) := by
    have hP : ∀ y : Y, ∃ x, x ∈ S ∧ f x = y := fun y ↦ by
      have : y ∈ f '' S := hS ▸ mem_univ y
      exact this
    choose P hP using hP
    obtain ⟨A, hAP, hA⟩ := exists_covers_of_section hopen P (fun y ↦ hP y) (hr 0)
    exact ⟨A, hAP.trans (range_subset_iff.2 fun y ↦ (hP y).1), hA⟩
  -- the inductive step
  have step : ∀ n (A : Finset E), Covers f S A (r n) → ∃ B : Finset E,
      (↑B : Set E) ⊆ S ∧ Covers f S B (r (n + 1)) ∧ ∀ b ∈ B, ∃ a ∈ A, dist b a < r n := by
    intro n A hA
    choose a ha P hP hfP using hA
    obtain ⟨B, hBP, hB⟩ :=
      exists_covers_of_section hopen P (fun y ↦ ⟨(hP y).2, hfP y⟩) (hr (n + 1))
    refine ⟨B, hBP.trans (range_subset_iff.2 fun y ↦ (hP y).2), hB, fun b hb ↦ ?_⟩
    obtain ⟨y, rfl⟩ := hBP hb
    exact ⟨a y, ha y, (hP y).1⟩
  -- the sequence of finite sets
  let A : (n : ℕ) → {A : Finset E // (↑A : Set E) ⊆ S ∧ Covers f S A (r n)} := fun n ↦
    Nat.rec ⟨base.choose, base.choose_spec⟩
      (fun n A ↦ ⟨(step n A.val A.property.2).choose, (step n A.val A.property.2).choose_spec.1,
        (step n A.val A.property.2).choose_spec.2.1⟩) n
  have hnear : ∀ n, ∀ b ∈ (A (n + 1)).val, ∃ a ∈ (A n).val, dist b a < r n :=
    fun n ↦ (step n (A n).val (A n).property.2).choose_spec.2.2
  -- points of later sets are close to the earlier ones
  have hfar : ∀ N k, ∀ b ∈ (A (N + k)).val, ∃ a ∈ (A N).val,
      dist b a ≤ 2 * r N - 2 * r (N + k) := by
    intro N k
    induction k with
    | zero => exact fun b hb ↦ ⟨b, hb, by simp⟩
    | succ k ih =>
      intro b hb
      obtain ⟨a', ha', hba'⟩ := hnear (N + k) b hb
      obtain ⟨a, ha, ha'a⟩ := ih a' ha'
      refine ⟨a, ha, (dist_triangle b a' a).trans ?_⟩
      rw [← add_assoc, hr_succ]
      linarith
  set T : Set E := ⋃ n, ((A n).val : Set E) with hT
  have hTS : T ⊆ S := iUnion_subset fun n ↦ (A n).property.1
  have hTb : TotallyBounded T := by
    rw [Metric.totallyBounded_iff]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (show 0 < ε / 2 by positivity)
      (show (1 / 2 : ℝ) < 1 by norm_num)
    refine ⟨⋃ n ∈ Finset.range (N + 1), ((A n).val : Set E),
      (Finset.range (N + 1)).finite_toSet.biUnion fun n _ ↦ (A n).val.finite_toSet, ?_⟩
    rintro b ⟨_, ⟨m, rfl⟩, hb⟩
    rcases le_or_gt m N with hmN | hNm
    · exact mem_iUnion₂.2 ⟨b, mem_iUnion₂.2 ⟨m, Finset.mem_range.2 (by omega), hb⟩,
        mem_ball_self hε⟩
    · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hNm.le
      obtain ⟨a, ha, hba⟩ := hfar N k b hb
      refine mem_iUnion₂.2 ⟨a, mem_iUnion₂.2 ⟨N, Finset.mem_range.2 (by omega), ha⟩, ?_⟩
      rw [mem_ball]
      have := hr (N + k)
      have hrN : r N < ε / 2 := hN
      linarith
  have hK : IsCompact (closure T) := hTb.closure.isCompact_of_isClosed isClosed_closure
  refine ⟨closure T, hK, closure_mono hTS, ?_⟩
  refine eq_univ_of_forall fun y ↦ ?_
  have hcov : ∀ n, ∃ a ∈ (A n).val, ∃ x ∈ ball a (r n) ∩ S, f x = y :=
    fun n ↦ (A n).property.2 y
  choose a ha x hx hfx using hcov
  obtain ⟨c, hcK, φ, hφ, hlim⟩ := hK.tendsto_subseq
    (x := a) fun n ↦ subset_closure (mem_iUnion.2 ⟨n, ha n⟩)
  have hr0 : Tendsto r atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  have hxlim : Tendsto (x ∘ φ) atTop (𝓝 c) := by
    refine hlim.congr_dist ?_
    refine squeeze_zero (fun _ ↦ dist_nonneg) (fun k ↦ ?_) (hr0.comp hφ.tendsto_atTop)
    rw [dist_comm]
    exact (mem_ball.1 (hx (φ k)).1).le
  refine ⟨c, hcK, tendsto_nhds_unique ((hf.tendsto c).comp hxlim) ?_⟩
  have : f ∘ x ∘ φ = fun _ ↦ y := funext fun k ↦ hfx (φ k)
  rw [this]
  exact tendsto_const_nhds

end TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected
