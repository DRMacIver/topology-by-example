/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.ContinuousMap.Compact
public import TopologyByExample.Theorems.BanachCK.ContinuousFunctions

/-!
# A linear extension operator for continuous functions on closed subsets of metric spaces

If `K` is a compact metric space and `A ⊆ K` is a nonempty closed subset, there is a linear operator
`E : C(A, ℝ) →L[ℝ] C(K, ℝ)` of norm at most `1` with `(E f)|_A = f`. This is a Dugundji-type
theorem, with an explicit countable formula instead of a locally finite partition of unity: for a
dense sequence `aₙ` in `A`, `δ(x) = dist(x, A)`,

`λₙ(x) = 2^{-n} · max 0 (2 - dist(x, aₙ) / δ(x))`, `Λ = ∑ₙ λₙ`,
`E f (x) = (∑ₙ λₙ(x) f(aₙ)) / Λ(x)` for `x ∉ A`, and `E f (x) = f(x)` for `x ∈ A`.

## Main declarations

* `BanachCK.exists_extensionOperator`: the extension operator for a closed subset of a compact
  metric space.
* `BanachCK.complementedEmbedding_of_injective`: if `s : A → K` is a continuous injection from a
  nonempty compact space into a compact metrizable space then `C(A, ℝ) ◁ C(K, ℝ)`.

## References

J. Dugundji, *An extension of Tietze's theorem*, Pacific J. Math. 1 (1951), 353–367.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Topology Set Metric

namespace TopologyByExample

namespace BanachCK

namespace Dugundji

variable {K : Type*} [MetricSpace K] (A : Set K) (a : ℕ → K)

/-- The `n`-th weight `λₙ(x) = 2^{-n} · max 0 (2 - dist(x, aₙ) / dist(x, A))`. -/
noncomputable def lam (n : ℕ) (x : K) : ℝ :=
  ((1 : ℝ) / 2) ^ n * max 0 (2 - dist x (a n) / infDist x A)

/-- The total weight `Λ = ∑ₙ λₙ`. -/
noncomputable def total (x : K) : ℝ := ∑' n, lam A a n x

theorem lam_nonneg (n : ℕ) (x : K) : 0 ≤ lam A a n x :=
  mul_nonneg (by positivity) (le_max_left _ _)

theorem lam_le (n : ℕ) (x : K) : lam A a n x ≤ 2 * ((1 : ℝ) / 2) ^ n := by
  have h : max 0 (2 - dist x (a n) / infDist x A) ≤ 2 :=
    max_le (by norm_num) (by
      have : 0 ≤ dist x (a n) / infDist x A := div_nonneg dist_nonneg infDist_nonneg
      linarith)
  calc lam A a n x ≤ ((1 : ℝ) / 2) ^ n * 2 := mul_le_mul_of_nonneg_left h (by positivity)
    _ = _ := mul_comm _ _

theorem summable_lam (x : K) : Summable fun n => lam A a n x :=
  Summable.of_nonneg_of_le (fun n => lam_nonneg A a n x) (fun n => lam_le A a n x)
    (summable_geometric_two.mul_left 2)

/-- If `λₙ(x) > 0` for `x ∉ A` then `dist(x, aₙ) < 2 δ(x)`. -/
theorem dist_lt_of_lam_pos {x : K} (hx : 0 < infDist x A) {n : ℕ} (h : 0 < lam A a n x) :
    dist x (a n) < 2 * infDist x A := by
  have h1 : 0 < max 0 (2 - dist x (a n) / infDist x A) := by
    by_contra hcon
    have : lam A a n x = 0 := by
      have h0 : max 0 (2 - dist x (a n) / infDist x A) = 0 :=
        le_antisymm (not_lt.1 hcon) (le_max_left _ _)
      simp [lam, h0]
    linarith
  have h2 : 0 < 2 - dist x (a n) / infDist x A := by
    rcases lt_max_iff.1 h1 with h | h
    · exact absurd h (lt_irrefl _)
    · exact h
  rw [sub_pos, div_lt_iff₀ hx] at h2
  linarith

variable {A a}

