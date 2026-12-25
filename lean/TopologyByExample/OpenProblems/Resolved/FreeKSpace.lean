/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import Mathlib.Topology.TietzeExtension
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.MarkovFree

/-!
# Free abelian topological groups that are k-spaces

Let `X` be a Tychonoff space with a perfect map onto a metrizable space `M`. If the free abelian
topological group on `X` is a k-space, then so is the free abelian topological group on `M`, because
it is a quotient of the former.

Suppose that a point `x₀` of `M` has no compact neighbourhood. For each `n` there is a sequence
`d n k` in the ball of radius `1 / (n + 1)` around `x₀` on which a continuous real function `f n` is
unbounded. Put `y k = d k 0`. The identity is in the closure of the set of all elements
`(d n k - x₀) + n • (y k - x₀)`. Every compact set contains only finitely many of these elements, as
one sees from homomorphisms that extend real functions on `M`. So the group is not a k-space.
Hence `M` is locally compact, and so is `X`.

This proves TBE-OP-2813, Open Problem 7.6.18 of *Topological Groups and Related Structures* by
Arhangel'skii and Tkachenko. For metrizable spaces the statement is part of a theorem of
Arhangel'skii, Okunev and Pestov.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology Filter
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Resolved.FreeKSpace

private theorem exists_unbounded {M : Type} [MetricSpace M] {B : Set M} (hB : IsClosed B)
    (hBc : ¬ IsCompact B) : ∃ f : C(M, ℝ), ∀ C : ℝ, ∃ x ∈ B, C ≤ f x := by
  have h1 : ¬ PseudocompactSpace B := fun h ↦ hBc (isCompact_iff_compactSpace.2
    (isCompact_univ_iff.1 (IsSeqCompact.isCompact (IsCountablyCompact.isSeqCompact
      (isCountablyCompact_iff_infinite_subset_has_accPt.2 fun s _ hs ↦
        (limitPointCompact_of_normalSpace_of_pseudocompactSpace s hs).imp
          fun x hx ↦ ⟨mem_univ x, hx⟩)))))
  obtain ⟨h, hh⟩ : ∃ h : C(B, ℝ), ¬ BddAbove (range fun x ↦ |h x|) := by
    by_contra! h
    refine h1 ⟨fun f ↦ ?_⟩
    obtain ⟨C, hC⟩ := h f
    exact ⟨⟨C, by rintro _ ⟨x, rfl⟩; exact (abs_le.1 (hC ⟨x, rfl⟩)).2⟩,
      ⟨-C, by rintro _ ⟨x, rfl⟩; exact (abs_le.1 (hC ⟨x, rfl⟩)).1⟩⟩
  obtain ⟨f, hf⟩ := (⟨fun x ↦ |h x|, by fun_prop⟩ : C(B, ℝ)).exists_restrict_eq hB
  refine ⟨f, fun C ↦ ?_⟩
  obtain ⟨_, ⟨x, rfl⟩, hx⟩ := not_bddAbove_iff.1 hh C
  have : f x = |h x| := DFunLike.congr_fun hf x
  exact ⟨x, x.property, this ▸ hx.le⟩

section Metrizable

variable {M : Type} [MetricSpace M]

/-- The generators. -/
private noncomputable abbrev gen (x : M) : FreeAbelianTopGroup M := FreeAbelianTopGroup.ι x

