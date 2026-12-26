/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RowTools

/-!
# Variation of the rows of a linear map between function spaces

Let `u i` converge to `y` in `Y` and let finitely many points `w i k` converge to `v k` in `X`. For
the rows `a` of a continuous linear map from `C_p(X)` to `C_p(Y)`, the mass of the row `a (u i)`
outside of the points `w i k` is asymptotically at least the mass of `a y` outside of the points
`v k`, plus the sum of the numbers `|a (u i) (w i k) - a y (v k)|`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Function Filter

namespace TopologyByExample.OpenProblems.Resolved.MutualClosed

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

open Classical in
/-- The mass of a row outside of a finite set. -/
noncomputable def massOff (r : X →₀ ℝ) (s : Finset X) : ℝ := ∑ x ∈ r.support \ s, |r x|

omit [TopologicalSpace X] in
theorem massOff_nonneg (r : X →₀ ℝ) (s : Finset X) : 0 ≤ massOff r s :=
  Finset.sum_nonneg fun _ _ ↦ abs_nonneg _

omit [TopologicalSpace X] in
theorem massOff_le (r : X →₀ ℝ) (s : Finset X) : massOff r s ≤ ∑ x ∈ r.support, |r x| := by
  classical
  exact Finset.sum_le_sum_of_subset_of_nonneg Finset.sdiff_subset fun _ _ _ ↦ abs_nonneg _