theorem total_pos {x : K} (hA : IsClosed A) (hne : A.Nonempty) (hx : x ∉ A)
    (hd : A ⊆ closure (range a)) : 0 < total A a x := by
  have hδ : 0 < infDist x A := (hA.notMem_iff_infDist_pos hne).1 hx
  obtain ⟨a₀, ha₀, hxa₀⟩ := (infDist_lt_iff hne).1 (show infDist x A < 5 / 4 * infDist x A by
    linarith)
  obtain ⟨b, ⟨n, rfl⟩, hb⟩ := Metric.mem_closure_iff.1 (hd ha₀) (infDist x A / 2) (by positivity)
  have hdist : dist x (a n) < 2 * infDist x A := by
    calc dist x (a n) ≤ dist x a₀ + dist a₀ (a n) := dist_triangle _ _ _
      _ < 5 / 4 * infDist x A + infDist x A / 2 := add_lt_add hxa₀ hb
      _ < 2 * infDist x A := by linarith
  have hpos : 0 < lam A a n x := by
    refine mul_pos (by positivity) (lt_max_of_lt_right ?_)
    rw [sub_pos, div_lt_iff₀ hδ]
    linarith
  exact lt_of_lt_of_le hpos
    ((summable_lam A a x).le_tsum n fun j _ => lam_nonneg A a j x)

/-- The weighted average `(∑ₙ λₙ(x) φₙ) / Λ(x)` of a bounded sequence. -/
noncomputable def avg (A : Set K) (a : ℕ → K) (φ : ℕ → ℝ) (x : K) : ℝ :=
  (∑' n, lam A a n x * φ n) / total A a x

theorem summable_lam_mul (x : K) {φ : ℕ → ℝ} {M : ℝ} (hφ : ∀ n, |φ n| ≤ M) :
    Summable fun n => lam A a n x * φ n := by
  refine Summable.of_norm_bounded ((summable_lam A a x).mul_right M) fun n => ?_
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (lam_nonneg A a n x)]
  exact mul_le_mul_of_nonneg_left (hφ n) (lam_nonneg A a n x)

theorem abs_avg_le {x : K} (hx : 0 < total A a x) {φ : ℕ → ℝ} {M : ℝ} (hφ : ∀ n, |φ n| ≤ M) :
    |avg A a φ x| ≤ M := by
  have hM : 0 ≤ M := (abs_nonneg _).trans (hφ 0)
  rw [avg, abs_div, abs_of_pos hx, div_le_iff₀ hx]
  have := tsum_of_norm_bounded ((summable_lam A a x).hasSum.mul_right M) (f := fun n =>
    lam A a n x * φ n) fun n => by
      rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (lam_nonneg A a n x)]
      exact mul_le_mul_of_nonneg_left (hφ n) (lam_nonneg A a n x)
  rw [Real.norm_eq_abs] at this
  rw [total] at hx ⊢
  linarith

theorem avg_add {x : K} {φ ψ : ℕ → ℝ} {M : ℝ} (hφ : ∀ n, |φ n| ≤ M) (hψ : ∀ n, |ψ n| ≤ M) :
    avg A a (φ + ψ) x = avg A a φ x + avg A a ψ x := by
  rw [avg, avg, avg, ← add_div]
  congr 1
  rw [← (summable_lam_mul x hφ).tsum_add (summable_lam_mul x hψ)]
  simp [mul_add]

theorem avg_smul {x : K} (c : ℝ) (φ : ℕ → ℝ) : avg A a (c • φ) x = c * avg A a φ x := by
  rw [avg, avg, ← mul_div_assoc, ← tsum_mul_left]
  congr 1
  refine tsum_congr fun n => ?_
  simp only [Pi.smul_apply, smul_eq_mul]
  ring