private theorem exists_hom {f : M → ℝ} (hf : Continuous f) :
    ∃ F : FreeAbelianTopGroup M →* Multiplicative ℝ, Continuous (fun z ↦ (F z).toAdd) ∧
      ∀ x, (F (gen x)).toAdd = f x := by
  obtain ⟨F, ⟨hF, hF'⟩, -⟩ := (FreeAbelianTopGroup.markov (X := M)).2.2.2 (Multiplicative ℝ)
    (fun x ↦ .ofAdd (f x)) (continuous_ofAdd.comp hf)
  exact ⟨F, continuous_toAdd.comp hF, fun x ↦ by rw [hF']; rfl⟩

private theorem exists_compact_nhd (hk : IsKSpace (FreeAbelianTopGroup M)) (x₀ : M)
    : ∃ K ∈ 𝓝 x₀, IsCompact K := by
  by_contra! hx₀
  have h1 (n : ℕ) := exists_unbounded Metric.isClosed_closedBall
    (hx₀ (Metric.closedBall x₀ (1 / ((n : ℝ) + 1))) (Metric.closedBall_mem_nhds _ (by positivity)))
  choose f hf using h1
  choose d hd hfd using fun n (k : ℕ) ↦ hf n (k + 1 + f n x₀)
  have hd0 (n k) : d n k ≠ x₀ := fun h ↦ by
    have := hfd n k
    rw [h] at this
    linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)]
  let y (k : ℕ) : M := d k 0
  have hy : Tendsto y atTop (𝓝 x₀) := by
    refine tendsto_iff_dist_tendsto_zero.2 (squeeze_zero (fun _ ↦ dist_nonneg) (fun k ↦ hd k 0) ?_)
    exact tendsto_one_div_add_atTop_nhds_zero_nat
  let s (n k : ℕ) : FreeAbelianTopGroup M := gen (d n k) * (gen x₀)⁻¹ * (gen (y k) * (gen x₀)⁻¹) ^ n
  have hval {g : M → ℝ} {F : FreeAbelianTopGroup M →* Multiplicative ℝ} (hF : ∀ x, (F
    (gen x)).toAdd = g x) (n k) :
      (F (s n k)).toAdd = g (d n k) - g x₀ + n * (g (y k) - g x₀) := by
    simp only [s, map_mul, map_pow, map_inv, toAdd_mul, toAdd_pow, toAdd_inv, hF, nsmul_eq_mul]
    ring
  let S : Set (FreeAbelianTopGroup M) := range fun p : ℕ × ℕ ↦ s p.1 p.2
  have h1S : (1 : FreeAbelianTopGroup M) ∉ S := by
    rintro ⟨⟨n, k⟩, h⟩
    obtain ⟨F, -, hF⟩ := exists_hom (f := fun x ↦ dist x x₀) (by fun_prop)
    have h2 := hval hF n k
    have h3 : s n k = 1 := h
    rw [h3, map_one, toAdd_one, dist_self, sub_zero, sub_zero] at h2
    have h4 := dist_pos.2 (hd0 n k)
    have h5 : 0 ≤ (n : ℝ) * dist (y k) x₀ := by positivity
    linarith
  have hgen : Continuous fun x : M ↦ gen x * (gen x₀)⁻¹ :=
    FreeAbelianTopGroup.continuous_ι.mul continuous_const
  have hcl : (1 : FreeAbelianTopGroup M) ∈ closure S := by
    refine mem_closure_iff_nhds.2 fun V hV ↦ ?_
    obtain ⟨W, hW, hW1, hWV⟩ := exists_open_nhds_one_mul_subset hV
    have h2 : (fun x : M ↦ gen x * (gen x₀)⁻¹) ⁻¹' W ∈ 𝓝 x₀ :=
      hgen.continuousAt.preimage_mem_nhds (by simpa using hW.mem_nhds hW1)
    obtain ⟨ε, hε, hεW⟩ := Metric.mem_nhds_iff.1 h2
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    have h3 : Tendsto (fun k ↦ (gen (y k) * (gen x₀)⁻¹) ^ n) atTop (𝓝 1) := by
      have h4 : Continuous fun x : M ↦ (gen x * (gen x₀)⁻¹) ^ n := hgen.pow n
      have := (h4.tendsto x₀).comp hy
      rwa [mul_inv_cancel, one_pow] at this
    obtain ⟨k, hk⟩ := (h3.eventually_mem (hW.mem_nhds hW1)).exists
    refine ⟨s n k, hWV ⟨_, hεW ?_, _, hk, rfl⟩, (n, k), rfl⟩
    exact (Metric.mem_closedBall.1 (hd n k)).trans_lt hn
  refine h1S ((hk S fun K hK ↦ Set.Finite.isClosed ?_).closure_eq ▸ hcl)
  suffices hP : {p : ℕ × ℕ | s p.1 p.2 ∈ K}.Finite by
    refine Finite.of_finite_image ((hP.image fun p ↦ s p.1 p.2).subset ?_)
      Subtype.val_injective.injOn
    rintro _ ⟨z, ⟨p, hp⟩, rfl⟩
    exact ⟨p, by
      change s p.1 p.2 ∈ K
      rw [show s p.1 p.2 = z from hp]
      exact z.property, hp⟩
  have hbdd {F : FreeAbelianTopGroup M →* Multiplicative ℝ} (hF : Continuous fun z ↦ (F z).toAdd) :
      ∃ C : ℝ, ∀ z ∈ K, (F z).toAdd ≤ C := by
    obtain ⟨C, hC⟩ := (hK.image hF).bddAbove
    exact ⟨C, fun z hz ↦ hC ⟨z, hz, rfl⟩⟩
  by_contra hP
  by_cases hslice : ∃ n, {k | s n k ∈ K}.Infinite
  · obtain ⟨n, hn⟩ := hslice
    obtain ⟨F, hFc, hF⟩ := exists_hom (f n).continuous
    obtain ⟨C, hC⟩ := hbdd hFc
    have h2 : ∀ᶠ k in atTop, f n x₀ - 1 < f n (y k) :=
      (((f n).continuous.tendsto x₀).comp hy).eventually_const_lt (by linarith)
    obtain ⟨k, hkK, hk⟩ := ((Nat.frequently_atTop_iff_infinite.2 hn).and_eventually
      (h2.and (eventually_gt_atTop ⌈C + n⌉₊))).exists
    have h3 := hval hF n k
    have h4 := hC _ hkK
    have h5 : C + n < k := (Nat.le_ceil _).trans_lt (Nat.cast_lt.2 hk.2)
    have h6 : -(n : ℝ) ≤ n * (f n (y k) - f n x₀) := by
      nlinarith [hk.1, (Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
    linarith [hfd n k]
  · push Not at hslice
    have hN : {n | ∃ k, s n k ∈ K}.Infinite := by
      intro h
      refine hP ((h.biUnion fun n _ ↦ (hslice n).image fun k ↦ (n, k)).subset ?_)
      rintro ⟨n, k⟩ hp
      exact mem_biUnion (show n ∈ {n | ∃ k, s n k ∈ K} from ⟨k, hp⟩) ⟨k, hp, rfl⟩
    have h2 (m : ℕ) : ∃ n k, 4 ^ m ≤ n ∧ s n k ∈ K := by
      obtain ⟨n, ⟨k, hk⟩, hn⟩ := hN.exists_gt (4 ^ m)
      exact ⟨n, k, hn.le, hk⟩
    choose n k hn hnk using h2
    let r (m : ℕ) : ℝ := dist (y (k m)) x₀
    have hr (m) : 0 < r m := dist_pos.2 (hd0 _ _)
    let t (m : ℕ) (x : M) : ℝ := (1 / 2) ^ m * min 1 (dist x x₀ / r m)
    have ht0 (m x) : 0 ≤ t m x :=
      mul_nonneg (by positivity) (le_min zero_le_one (div_nonneg dist_nonneg (hr m).le))
    have ht1 (m x) : t m x ≤ (1 / 2) ^ m :=
      mul_le_of_le_one_right (by positivity) (min_le_left _ _)
    have hsum (x) : Summable fun m ↦ t m x :=
      Summable.of_nonneg_of_le (ht0 · x) (ht1 · x) summable_geometric_two
    have htc : Continuous fun x ↦ ∑' m, t m x := by
      refine continuous_tsum (fun m ↦ by fun_prop) summable_geometric_two fun m x ↦ ?_
      rw [Real.norm_of_nonneg (ht0 m x)]
      exact ht1 m x
    obtain ⟨F, hFc, hF⟩ := exists_hom htc
    obtain ⟨C, hC⟩ := hbdd hFc
    obtain ⟨m, hm⟩ := pow_unbounded_of_one_lt C (one_lt_two (α := ℝ))
    have h3 := hval hF (n m) (k m)
    have h4 := hC _ (hnk m)
    have h5 : ∑' i, t i x₀ = 0 := by simp [t]
    have h6 : (1 / 2 : ℝ) ^ m ≤ ∑' i, t i (y (k m)) := by
      refine le_trans (le_of_eq ?_) ((hsum _).le_tsum m fun i _ ↦ ht0 i _)
      change _ = (1 / 2 : ℝ) ^ m * min 1 (r m / r m)
      rw [div_self (hr m).ne', min_self, mul_one]
    have h7 : 0 ≤ ∑' i, t i (d (n m) (k m)) := tsum_nonneg fun i ↦ ht0 i _
    have h8 : (4 : ℝ) ^ m ≤ n m := by exact_mod_cast hn m
    have h9 : (2 : ℝ) ^ m = 4 ^ m * (1 / 2) ^ m := by rw [← mul_pow]; norm_num
    have h10 : (4 : ℝ) ^ m * (1 / 2) ^ m ≤ n m * ∑' i, t i (y (k m)) :=
      mul_le_mul h8 h6 (by positivity) (by positivity)
    rw [h5, sub_zero, sub_zero] at h3
    linarith

end Metrizable

/-- The free abelian topological group on the image of a quotient map is a quotient. -/
private theorem isKSpace_of_isQuotientMap {X M G : Type} [TopologicalSpace X] [TopologicalSpace M]
    [T35Space M] [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G] {ι : X → G}
    (hι : Continuous ι) (hext : ∀ (H : Type) [CommGroup H] [TopologicalSpace H],
      IsTopologicalGroup H → T2Space H → ∀ f : X → H, Continuous f →
        ∃! φ : G →* H, Continuous φ ∧ ∀ x : X, φ (ι x) = f x)
    {p : X → M} (hp : IsQuotientMap p) (hk : IsKSpace G) :
    IsKSpace (FreeAbelianTopGroup M) := by
  obtain ⟨φ, ⟨hφ, hφι⟩, -⟩ := hext (FreeAbelianTopGroup M) inferInstance inferInstance
    (fun x ↦ FreeAbelianTopGroup.ι (p x)) (FreeAbelianTopGroup.continuous_ι.comp hp.continuous)
  have hker : IsClosed (φ.ker : Set G) := isClosed_singleton.preimage hφ
  let q : G →* G ⧸ φ.ker := QuotientGroup.mk' φ.ker
  have hq : Continuous q := continuous_quot_mk
  obtain ⟨σ, hσ⟩ := hp.surjective.hasRightInverse
  have hσq (x) : q (ι (σ (p x))) = q (ι x) := by
    refine QuotientGroup.eq.2 (MonoidHom.mem_ker.2 ?_)
    rw [map_mul, map_inv, hφι, hφι, hσ (p x), inv_mul_cancel]
  obtain ⟨χ, ⟨hχ, hχι⟩, -⟩ := (FreeAbelianTopGroup.markov (X := M)).2.2.2 (G ⧸ φ.ker)
    (fun y ↦ q (ι (σ y))) (hp.continuous_iff.2 ((hq.comp hι).congr fun x ↦ (hσq x).symm))
  have hχφ (g : G) : χ (φ g) = q g := by
    have h := (hext (G ⧸ φ.ker) inferInstance inferInstance (q ∘ ι) (hq.comp hι)).unique
      (y₁ := χ.comp φ) (y₂ := q) ⟨hχ.comp hφ, fun x ↦ by
        rw [MonoidHom.comp_apply, hφι, hχι, hσq]
        rfl⟩ ⟨hq, fun x ↦ rfl⟩
    exact DFunLike.congr_fun h g
  have hsurj : Surjective φ := by
    rw [← MonoidHom.range_eq_top, eq_top_iff, ← FreeAbelianTopGroup.closure_range_ι,
      Subgroup.closure_le]
    rintro _ ⟨y, rfl⟩
    obtain ⟨x, rfl⟩ := hp.surjective y
    exact ⟨ι x, hφι x⟩
  intro F hF
  have h1 : IsClosed (φ ⁻¹' F) := hk _ fun K hK ↦ by
    have h2 := hF (φ '' K) (hK.image hφ)
    exact h2.preimage (f := fun z : K ↦ (⟨φ z, z, z.property, rfl⟩ : φ '' K)) (by fun_prop)
  have h2 : IsClosed (q '' (φ ⁻¹' F)) := by
    refine (QuotientGroup.isQuotientMap_mk (N := φ.ker)).isClosed_preimage.1 ?_
    convert h1 using 1
    refine Subset.antisymm ?_ (subset_preimage_image _ _)
    rintro g ⟨h, hh, hgh⟩
    have : φ h = φ g := inv_mul_eq_one.1 (by
      rw [← map_inv, ← map_mul]
      exact MonoidHom.mem_ker.1 (QuotientGroup.eq.1 hgh))
    exact mem_preimage.2 (this ▸ hh)
  convert h2.preimage hχ using 1
  ext z
  obtain ⟨g, rfl⟩ := hsurj z
  rw [mem_preimage, hχφ]
  refine ⟨fun h ↦ ⟨g, h, rfl⟩, ?_⟩
  rintro ⟨h, hh, hgh⟩
  have : φ h = φ g := inv_mul_eq_one.1 (by
    rw [← map_inv, ← map_mul]
    exact MonoidHom.mem_ker.1 (QuotientGroup.eq.1 hgh))
  exact this ▸ hh

/-- TBE-OP-2813: if a Tychonoff space has a perfect map onto a metrizable space and its free
abelian topological group is a k-space, then the space is locally compact. -/
public theorem op2813 : ParacompactPSpaceFreeAbelianKSpaceLocallyCompact := by
  rintro X G _ _ _ ι ⟨_, M, _, p, _, hpc, hpcl, hps, hpK⟩ ⟨_, _, hι, hext⟩ hk
  let := TopologicalSpace.metrizableSpaceMetric M
  have hkM := isKSpace_of_isQuotientMap hι.continuous hext (hpcl.isQuotientMap hpc hps) hk
  have hproper : IsProperMap p := isProperMap_iff_isClosedMap_and_compact_fibers.2
    ⟨hpc, hpcl, fun y ↦ hpK y⟩
  have : WeaklyLocallyCompactSpace X := ⟨fun x ↦ by
    obtain ⟨K, hK, hKc⟩ := exists_compact_nhd hkM (p x)
    exact ⟨p ⁻¹' K, hproper.isCompact_preimage hKc, hpc.continuousAt.preimage_mem_nhds hK⟩⟩
  infer_instance

end TopologyByExample.OpenProblems.Resolved.FreeKSpace