open Classical in
/-- Lower semicontinuity of the mass outside of finitely many points. -/
theorem IsRows.variation [T35Space X] {a : Y → X →₀ ℝ} (ha : IsRows a) {ι κ : Type} {l : Filter ι}
    {u : ι → Y} {y : Y} (hu : Tendsto u l (𝓝 y)) (F : Finset κ) {v : κ → X} (hv : InjOn v F)
    {w : ι → κ → X} (hw : ∀ k ∈ F, Tendsto (fun i ↦ w i k) l (𝓝 (v k))) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ i in l, massOff (a y) (F.image v) + ∑ k ∈ F, |a (u i) (w i k) - a y (v k)| - ε ≤
      massOff (a (u i)) (F.image (w i)) := by
  set Z : Finset X := (a y).support ∪ F.image v with hZ
  obtain ⟨U, hU, hdisj⟩ := Z.finite_toSet.t2_separation
  choose f hfc hfb hf0 hf1 using fun x ↦ exists_bump ((hU x).2.mem_nhds (hU x).1)
  set δ : ℝ := ε / (Z.card + 1) with hδ
  have hδ0 : 0 < δ := by positivity
  have hdis {x x' z : X} (hx : x ∈ Z) (hx' : x' ∈ Z) (h1 : z ∈ U x) (h2 : z ∈ U x') : x = x' := by
    by_contra h
    exact disjoint_left.1 (hdisj hx hx' h) h1 h2
  have hlim (x : X) (hx : x ∈ Z) : ∀ᶠ i in l, |pair (a (u i)) (f x) - a y x| < δ := by
    have h1 : pair (a y) (f x) = a y x := by
      rw [pair_eq_single (x := x) fun x' hx' h ↦ hf0 x x' fun h2 ↦
        h (hdis (Finset.mem_union_left _ hx') hx (hU x').1 h2), (hf1 x).self_of_nhds, mul_one]
    have h2 := ((ha _ (hfc x)).tendsto y).comp hu
    rw [h1] at h2
    exact (Metric.tendsto_nhds.1 h2 δ hδ0).mono fun i hi ↦ by rwa [← Real.dist_eq]
  filter_upwards [(Finset.eventually_all Z).2 hlim, (Finset.eventually_all F).2 fun k hk ↦
    (hw k hk).eventually (hf1 (v k)), (Finset.eventually_all F).2 fun k hk ↦
    (hw k hk).eventually ((hU (v k)).2.mem_nhds (hU (v k)).1)] with i h1 h2 h3
  set A := a (u i) with hA
  set S := A.support \ F.image (w i) with hS
  have hvZ {k : κ} (hk : k ∈ F) : v k ∈ Z := Finset.mem_union_right _ (Finset.mem_image_of_mem v hk)
  let r (x : X) : ℝ := ∑ x' ∈ F.image (w i), A x' * f x x'
  let m (x : X) : ℝ := ∑ x' ∈ S, if x' ∈ U x then |A x'| else 0
  have hwinj : InjOn (w i) F := fun k hk k' hk' h ↦
    hv hk hk' (hdis (hvZ hk) (hvZ hk') (h3 k hk) (h ▸ h3 k' hk'))
  have hr (x : X) : r x = ∑ k ∈ F, A (w i k) * f x (w i k) := Finset.sum_image hwinj
  have hrv (k : κ) (hk : k ∈ F) : r (v k) = A (w i k) := by
    rw [hr, Finset.sum_eq_single_of_mem k hk, h2 k hk, mul_one]
    intro k' hk' hne
    rw [hf0 (v k) _ fun h ↦ hne (hv hk' hk (hdis (hvZ hk') (hvZ hk) (h3 k' hk') h)), mul_zero]
  have hr0 (x : X) (hx : x ∈ Z) (hx' : x ∉ F.image v) : r x = 0 := by
    rw [hr]
    refine Finset.sum_eq_zero fun k hk ↦ ?_
    rw [hf0 x _ fun h ↦ hx' (Finset.mem_image.2 ⟨k, hk, hdis (hvZ hk) hx (h3 k hk) h⟩), mul_zero]
  have hsplit (x : X) : pair A (f x) = r x + ∑ x' ∈ S, A x' * f x x' := by
    rw [pair_eq_sum (s := F.image (w i) ∪ S) fun x' hx' ↦ ?_,
      Finset.sum_union Finset.disjoint_sdiff]
    have h4 : A x' = 0 := by
      by_contra h
      refine hx' ?_
      by_cases h5 : x' ∈ F.image (w i)
      · exact Finset.mem_union_left _ h5
      · exact Finset.mem_union_right _ (Finset.mem_sdiff.2 ⟨Finsupp.mem_support_iff.2 h, h5⟩)
    rw [h4, zero_mul]
  have hm (x : X) : |∑ x' ∈ S, A x' * f x x'| ≤ m x := by
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun x' _ ↦ ?_)
    split_ifs with h
    · rw [abs_mul]
      exact mul_le_of_le_one_right (abs_nonneg _) (hfb x x')
    · rw [hf0 x x' h, mul_zero, abs_zero]
  have hbound (x : X) (hx : x ∈ Z) : |r x - a y x| ≤ m x + δ := by
    have h4 := h1 x hx
    rw [hsplit] at h4
    have h5 := hm x
    rw [abs_lt] at h4
    rw [abs_le] at h5 ⊢
    constructor <;> linarith [h4.1, h4.2, h5.1, h5.2]
  have hmsum : ∑ x ∈ Z, m x ≤ ∑ x' ∈ S, |A x'| := by
    rw [Finset.sum_comm]
    refine Finset.sum_le_sum fun x' _ ↦ ?_
    by_cases h : ∃ x ∈ Z, x' ∈ U x
    · obtain ⟨x, hx, hx'⟩ := h
      rw [Finset.sum_eq_single_of_mem x hx fun z hz hne ↦ by
        rw [ite_eq_right fun h ↦ hne (hdis hz hx h hx')], ite_eq_left hx']
    · push Not at h
      rw [Finset.sum_eq_zero fun x hx ↦ by rw [ite_eq_right (h x hx)]]
      exact abs_nonneg _
  have htot : massOff (a y) (F.image v) + ∑ k ∈ F, |A (w i k) - a y (v k)| =
      ∑ x ∈ Z, |r x - a y x| := by
    rw [← Finset.sum_sdiff (Finset.subset_union_right : F.image v ⊆ Z), Finset.sum_image hv,
      massOff, Finset.union_sdiff_right]
    refine congrArg₂ _ (Finset.sum_congr rfl fun x hx ↦ ?_) (Finset.sum_congr rfl fun k hk ↦ ?_)
    · have h4 := Finset.mem_sdiff.1 hx
      rw [hr0 x (Finset.mem_union_left _ h4.1) h4.2, zero_sub, abs_neg]
    · rw [hrv k hk]
  have h4 : ∑ x ∈ Z, |r x - a y x| ≤ ∑ x ∈ Z, m x + Z.card * δ := by
    refine (Finset.sum_le_sum hbound).trans_eq ?_
    rw [Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul]
  have h5 : Z.card * δ ≤ ε := by
    rw [hδ, mul_div_assoc', div_le_iff₀ (by positivity)]
    nlinarith
  change _ ≤ ∑ x' ∈ S, |A x'|
  rw [htot]
  linarith

end TopologyByExample.OpenProblems.Resolved.MutualClosed