theorem avg_const {x : K} (hx : 0 < total A a x) (c : ℝ) : avg A a (fun _ => c) x = c := by
  rw [avg, div_eq_iff hx.ne']
  simp_rw [mul_comm (lam A a _ x) c]
  rw [tsum_mul_left]
  rfl

theorem avg_sub_const {x : K} (hx : 0 < total A a x) {φ : ℕ → ℝ} {M : ℝ} (hφ : ∀ n, |φ n| ≤ M)
    (c : ℝ) : avg A a φ x - c = (∑' n, lam A a n x * (φ n - c)) / total A a x := by
  have h1 : Summable fun n => lam A a n x * φ n := summable_lam_mul x hφ
  have h2 : Summable fun n => lam A a n x * c := (summable_lam A a x).mul_right c
  simp_rw [mul_sub]
  rw [h1.tsum_sub h2, tsum_mul_right, sub_div, avg]
  congr 1
  change c = total A a x * c / total A a x
  field_simp

theorem continuousOn_lam (hA : IsClosed A) (hne : A.Nonempty) (n : ℕ) :
    ContinuousOn (lam A a n) Aᶜ := by
  have hδ : ∀ x ∈ Aᶜ, infDist x A ≠ 0 := fun x hx => ((hA.notMem_iff_infDist_pos hne).1 hx).ne'
  unfold lam
  refine continuousOn_const.mul (ContinuousOn.sup continuousOn_const
    (continuousOn_const.sub ?_))
  exact ContinuousOn.div (continuous_id.dist continuous_const).continuousOn
    (continuous_infDist_pt A).continuousOn hδ

theorem continuousOn_total (hA : IsClosed A) (hne : A.Nonempty) :
    ContinuousOn (total A a) Aᶜ :=
  continuousOn_tsum (fun n => continuousOn_lam hA hne n) (summable_geometric_two.mul_left 2)
    fun n x _ => by
      rw [Real.norm_eq_abs, abs_of_nonneg (lam_nonneg A a n x)]
      exact lam_le A a n x

theorem continuousOn_avg (hA : IsClosed A) (hne : A.Nonempty) (hd : A ⊆ closure (range a))
    {φ : ℕ → ℝ} {M : ℝ} (hφ : ∀ n, |φ n| ≤ M) : ContinuousOn (avg A a φ) Aᶜ := by
  have hM : 0 ≤ M := (abs_nonneg _).trans (hφ 0)
  refine ContinuousOn.div ?_ (continuousOn_total hA hne) fun x hx =>
    (total_pos hA hne hx hd).ne'
  refine continuousOn_tsum (u := fun n => 2 * ((1 : ℝ) / 2) ^ n * M)
    (fun n => (continuousOn_lam hA hne n).mul continuousOn_const)
    ((summable_geometric_two.mul_left 2).mul_right M) fun n x _ => ?_
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (lam_nonneg A a n x)]
  exact mul_le_mul (lam_le A a n x) (hφ n) (abs_nonneg _) (by positivity)

/-- The extension of `f : C(A, ℝ)` to `K`, by the Dugundji-type formula. -/
noncomputable def extFun (ha : ∀ n, a n ∈ A) (f : C(A, ℝ)) (x : K) : ℝ := by
  classical
  exact if hx : x ∈ A then f ⟨x, hx⟩ else avg A a (fun n => f ⟨a n, ha n⟩) x

theorem extFun_of_mem (ha : ∀ n, a n ∈ A) (f : C(A, ℝ)) {x : K} (hx : x ∈ A) :
    extFun ha f x = f ⟨x, hx⟩ := by
  simp [extFun, hx]

theorem extFun_of_notMem (ha : ∀ n, a n ∈ A) (f : C(A, ℝ)) {x : K} (hx : x ∉ A) :
    extFun ha f x = avg A a (fun n => f ⟨a n, ha n⟩) x := by
  simp [extFun, hx]

theorem abs_extFun_le (hA : IsClosed A) (hne : A.Nonempty) (hd : A ⊆ closure (range a))
    (ha : ∀ n, a n ∈ A) (f : C(A, ℝ)) {M : ℝ} (hM : ∀ b : A, |f b| ≤ M) (x : K) :
    |extFun ha f x| ≤ M := by
  by_cases hx : x ∈ A
  · rw [extFun_of_mem ha f hx]
    exact hM _
  · rw [extFun_of_notMem ha f hx]
    exact abs_avg_le (total_pos hA hne hx hd) fun n => hM _

theorem continuous_extFun (hA : IsClosed A) (hne : A.Nonempty) (hd : A ⊆ closure (range a))
    (ha : ∀ n, a n ∈ A) (f : C(A, ℝ)) {M : ℝ} (hM : ∀ b : A, |f b| ≤ M) :
    Continuous (extFun ha f) := by
  refine continuous_iff_continuousAt.2 fun x₀ => ?_
  by_cases hx₀ : x₀ ∈ A
  · rw [Metric.continuousAt_iff]
    intro ε hε
    obtain ⟨η, hη, hf⟩ := Metric.continuousAt_iff.1
      (f.continuous.continuousAt (x := (⟨x₀, hx₀⟩ : A))) (ε / 2) (half_pos hε)
    refine ⟨η / 3, by positivity, fun {x} hx => ?_⟩
    rw [extFun_of_mem ha f hx₀]
    by_cases hxA : x ∈ A
    · rw [extFun_of_mem ha f hxA]
      have h := hf (x := ⟨x, hxA⟩) (by rw [Subtype.dist_eq]; linarith)
      linarith
    · rw [extFun_of_notMem ha f hxA]
      have hpos := total_pos hA hne hxA hd
      have hδ : 0 < infDist x A := (hA.notMem_iff_infDist_pos hne).1 hxA
      have hle : infDist x A ≤ dist x x₀ := infDist_le_dist_of_mem hx₀
      have hφ : ∀ n, |f ⟨a n, ha n⟩| ≤ M := fun n => hM _
      have key : ∀ n, |lam A a n x * (f ⟨a n, ha n⟩ - f ⟨x₀, hx₀⟩)| ≤ lam A a n x * (ε / 2) := by
        intro n
        rcases (lam_nonneg A a n x).eq_or_lt with h0 | hp
        · rw [← h0]; simp
        · have h1 := dist_lt_of_lam_pos A a hδ hp
          have h2 : dist (⟨a n, ha n⟩ : A) ⟨x₀, hx₀⟩ < η := by
            rw [Subtype.dist_eq]
            calc dist (a n) x₀ ≤ dist (a n) x + dist x x₀ := dist_triangle _ _ _
              _ < η := by rw [dist_comm (a n) x]; linarith
          have h3 := hf h2
          rw [Real.dist_eq] at h3
          rw [abs_mul, abs_of_nonneg (lam_nonneg A a n x)]
          exact mul_le_mul_of_nonneg_left h3.le (lam_nonneg A a n x)
      have hsum := tsum_of_norm_bounded (f := fun n => lam A a n x * (f ⟨a n, ha n⟩ - f ⟨x₀, hx₀⟩))
        ((summable_lam A a x).hasSum.mul_right (ε / 2)) fun n => by
          rw [Real.norm_eq_abs]; exact key n
      rw [Real.norm_eq_abs] at hsum
      change _ ≤ total A a x * (ε / 2) at hsum
      rw [Real.dist_eq, avg_sub_const hpos hφ, abs_div, abs_of_pos hpos, div_lt_iff₀ hpos]
      have : total A a x * (ε / 2) < ε * total A a x := by nlinarith
      linarith
  · have hcont : ContinuousOn (extFun ha f) Aᶜ :=
      (continuousOn_avg hA hne hd (M := M) fun n => hM _).congr fun x hx =>
        extFun_of_notMem ha f hx
    exact hcont.continuousAt (hA.isOpen_compl.mem_nhds hx₀)

end Dugundji

open Dugundji in
/-- **Dugundji-type extension operator.** If `A` is a nonempty closed subset of a compact metric
space `K`, there is a linear extension operator `E : C(A, ℝ) →L C(K, ℝ)` of norm at most `1`,
with `(E f)|_A = f`. -/
theorem exists_extensionOperator {K : Type*} [MetricSpace K] [CompactSpace K] {A : Set K}
    [CompactSpace A] (hA : IsClosed A) (hne : A.Nonempty) :
    ∃ E : C(A, ℝ) →L[ℝ] C(K, ℝ), ‖E‖ ≤ 1 ∧ ∀ (f : C(A, ℝ)) (x : A), E f x = f x := by
  have : Nonempty A := hne.to_subtype
  obtain ⟨u, hu⟩ := TopologicalSpace.exists_dense_seq A
  set a : ℕ → K := fun n => (u n : K) with ha_def
  have ha : ∀ n, a n ∈ A := fun n => (u n).property
  have hd : A ⊆ closure (range a) := by
    intro y hy
    have h1 : (⟨y, hy⟩ : A) ∈ closure (range u) := by rw [hu.closure_range]; trivial
    rw [Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image] at h1
    have h2 : (Subtype.val : A → K) '' range u = range a := by
      rw [← range_comp]; rfl
    rw [h2] at h1
    exact h1
  have hbound : ∀ (f : C(A, ℝ)) (b : A), |f b| ≤ ‖f‖ := fun f b => by
    simpa using f.norm_coe_le_norm b
  let L : C(A, ℝ) →ₗ[ℝ] C(K, ℝ) :=
    { toFun := fun f => ⟨extFun ha f, continuous_extFun hA hne hd ha f (hbound f)⟩
      map_add' := fun f g => by
        ext x
        change extFun ha (f + g) x = extFun ha f x + extFun ha g x
        by_cases hx : x ∈ A
        · simp only [extFun_of_mem ha _ hx]; rfl
        · simp only [extFun_of_notMem ha _ hx]
          exact avg_add (M := ‖f‖ + ‖g‖)
            (fun n => (hbound f _).trans (le_add_of_nonneg_right (norm_nonneg g)))
            (fun n => (hbound g _).trans (le_add_of_nonneg_left (norm_nonneg f)))
      map_smul' := fun c f => by
        ext x
        change extFun ha (c • f) x = c * extFun ha f x
        by_cases hx : x ∈ A
        · simp only [extFun_of_mem ha _ hx]; rfl
        · simp only [extFun_of_notMem ha _ hx]
          exact avg_smul c _ }
  refine ⟨L.mkContinuous 1 fun f => ?_, LinearMap.mkContinuous_norm_le _ zero_le_one _, ?_⟩
  · rw [one_mul]
    refine (ContinuousMap.norm_le _ (norm_nonneg _)).2 fun x => ?_
    rw [Real.norm_eq_abs]
    exact abs_extFun_le hA hne hd ha f (hbound f) x
  · intro f x
    exact extFun_of_mem ha f x.property

/-- If `s : A → K` is a continuous injection of a nonempty compact space into a compact metrizable
space then `C(A, ℝ)` is a complemented subspace of `C(K, ℝ)`. -/
theorem hasComplementedEmbedding_of_injective {A K : Type*} [TopologicalSpace A] [CompactSpace A]
    [Nonempty A] [TopologicalSpace K] [CompactSpace K] [TopologicalSpace.MetrizableSpace K]
    (s : C(A, K)) (hs : Function.Injective s) :
    HasComplementedEmbedding ℝ C(A, ℝ) C(K, ℝ) := by
  let _ : MetricSpace K := TopologicalSpace.metrizableSpaceMetric K
  have hemb : Topology.IsClosedEmbedding s := s.continuous.isClosedEmbedding hs
  have : CompactSpace (range s) := isCompact_iff_compactSpace.1 (isCompact_range s.continuous)
  obtain ⟨E, -, hE⟩ := exists_extensionOperator (K := K) hemb.isClosed_range
    (Set.range_nonempty s)
  let e : A ≃ₜ range s := hemb.isEmbedding.toHomeomorph
  refine ⟨ComplementedEmbedding.ofExtension s (E.comp (compCLM e.symm.toContinuousMap)) ?_⟩
  intro f
  ext x
  have h := hE (f.comp e.symm.toContinuousMap) ⟨s x, mem_range_self x⟩
  change E (f.comp e.symm.toContinuousMap) (s x) = f x
  rw [show s x = ((⟨s x, mem_range_self x⟩ : range s) : K) from rfl, h]
  change f (e.symm ⟨s x, mem_range_self x⟩) = f x
  congr 1
  exact e.symm_apply_apply x

end BanachCK

end TopologyByExample
