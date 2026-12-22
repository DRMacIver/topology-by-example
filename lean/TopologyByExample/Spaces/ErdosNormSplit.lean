/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ErdosSplit
public import TopologyByExample.Spaces.CantorDoubledFinitePoints
public import TopologyByExample.Spaces.CantorPlusCofinitePoint
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinityProperties
public import TopologyByExample.Spaces.CompleteErdosSpaceSwaps
public import TopologyByExample.Spaces.ErdosInfinity
public import TopologyByExample.Spaces.ErdosNormExtension
public import TopologyByExample.Spaces.ErdosNormExtensionHomeomorphisms
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.LeafBundle020
public import TopologyByExample.Spaces.SparseTwin002
public import TopologyByExample.Spaces.SparseTwin006
public import TopologyByExample.Spaces.TinyBundle005
public import TopologyByExample.Spaces.TinyBundle006
public import TopologyByExample.Spaces.TinyBundle010
public import TopologyByExample.Spaces.TinyBundle012
public import TopologyByExample.Spaces.TinyBundle013
public import TopologyByExample.Spaces.TinyBundle014

/-!
# Transfinite binary splitting of the Erdős norm-graph extension times ℚ

Applying `SplitIter` to `ErdosNormExtension × ℚ` via the finite-to-one coordinate map into
`(ℕ → dyadicValues) × ℚ` produces a Lindelöf, separable, paracompact Hausdorff (hence fully
normal), sequentially discrete, meagre, non-σ-compact space of cardinality `2^𝔠` containing `βℕ`
that is totally disconnected but not totally separated (witnessing Row 2632).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal
open scoped ENNReal

namespace TopologyByExample.ErdosNormSplit

/-- Base space `ErdosNormExtension × ℚ`. -/
abbrev Base : Type := ErdosNormExtension × ℚ

/-- Target zero-dimensional second-countable space `(ℕ → dyadicValues) × ℚ`. -/
abbrev Target : Type := (ℕ → dyadicValues) × ℚ

/-- Finite-to-one continuous coordinate map `Base → Target`. -/
def coordMap : C(Base, Target) :=
  ⟨fun p ↦ (ErdosNormExtension.coordinates p.1, p.2),
    (ErdosNormExtension.continuous_coordinates.comp continuous_fst).prodMk continuous_snd⟩

theorem coordMap_finite_fibres (c : Target) : (coordMap ⁻¹' {c}).Finite := by
  have heq : coordMap ⁻¹' {c} = (ErdosNormExtension.coordinates ⁻¹' {c.1}) ×ˢ {c.2} := by
    ext ⟨y, q⟩
    simp only [coordMap, ContinuousMap.coe_mk, mem_preimage, mem_singleton_iff, Prod.ext_iff,
        mem_prod]
  rw [heq]
  exact (ErdosNormExtension.finite_fibre c.1).prod (finite_singleton c.2)

/-- Countable clopen basis for `Target = (ℕ → dyadicValues) × ℚ`. -/
def targetBasis : SplitIter.Basis Target := by
  have hd : dyadicValues.Countable := (Set.countable_range _).insert 0
  let : ZeroDimensionalSpace dyadicValues := hd.zeroDimensionalSpace
  have hu : (Set.univ : Set ℚ).Countable := Set.countable_univ
  letI : ZeroDimensionalSpace (Set.univ : Set ℚ) := hu.zeroDimensionalSpace
  let : ZeroDimensionalSpace ℚ := (Homeomorph.zeroDimensionalSpace_iff (Homeomorph.Set.univ ℚ)).mp
    inferInstance
  exact (SplitIter.Basis.exists_of_zeroDim Target).some

/-- `ofErdos '' univ` is dense in `ErdosNormExtension`. -/
private theorem denseRange_ofErdos : DenseRange ErdosNormExtension.ofErdos := by
  intro z
  rcases ErdosNormExtension.eq_point_or_mem_range z with rfl | ⟨x, rfl⟩
  · -- `ofErdos (append 0 n 0 _)` converges to `point = (0, 1)`
    have h0 (n : ℕ) : (0 : CompleteErdosSpace).val n = 0 := by
      change (0 : lp (fun _ : ℕ ↦ ℝ) 2) n = 0; simp only [ZeroMemClass.coe_zero, PreLp.zero_apply]
    let seq : ℕ → CompleteErdosSpace := fun n ↦ CompleteErdosSpace.append 0 n 0 (h0 n)
    have hlim : Tendsto (fun n ↦ ErdosNormExtension.ofErdos (seq n)) atTop
        (𝓝 ErdosNormExtension.point) := by
      rw [Topology.IsInducing.subtypeVal.tendsto_nhds_iff]
      refine Tendsto.prodMk_nhds ?_ ?_
      · rw [tendsto_pi_nhds]
        intro k
        refine tendsto_const_nhds.congr' (eventually_atTop.mpr ⟨k + 1, fun n hn ↦ ?_⟩)
        change (0 : ℝ) = ErdosSpace.inclusion (CompleteErdosSpace.inclusion (seq n)) k
        dsimp only [seq]
        rw [CompleteErdosSpace.inclusion_append, CompleteErdosSpace.inclusion_zero, zero_add,
          ErdosSpace.inclusion_single]
        simp only [one_div, pow_zero, Rat.cast_one, lp.single_apply, ne_eq, show k ≠ n by omega,
            not_false_eq_true, Pi.single_eq_of_ne]
      · refine tendsto_const_nhds.congr' (Eventually.of_forall fun n ↦ ?_)
        change (1 : ℝ) = ‖(seq n).val‖
        have h1 : ‖(seq n).val‖ = ‖CompleteErdosSpace.inclusion (seq n)‖ := rfl
        rw [h1]
        dsimp only [seq]
        rw [CompleteErdosSpace.inclusion_append, CompleteErdosSpace.inclusion_zero, zero_add,
          ErdosSpace.norm_single]
        norm_num
    exact mem_closure_of_tendsto hlim (Eventually.of_forall fun n ↦ mem_range_self (seq n))
  · exact subset_closure (mem_range_self x)

/-- Every nonempty open set in `ErdosNormExtension × ℚ` is uncountable. -/
theorem base_open_uncountable (U : Set Base) (hU : IsOpen U) (hne : U.Nonempty) :
    ¬ U.Countable := by
  intro hcnt
  obtain ⟨⟨z₀, q₀⟩, hz₀⟩ := hne
  rw [isOpen_prod_iff] at hU
  obtain ⟨V, Q, hV, _, hz₀V, hq₀Q, hVQ⟩ := hU z₀ q₀ hz₀
  obtain ⟨x₀, hx₀V⟩ := denseRange_ofErdos.exists_mem_open hV ⟨z₀, hz₀V⟩
  let W : Set CompleteErdosSpace := ErdosNormExtension.ofErdos ⁻¹' V
  have hW_open : IsOpen W := hV.preimage ErdosNormExtension.continuous_ofErdos
  have hW_sub : (fun x : CompleteErdosSpace ↦ (ErdosNormExtension.ofErdos x, q₀)) '' W ⊆ U := by
    rintro _ ⟨x, hxW, rfl⟩
    exact hVQ ⟨hxW, hq₀Q⟩
  have hinj :
      Function.Injective (fun x : CompleteErdosSpace ↦ (ErdosNormExtension.ofErdos x, q₀)) :=
    fun x₁ x₂ h ↦ ErdosNormExtension.original_eq_of_coordinates_eq
      (congrArg (fun p : Base ↦ ErdosNormExtension.coordinates p.1) h)
  have hW_cnt : W.Countable := ((hcnt.mono hW_sub).preimage hinj).mono (subset_preimage_image _ _)
  exact ErdosSplit.completeErdos_open_uncountable W hW_open ⟨x₀, hx₀V⟩ hW_cnt

/-- `ErdosNormExtension × ℚ` is meagre (countable union of closed nowhere dense slices). -/
private theorem isMeagre_base : IsMeagre (Set.univ : Set Base) := by
  have hslice : ∀ q : ℚ, IsNowhereDense ({p : Base | p.2 = q}) := fun q ↦ by
    have hcl : IsClosed ({p : Base | p.2 = q}) :=
      isClosed_singleton.preimage continuous_snd
    change interior (closure {p : Base | p.2 = q}) = ∅
    rw [hcl.closure_eq]
    by_contra hne
    obtain ⟨⟨z, q'⟩, hmem⟩ := ne_empty_iff_nonempty.mp hne
    have hopen : IsOpen (interior {p : Base | p.2 = q}) := isOpen_interior
    rw [isOpen_prod_iff] at hopen
    obtain ⟨V, Q, _, hQ, hzV, hq'Q, hVQ⟩ := hopen z q' hmem
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hQ q' hq'Q
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    let q₂ : ℚ := q' + (1 : ℚ) / (n + 1)
    have hq₂Q : q₂ ∈ Q := by
      apply hball
      rw [Metric.mem_ball, Rat.dist_eq]
      have hsub : (q₂ : ℝ) - (q' : ℝ) = 1 / ((n : ℝ) + 1) := by
        dsimp [q₂]; push_cast; ring
      rw [hsub, abs_of_pos (by positivity)]
      exact hn
    have hmem2 : (z, q₂) ∈ {p : Base | p.2 = q} := interior_subset (hVQ ⟨hzV, hq₂Q⟩)
    have hmem1 : (z, q') ∈ {p : Base | p.2 = q} := interior_subset hmem
    have h1 : q' = q := hmem1
    have h2 : q₂ = q := hmem2
    have hne' : q₂ ≠ q' := by
      dsimp only [ne_eq, q₂]
      have hpos : (0 : ℚ) < (1 : ℚ) / ((n : ℚ) + 1) := by positivity
      linarith
    exact hne' (h2.trans h1.symm)
  have huniv : (Set.univ : Set Base) = ⋃ q : ℚ, {p : Base | p.2 = q} := by
    ext ⟨_, q⟩; simp only [mem_univ, mem_iUnion, mem_ofPred_eq, exists_eq']
  rw [huniv]
  exact isMeagre_iUnion fun q ↦ (hslice q).isMeagre

/-- `ErdosNormExtension` is not σ-compact (its open subspace `CompleteErdosSpace` is not). -/
private theorem not_sigmaCompact_normExt : ¬ SigmaCompactSpace ErdosNormExtension := by
  intro hsc
  apply CompleteErdosSpace.not_sigmaCompactSpace
  -- `range ofErdos = {point}ᶜ` is an `F_σ` subset of `ErdosNormExtension`, hence σ-compact
  obtain ⟨K, hKc, hKcov⟩ := hsc.exists_compact_covering
  let piece : ℕ ⊕ (ℕ × ℕ) → Set ErdosNormExtension
    | .inl m => {z | (1 : ℝ) / ((m : ℝ) + 1) ≤ |z.val.2 - 1|}
    | .inr (k, m) => {z | (1 : ℝ) / ((m : ℝ) + 1) ≤ |z.val.1 k|}
  have hpiece_closed : ∀ i, IsClosed (piece i) := by
    rintro (m | ⟨k, m⟩)
    · exact isClosed_Ici.preimage
        (continuous_abs.comp ((continuous_snd.comp continuous_subtypeVal).sub continuous_const))
    · exact isClosed_Ici.preimage
        (continuous_abs.comp
          ((continuous_apply k).comp (continuous_fst.comp continuous_subtypeVal)))
  have hpiece_sub : ∀ i, piece i ⊆ range ErdosNormExtension.ofErdos := by
    intro i z hz
    rcases ErdosNormExtension.eq_point_or_mem_range z with rfl | hr
    · rcases i with m | ⟨k, m⟩
      · change (1 : ℝ) / ((m : ℝ) + 1) ≤ |(1 : ℝ) - 1| at hz
        have hpos : (0 : ℝ) < 1 / ((m : ℝ) + 1) := by positivity
        simp only [sub_self, abs_zero] at hz
        linarith
      · change (1 : ℝ) / ((m : ℝ) + 1) ≤ |(0 : ℝ)| at hz
        have hpos : (0 : ℝ) < 1 / ((m : ℝ) + 1) := by positivity
        simp only [abs_zero] at hz
        linarith
    · exact hr
  have hemb : IsEmbedding ErdosNormExtension.ofErdos :=
    IsEmbedding.of_comp ErdosNormExtension.continuous_ofErdos continuous_subtypeVal
      ErdosNormExtension.isEmbedding_embed
  have hcomp : ∀ n i, IsCompact (ErdosNormExtension.ofErdos ⁻¹' (K n ∩ piece i)) := by
    intro n i
    have hc : IsCompact (K n ∩ piece i) := (hKc n).inter_right (hpiece_closed i)
    rw [hemb.isInducing.isCompact_iff,
      image_preimage_eq_iff.mpr (inter_subset_right.trans (hpiece_sub i))]
    exact hc
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ × (ℕ ⊕ (ℕ × ℕ)))
  refine ⟨⟨fun j ↦ ErdosNormExtension.ofErdos ⁻¹' (K (e j).1 ∩ piece (e j).2),
    fun j ↦ hcomp (e j).1 (e j).2, ?_⟩⟩
  ext x; simp only [mem_iUnion, mem_univ, iff_true]
  obtain ⟨n, hn⟩ := mem_iUnion.mp (by rw [hKcov]; exact mem_univ (ErdosNormExtension.ofErdos x))
  have hne : ErdosNormExtension.ofErdos x ≠ ErdosNormExtension.point :=
    ErdosNormExtension.ofErdos_ne_point x
  have hpiece_ex : ∃ i, ErdosNormExtension.ofErdos x ∈ piece i := by
    by_cases h2 : (ErdosNormExtension.ofErdos x).val.2 = 1
    · have h1 : (ErdosNormExtension.ofErdos x).val.1 ≠ fun _ ↦ (0 : ℝ) := by
        intro h1
        exact hne (Subtype.ext (Prod.ext h1 h2))
      obtain ⟨k, hk⟩ := Function.ne_iff.mp h1
      have hpos : 0 < |(ErdosNormExtension.ofErdos x).val.1 k| := abs_pos.mpr hk
      obtain ⟨m, hm⟩ := exists_nat_one_div_lt hpos
      exact ⟨.inr (k, m), hm.le⟩
    · have hpos : 0 < |(ErdosNormExtension.ofErdos x).val.2 - 1| := abs_pos.mpr (sub_ne_zero.mpr h2)
      obtain ⟨m, hm⟩ := exists_nat_one_div_lt hpos
      exact ⟨.inl m, hm.le⟩
  obtain ⟨i, hi⟩ := hpiece_ex
  obtain ⟨j, hj⟩ := he (n, i)
  refine ⟨j, ?_⟩
  rw [hj]
  exact ⟨hn, hi⟩

/-- Transfinite binary splitting of `ErdosNormExtension × ℚ`. -/
abbrev Space : Type := SplitIter.Space Base targetBasis coordMap

/-! ### Helper: adjusting a prefix of `CompleteErdosSpace` to norm near `1` off a countable set -/

/-- Add `m` copies of `(1 / 2) ^ K` at coordinates `M, ..., M + m - 1` onto a prefix `p`
supported on `< M`. -/
private def padBlocksFun (M K m : ℕ) (p : CompleteErdosSpace) (k : ℕ) : ℝ :=
  if k < M then p.val k else if k < M + m then (1 / 2 : ℝ) ^ K else 0

private theorem memℓp_padBlocksFun (M K m : ℕ) (p : CompleteErdosSpace) :
    Memℓp (padBlocksFun M K m p) 2 := by
  rw [memℓp_gen_iff (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal)]
  refine summable_of_ne_finset_zero (s := Finset.range (M + m)) fun k hk ↦ ?_
  have hge : M + m ≤ k := by
    rw [Finset.mem_range] at hk; omega
  have h1 : ¬ k < M := by omega
  have h2 : ¬ k < M + m := by omega
  simp only [padBlocksFun, h1, ↓reduceIte, h2, norm_zero, ENNReal.toReal_ofNat, Real.rpow_ofNat,
      ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow]

private def padBlocks (M K m : ℕ) (p : CompleteErdosSpace) : CompleteErdosSpace :=
  ⟨⟨padBlocksFun M K m p, memℓp_padBlocksFun M K m p⟩, fun k ↦ by
    change padBlocksFun M K m p k ∈ dyadicValues
    dsimp only [padBlocksFun]
    split_ifs
    · exact p.property k
    · exact Or.inr ⟨K, rfl⟩
    · exact Or.inl rfl⟩

private theorem norm_padBlocks_sq (M K m : ℕ) (p : CompleteErdosSpace)
    (hp : ∀ k ≥ M, p.val k = 0) :
    ‖(padBlocks M K m p).val‖ ^ 2 = ‖p.val‖ ^ 2 + (m : ℝ) * ((1 / 2 : ℝ) ^ K) ^ 2 := by
  have h1 := lp.norm_rpow_eq_tsum (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal)
    (padBlocks M K m p).val
  have h2 := lp.norm_rpow_eq_tsum (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal) p.val
  simp only [ENNReal.toReal_ofNat, Real.rpow_two] at h1 h2
  rw [h1, h2]
  have hs1 : ∑' k : ℕ, ‖(padBlocks M K m p).val k‖ ^ 2 =
      ∑ k ∈ Finset.range (M + m), ‖padBlocksFun M K m p k‖ ^ 2 := by
    refine tsum_eq_sum fun k hk ↦ ?_
    rw [Finset.mem_range] at hk
    have h1' : ¬ k < M := by omega
    have h2' : ¬ k < M + m := by omega
    change ‖padBlocksFun M K m p k‖ ^ 2 = 0
    simp only [padBlocksFun, h1', ↓reduceIte, h2', norm_zero, ne_eq, OfNat.ofNat_ne_zero,
        not_false_eq_true, zero_pow]
  have hs2 : ∑' k : ℕ, ‖p.val k‖ ^ 2 = ∑ k ∈ Finset.range M, ‖p.val k‖ ^ 2 := by
    refine tsum_eq_sum fun k hk ↦ ?_
    rw [Finset.mem_range] at hk
    rw [hp k (by omega)]; simp only [norm_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
        zero_pow]
  rw [hs1, hs2, Finset.sum_range_add]
  congr 1
  · refine Finset.sum_congr rfl fun k hk ↦ ?_
    rw [Finset.mem_range] at hk
    simp only [padBlocksFun, hk, ↓reduceIte, Real.norm_eq_abs, sq_abs]
  · calc ∑ k ∈ Finset.range m, ‖padBlocksFun M K m p (M + k)‖ ^ 2
        = ∑ _k ∈ Finset.range m, ((1 / 2 : ℝ) ^ K) ^ 2 := by
          refine Finset.sum_congr rfl fun k hk ↦ ?_
          rw [Finset.mem_range] at hk
          have h1' : ¬ M + k < M := by omega
          have h2' : M + k < M + m := by omega
          simp only [padBlocksFun, h1', ↓reduceIte, h2', one_div, inv_pow, norm_inv, norm_pow,
              Real.norm_ofNat]
      _ = (m : ℝ) * ((1 / 2 : ℝ) ^ K) ^ 2 := by simp only [one_div, inv_pow, Finset.sum_const,
          Finset.card_range, nsmul_eq_mul]

/-- Given a prefix `x₁` with `‖x₁‖ < 1`, `M : ℕ`, `ε > 0`, and countable `T`, find `x` agreeing
with `x₁` on `< M`, avoiding `T`, and with `|‖x‖ - 1| < ε`. -/
private theorem exists_norm_near_one (x₁ : CompleteErdosSpace) (hx₁ : ‖x₁.val‖ < 1)
    (M : ℕ) {ε : ℝ} (hε : 0 < ε) (q₁ : ℚ) {T : Set Target} (hT : T.Countable) :
    ∃ x : CompleteErdosSpace, (∀ k < M, x.val k = x₁.val k) ∧
      |‖x.val‖ - 1| < ε ∧
      (ErdosNormExtension.coordinates (ErdosNormExtension.ofErdos x), q₁) ∉ T := by
  let p : CompleteErdosSpace := CompleteErdosSpace.truncate M x₁
  have hp_supp : ∀ k ≥ M, p.val k = 0 := fun k hk ↦ by
    simp only [CompleteErdosSpace.truncate_apply, not_lt.mpr hk, ↓reduceIte, p]
  have hp_norm_le : ‖p.val‖ ≤ ‖x₁.val‖ := by
    have hsq : ‖p.val‖ ^ 2 ≤ ‖x₁.val‖ ^ 2 := by
      have h1 := lp.norm_rpow_eq_tsum (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal) p.val
      have h2 := lp.norm_rpow_eq_tsum (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal) x₁.val
      simp only [ENNReal.toReal_ofNat, Real.rpow_two] at h1 h2
      rw [h1, h2]
      have hs1 : Summable (fun k : ℕ ↦ ‖p.val k‖ ^ 2) := by
        have h := p.val.property.summable (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal)
        simpa only [ENNReal.toReal_ofNat, Real.rpow_two] using h
      have hs2 : Summable (fun k : ℕ ↦ ‖x₁.val k‖ ^ 2) := by
        have h := x₁.val.property.summable (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal)
        simpa only [ENNReal.toReal_ofNat, Real.rpow_two] using h
      refine hs1.tsum_le_tsum (fun k ↦ ?_) hs2
      by_cases hk : k < M
      · simp only [CompleteErdosSpace.truncate_apply, hk, ↓reduceIte, Real.norm_eq_abs, sq_abs,
          Std.le_refl, p]
      · simp only [p, CompleteErdosSpace.truncate_apply, hk, ↓reduceIte, norm_zero,
          zero_pow (by norm_num : 2 ≠ 0)]
        positivity
    nlinarith [norm_nonneg p.val, norm_nonneg x₁.val]
  have hp_lt1 : ‖p.val‖ < 1 := lt_of_le_of_lt hp_norm_le hx₁
  let δ : ℝ := min (ε / 2) (1 / 2)
  have hδ_pos : 0 < δ := lt_min (half_pos hε) (by norm_num)
  have hδ_le : δ ≤ ε / 2 := min_le_left _ _
  obtain ⟨K, hK⟩ := exists_pow_lt_of_lt_one (show (0 : ℝ) < δ / 2 by linarith)
    (by norm_num : (1 / 2 : ℝ) < 1)
  have hstep_pos : 0 < ((1 / 2 : ℝ) ^ K) ^ 2 := by positivity
  have hex_m : ∃ m : ℕ, (1 - δ) ^ 2 < ‖(padBlocks M K m p).val‖ ^ 2 := by
    obtain ⟨m, hm⟩ := exists_nat_gt ((1 - δ) ^ 2 / ((1 / 2 : ℝ) ^ K) ^ 2)
    refine ⟨m, ?_⟩
    rw [norm_padBlocks_sq M K m p hp_supp]
    have hmul : (1 - δ) ^ 2 < (m : ℝ) * ((1 / 2 : ℝ) ^ K) ^ 2 := (div_lt_iff₀ hstep_pos).mp hm
    nlinarith [sq_nonneg ‖p.val‖]
  classical
  let m₀ : ℕ := Nat.find hex_m
  have hm₀_gt : (1 - δ) ^ 2 < ‖(padBlocks M K m₀ p).val‖ ^ 2 := Nat.find_spec hex_m
  have hm₀_lt1 : ‖(padBlocks M K m₀ p).val‖ < 1 := by
    by_cases hm0 : m₀ = 0
    · rw [hm0]
      have hsq := norm_padBlocks_sq M K 0 p hp_supp
      simp only [Nat.cast_zero, zero_mul, add_zero] at hsq
      nlinarith [norm_nonneg (padBlocks M K 0 p).val, norm_nonneg p.val]
    · have hprev : ‖(padBlocks M K (m₀ - 1) p).val‖ ^ 2 ≤ (1 - δ) ^ 2 :=
        not_lt.mp (Nat.find_min hex_m (by omega))
      have hsq1 := norm_padBlocks_sq M K m₀ p hp_supp
      have hsq2 := norm_padBlocks_sq M K (m₀ - 1) p hp_supp
      have hcast : (m₀ : ℝ) = ((m₀ - 1 : ℕ) : ℝ) + 1 := by
        have : 1 ≤ m₀ := Nat.one_le_iff_ne_zero.mpr hm0
        exact_mod_cast (Nat.sub_add_cancel this).symm
      have hdiff : ‖(padBlocks M K m₀ p).val‖ ^ 2 =
          ‖(padBlocks M K (m₀ - 1) p).val‖ ^ 2 + ((1 / 2 : ℝ) ^ K) ^ 2 := by
        rw [hsq1, hsq2, hcast]; ring
      have hδ1 : δ ≤ 1 / 2 := min_le_right _ _
      have hsq_lt : ‖(padBlocks M K m₀ p).val‖ ^ 2 < 1 := by
        nlinarith [pow_pos (by norm_num : (0 : ℝ) < 1 / 2) K]
      nlinarith [norm_nonneg (padBlocks M K m₀ p).val]
  have hm₀_lb : 1 - δ < ‖(padBlocks M K m₀ p).val‖ := by
    have hδ1 : δ ≤ 1 / 2 := min_le_right _ _
    nlinarith [norm_nonneg (padBlocks M K m₀ p).val]
  let p' : CompleteErdosSpace := padBlocks M K m₀ p
  have hp'_supp : ∀ k ≥ M + m₀, p'.val k = 0 := fun k hk ↦ by
    change padBlocksFun M K m₀ p k = 0
    have h1 : ¬ k < M := by omega
    have h2 : ¬ k < M + m₀ := by omega
    simp only [padBlocksFun, h1, ↓reduceIte, h2]
  obtain ⟨M', hM'⟩ := exists_pow_lt_of_lt_one (show (0 : ℝ) < ε / 8 by linarith)
    (by norm_num : (1 / 2 : ℝ) < 1)
  let S : Set CompleteErdosSpace :=
    (fun x : CompleteErdosSpace ↦ (ErdosNormExtension.coordinates (ErdosNormExtension.ofErdos x),
      q₁)) ⁻¹' T
  have hS_cnt : S.Countable := by
    have hinj : Function.Injective (fun x : CompleteErdosSpace ↦
        (ErdosNormExtension.coordinates (ErdosNormExtension.ofErdos x), q₁)) :=
      fun x y h ↦ ErdosNormExtension.original_eq_of_coordinates_eq (congrArg Prod.fst h)
    exact hT.preimage hinj
  obtain ⟨a, ha⟩ := ErdosSplit.exists_avoiding_bool hS_cnt
    (ErdosSplit.spliceComplete (M + m₀) M' p' hp'_supp)
    (fun hne z₁ z₂ ↦ ErdosSplit.spliceComplete_disjoint (M + m₀) M' p' hp'_supp hne z₁ z₂)
  let x : CompleteErdosSpace := ErdosSplit.spliceComplete (M + m₀) M' p' hp'_supp a 0
  refine ⟨x, ?_, ?_, ha 0⟩
  · intro k hk
    change p'.val k + ErdosSplit.evenTailFun (M + m₀) M' a k +
      ErdosSplit.oddShiftFun (M + m₀) (0 : lp (fun _ : ℕ ↦ ℝ) 2) k = x₁.val k
    have he : ErdosSplit.evenTailFun (M + m₀) M' a k = 0 := by
      simp only [ErdosSplit.evenTailFun, show ¬M + m₀ ≤ k by omega, false_and, ↓reduceIte]
    have ho : ErdosSplit.oddShiftFun (M + m₀) (0 : lp (fun _ : ℕ ↦ ℝ) 2) k = 0 := by
      simp only [ErdosSplit.oddShiftFun, ZeroMemClass.coe_zero, PreLp.zero_apply, ite_self]
    rw [he, ho, add_zero, add_zero]
    change padBlocksFun M K m₀ p k = x₁.val k
    simp only [padBlocksFun, hk, ↓reduceIte, CompleteErdosSpace.truncate_apply, p]
  · have hx_eq : x.val = p'.val + ErdosSplit.evenTail (M + m₀) M' a := by
      change p'.val + ErdosSplit.evenTail (M + m₀) M' a + ErdosSplit.oddShift (M + m₀) 0 = _
      rw [ErdosSplit.oddShift_zero, add_zero]
    have het : ‖ErdosSplit.evenTail (M + m₀) M' a‖ < ε / 4 := by
      linarith [ErdosSplit.norm_evenTail_le (M + m₀) M' a]
    have hupper : ‖x.val‖ < 1 + ε / 4 := by
      rw [hx_eq]
      linarith [norm_add_le p'.val (ErdosSplit.evenTail (M + m₀) M' a)]
    have hlower : 1 - ε < ‖x.val‖ := by
      have hsub : p'.val = x.val - ErdosSplit.evenTail (M + m₀) M' a := by
        rw [hx_eq]; abel
      have htri : ‖p'.val‖ ≤ ‖x.val‖ + ‖ErdosSplit.evenTail (M + m₀) M' a‖ := by
        rw [hsub]; exact norm_sub_le _ _
      linarith
    rw [abs_lt]
    constructor <;> linarith

/-! ### Main properties of `ErdosNormSplit.Space` (Row 2632) -/

namespace Space

instance : Nonempty Space :=
  let ⟨x, _⟩ := SplitIter.proj_surjective targetBasis coordMap
    coordMap_finite_fibres base_open_uncountable (ErdosNormExtension.point, 0)
  ⟨x⟩

instance : Nontrivial Space :=
  let ⟨x, hx⟩ := SplitIter.proj_surjective targetBasis coordMap
    coordMap_finite_fibres base_open_uncountable (ErdosNormExtension.ofErdos 0, 0)
  let ⟨y, hy⟩ := SplitIter.proj_surjective targetBasis coordMap
    coordMap_finite_fibres base_open_uncountable (ErdosNormExtension.point, 0)
  ⟨x, y, fun h ↦ ErdosNormExtension.ofErdos_ne_point 0
    (congrArg Prod.fst (hx.symm.trans ((congrArg _ h).trans hy)))⟩

instance : SeparableSpace Space :=
  SplitIter.separableSpace targetBasis coordMap coordMap_finite_fibres base_open_uncountable

instance : SequentiallyDiscreteSpace Space :=
  SplitIter.sequentiallyDiscreteSpace targetBasis coordMap coordMap_finite_fibres

theorem containsBetaNat : ContainsBetaNat Space := by
  have h0 (n : ℕ) : (0 : CompleteErdosSpace).val n = 0 := by
    change (0 : lp (fun _ : ℕ ↦ ℝ) 2) n = 0; simp only [ZeroMemClass.coe_zero, PreLp.zero_apply]
  let seq : ℕ → Base := fun n ↦
    (ErdosNormExtension.ofErdos (CompleteErdosSpace.append 0 n n (h0 n)), 0)
  have hlim : Tendsto seq atTop (𝓝 (ErdosNormExtension.ofErdos 0, (0 : ℚ))) := by
    refine Tendsto.prodMk_nhds ?_ tendsto_const_nhds
    refine (ErdosNormExtension.continuous_ofErdos.tendsto 0).comp ?_
    rw [tendsto_iff_dist_tendsto_zero]
    have hdist : (fun n ↦ dist (CompleteErdosSpace.append 0 n n (h0 n)) 0) =
        fun n ↦ (1 / 2 : ℝ) ^ n := by
      ext n
      rw [← CompleteErdosSpace.isometry_inclusion.dist_eq, CompleteErdosSpace.inclusion_append,
        CompleteErdosSpace.inclusion_zero, zero_add, dist_zero_right, ErdosSpace.norm_single]
      have h2 : ‖((1 / 2 : ℚ) ^ n)‖ = ((1 / 2 : ℚ) ^ n : ℝ) := by
        rw [← Rat.norm_cast_real]; push_cast; exact Real.norm_of_nonneg (by positivity)
      rw [h2]; push_cast; rfl
    rw [hdist]
    exact tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  refine SplitIter.containsBetaNat targetBasis coordMap coordMap_finite_fibres
    base_open_uncountable seq (ErdosNormExtension.ofErdos 0, 0) hlim fun n h ↦ ?_
  have heq := ErdosNormExtension.original_eq_of_coordinates_eq (congrArg Prod.fst h)
  have h1 := congrArg CompleteErdosSpace.inclusion heq
  rw [CompleteErdosSpace.inclusion_append, CompleteErdosSpace.inclusion_zero, zero_add] at h1
  have h2 := congrArg (fun x : ErdosSpace ↦ ErdosSpace.inclusion x n) h1
  simp only [one_div, inv_pow, ErdosSpace.inclusion_single, Rat.cast_inv, Rat.cast_pow,
      Rat.cast_ofNat, lp.single_apply, Pi.single_eq_same, ErdosSpace.inclusion_zero,
      ZeroMemClass.coe_zero, PreLp.zero_apply, inv_eq_zero, pow_eq_zero_iff', OfNat.ofNat_ne_zero,
      ne_eq, false_and] at h2

theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace Space :=
  letI := containsBetaNat
  CompactHausdorff.containsBetaNat_not_completelyNormal

theorem not_countablyTightSpace : ¬ CountablyTightSpace Space :=
  letI := containsBetaNat
  CompactHausdorff.containsBetaNat_not_countablyTight

theorem not_cardinalityAtMostContinuum : ¬ CardinalityAtMostContinuum Space :=
  letI := containsBetaNat
  CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum

theorem card_le : #Space ≤ 2 ^ 𝔠 :=
  SplitIter.card_le_two_power_continuum targetBasis coordMap

theorem isMeagre_univ : IsMeagre (Set.univ : Set Space) :=
  SplitIter.isMeagre_univ targetBasis coordMap coordMap_finite_fibres base_open_uncountable
    isMeagre_base

theorem not_secondCategory : ¬ ¬ IsMeagre (Set.univ : Set Space) :=
  not_not_intro isMeagre_univ

theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace Space := by
  intro hsc
  have hbase : SigmaCompactSpace Base :=
    sigmaCompactSpace_of_surjective (SplitIter.proj targetBasis coordMap).continuous
      (SplitIter.proj_surjective targetBasis coordMap coordMap_finite_fibres base_open_uncountable)
  exact not_sigmaCompact_normExt
    (sigmaCompactSpace_of_surjective (continuous_fst (X := ErdosNormExtension) (Y := ℚ))
      Prod.fst_surjective)

/-- Existence of a shared fiber coordinate `z₀` putting both `((ofErdos 0, 0), z₀)` and
`((point, 0), z₀)` into `Space` with the clopen-inseparability witness property. -/
private theorem exists_shared_coord :
    ∃ z₀ : OmegaOne → SplitIter.BitBlock,
      ∀ (F : Finset (OmegaOne × ℝ)) (N : ℕ) (δ : ℝ) (_ : 0 < δ)
        (Q : Set ℚ) (_ : IsOpen Q) (_ : (0 : ℚ) ∈ Q)
        (T : Set Target) (_ : T.Countable),
        ∃ (x : CompleteErdosSpace) (q : ℚ), q ∈ Q ∧
          (ErdosNormExtension.coordinates (ErdosNormExtension.ofErdos x), q) ∉
            SplitIter.splitSet targetBasis F ∪ T ∧
          (∀ k < N, x.val k = 0) ∧ ‖x.val‖ < δ ∧
          ∀ p ∈ F, SplitIter.Φ targetBasis coordMap p.1 (ErdosNormExtension.ofErdos x, q) p.2 =
            z₀ p.1 p.2 := by
  let Idx := Finset (OmegaOne × ℝ) × ℕ × {δ : ℝ // 0 < δ} ×
    {Q : Set ℚ // IsOpen Q ∧ (0 : ℚ) ∈ Q} × {T : Set Target // T.Countable}
  let K (i : Idx) : Set (OmegaOne → SplitIter.BitBlock) :=
    {z | ∃ (x : CompleteErdosSpace) (q : ℚ), q ∈ i.2.2.2.1.val ∧
      (ErdosNormExtension.coordinates (ErdosNormExtension.ofErdos x), q) ∉
        SplitIter.splitSet targetBasis i.1 ∪ i.2.2.2.2.val ∧
      (∀ k < i.2.1, x.val k = 0) ∧ ‖x.val‖ < i.2.2.1.val ∧
      ∀ p ∈ i.1, SplitIter.Φ targetBasis coordMap p.1 (ErdosNormExtension.ofErdos x, q) p.2 =
        z p.1 p.2}
  have hK_closed : ∀ i : Idx, IsClosed (K i) := by
    rintro ⟨F, N, ⟨δ, hδ⟩, ⟨Q, hQ, h0Q⟩, ⟨T, hT⟩⟩
    let res : (OmegaOne → SplitIter.BitBlock) → (F → Bool) := fun z q ↦ z q.val.1 q.val.2
    have hres_cont : Continuous res :=
      continuous_pi fun q ↦ by fun_prop
    let S : Set (F → Bool) :=
      {v | ∃ (x : CompleteErdosSpace) (q : ℚ), q ∈ Q ∧
        (ErdosNormExtension.coordinates (ErdosNormExtension.ofErdos x), q) ∉
          SplitIter.splitSet targetBasis F ∪ T ∧
        (∀ k < N, x.val k = 0) ∧ ‖x.val‖ < δ ∧
        ∀ p : F, SplitIter.Φ targetBasis coordMap p.val.1 (ErdosNormExtension.ofErdos x, q)
          p.val.2 = v p}
    have heq : K (F, N, ⟨δ, hδ⟩, ⟨Q, hQ, h0Q⟩, ⟨T, hT⟩) = res ⁻¹' S := by
      ext z; simp only [mem_union, not_or, Prod.forall, mem_ofPred_eq, Subtype.forall,
          preimage_ofPred_eq, K, res, S]
    rw [heq]
    exact (isClosed_discrete S).preimage hres_cont
  have hfip : ∀ s : Finset Idx, (⋂ i ∈ s, K i).Nonempty := by
    intro s
    have hδ_ex : ∀ t : Finset Idx, ∃ δ₀ : ℝ, 0 < δ₀ ∧ ∀ i ∈ t, δ₀ ≤ i.2.2.1.val := by
      classical
      intro t
      induction t using Finset.induction_on with
      | empty => exact ⟨1, one_pos, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
      | @insert a s' _ ih =>
        obtain ⟨δ', hδ', hle⟩ := ih
        exact ⟨min δ' a.2.2.1.val, lt_min hδ' a.2.2.1.property, fun i hi ↦ by
          rcases Finset.mem_insert.mp hi with rfl | hi'
          · exact min_le_right _ _
          · exact (min_le_left _ _).trans (hle i hi')⟩
    obtain ⟨δ₀, hδ₀_pos, hδ₀_le⟩ := hδ_ex s
    let F_all : Finset (OmegaOne × ℝ) := s.biUnion Prod.fst
    let N_all : ℕ := s.sup fun i ↦ i.2.1
    let T_all : Set Target := SplitIter.splitSet targetBasis F_all ∪
      ⋃ i ∈ s, i.2.2.2.2.val
    have hT_cnt : T_all.Countable :=
      (SplitIter.splitSet_countable targetBasis F_all).union
        ((Finset.finite_toSet s).countable.biUnion fun i _ ↦ i.2.2.2.2.property)
    obtain ⟨M', hM'⟩ := exists_pow_lt_of_lt_one (show (0 : ℝ) < δ₀ / 2 by linarith)
      (by norm_num : (1 / 2 : ℝ) < 1)
    have h0_supp : ∀ k ≥ N_all, (0 : CompleteErdosSpace).val k = 0 := fun k _ ↦ by
      change (0 : lp (fun _ : ℕ ↦ ℝ) 2) k = 0; simp only [ZeroMemClass.coe_zero, PreLp.zero_apply]
    let S_avoid : Set CompleteErdosSpace :=
      (fun x : CompleteErdosSpace ↦
        (ErdosNormExtension.coordinates (ErdosNormExtension.ofErdos x), (0 : ℚ))) ⁻¹' T_all
    have hS_cnt : S_avoid.Countable := by
      have hinj : Function.Injective (fun x : CompleteErdosSpace ↦
          (ErdosNormExtension.coordinates (ErdosNormExtension.ofErdos x), (0 : ℚ))) :=
        fun x y h ↦ ErdosNormExtension.original_eq_of_coordinates_eq (congrArg Prod.fst h)
      exact hT_cnt.preimage hinj
    obtain ⟨a, ha⟩ := ErdosSplit.exists_avoiding_bool hS_cnt
      (ErdosSplit.spliceComplete N_all M' 0 h0_supp)
      (fun hne z₁ z₂ ↦ ErdosSplit.spliceComplete_disjoint N_all M' 0 h0_supp hne z₁ z₂)
    let x : CompleteErdosSpace := ErdosSplit.spliceComplete N_all M' 0 h0_supp a 0
    refine ⟨fun α t ↦ SplitIter.Φ targetBasis coordMap α (ErdosNormExtension.ofErdos x, 0) t,
      mem_iInter₂.mpr fun i hi ↦ ?_⟩
    refine ⟨x, 0, i.2.2.2.1.property.2, ?_, ?_, ?_, fun _ _ ↦ rfl⟩
    · intro hmem
      apply ha 0
      rcases hmem with h1 | h2
      · exact Or.inl (SplitIter.splitSet_mono targetBasis
          (Finset.subset_biUnion_of_mem Prod.fst hi) h1)
      · exact Or.inr (mem_biUnion hi h2)
    · intro k hk
      have hkN : k < N_all := lt_of_lt_of_le hk (Finset.le_sup (f := fun j : Idx ↦ j.2.1) hi)
      change (0 : CompleteErdosSpace).val k + ErdosSplit.evenTailFun N_all M' a k +
        ErdosSplit.oddShiftFun N_all (0 : lp (fun _ : ℕ ↦ ℝ) 2) k = 0
      have h0k : (0 : CompleteErdosSpace).val k = 0 := by
        change (0 : lp (fun _ : ℕ ↦ ℝ) 2) k = 0; simp only [ZeroMemClass.coe_zero, PreLp.zero_apply]
      have he : ErdosSplit.evenTailFun N_all M' a k = 0 := by
        simp only [ErdosSplit.evenTailFun, not_le.mpr hkN, false_and, ↓reduceIte]
      have ho : ErdosSplit.oddShiftFun N_all (0 : lp (fun _ : ℕ ↦ ℝ) 2) k = 0 := by
        simp only [ErdosSplit.oddShiftFun, ZeroMemClass.coe_zero, PreLp.zero_apply, ite_self]
      rw [h0k, he, ho, add_zero, add_zero]
    · have hx_norm : ‖x.val‖ = ‖ErdosSplit.evenTail N_all M' a‖ := by
        change ‖(0 : lp (fun _ : ℕ ↦ ℝ) 2) + ErdosSplit.evenTail N_all M' a +
          ErdosSplit.oddShift N_all 0‖ = _
        rw [zero_add, ErdosSplit.oddShift_zero, add_zero]
      rw [hx_norm]
      have hlt : ‖ErdosSplit.evenTail N_all M' a‖ < δ₀ := by
        linarith [ErdosSplit.norm_evenTail_le N_all M' a]
      exact lt_of_lt_of_le hlt (hδ₀_le i hi)
  obtain ⟨z₀, hz₀⟩ := SplitIter.nonempty_iInter_of_fip hK_closed hfip
  refine ⟨z₀, fun F N δ hδ Q hQ h0Q T hT ↦ ?_⟩
  exact mem_iInter.mp hz₀ (F, N, ⟨δ, hδ⟩, ⟨Q, hQ, h0Q⟩, ⟨T, hT⟩)

/-- Neighbourhood characterization of `ofErdos 0` and `point` inside `ErdosNormExtension`. -/
private theorem nhds_ofErdos_zero_box {V : Set ErdosNormExtension} (hV : IsOpen V)
    (h0 : ErdosNormExtension.ofErdos 0 ∈ V) :
    ∃ (N : ℕ) (δ : ℝ), 0 < δ ∧
      ∀ x : CompleteErdosSpace, (∀ k < N, x.val k = 0) → ‖x.val‖ < δ →
        ErdosNormExtension.ofErdos x ∈ V := by
  obtain ⟨O, hO, hOV⟩ := Topology.IsInducing.subtypeVal.isOpen_iff.mp hV
  have hmem : ((fun _ : ℕ ↦ (0 : ℝ)), (0 : ℝ)) ∈ O := by
    have h1 : (ErdosNormExtension.ofErdos 0).val ∈ O := by rwa [← hOV] at h0
    convert h1 using 1
    refine Prod.ext (funext fun k ↦ ?_) ?_
    · change (0 : ℝ) = (0 : lp (fun _ : ℕ ↦ ℝ) 2) k; simp only [ZeroMemClass.coe_zero,
        PreLp.zero_apply]
    · change (0 : ℝ) = ‖(0 : lp (fun _ : ℕ ↦ ℝ) 2)‖; simp only [norm_zero]
  rw [isOpen_prod_iff] at hO
  obtain ⟨O₁, O₂, hO₁, hO₂, h0O₁, h0O₂, hsub⟩ := hO _ _ hmem
  rw [isOpen_pi_iff] at hO₁
  obtain ⟨I, u, hu, hIu⟩ := hO₁ _ h0O₁
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp hO₂ 0 h0O₂
  let N : ℕ := I.sup id + 1
  refine ⟨N, δ, hδ, fun x hx0 hxn ↦ ?_⟩
  rw [← hOV]
  apply hsub
  refine ⟨hIu fun k hk ↦ ?_, hball (by
    rw [Metric.mem_ball, Real.dist_eq]
    change |‖x.val‖ - 0| < δ
    rw [sub_zero, abs_of_nonneg (norm_nonneg _)]
    exact hxn)⟩
  have hkN : k < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) hk)
  change x.val k ∈ u k
  rw [hx0 k hkN]
  exact (hu k hk).2

private theorem nhds_point_box {V : Set ErdosNormExtension} (hV : IsOpen V)
    (hp : ErdosNormExtension.point ∈ V) :
    ∃ (N : ℕ) (δ : ℝ), 0 < δ ∧
      ∀ x : CompleteErdosSpace, (∀ k < N, x.val k = 0) → |‖x.val‖ - 1| < δ →
        ErdosNormExtension.ofErdos x ∈ V := by
  obtain ⟨O, hO, hOV⟩ := Topology.IsInducing.subtypeVal.isOpen_iff.mp hV
  have hmem : ((fun _ : ℕ ↦ (0 : ℝ)), (1 : ℝ)) ∈ O := by rwa [← hOV] at hp
  rw [isOpen_prod_iff] at hO
  obtain ⟨O₁, O₂, hO₁, hO₂, h0O₁, h1O₂, hsub⟩ := hO _ _ hmem
  rw [isOpen_pi_iff] at hO₁
  obtain ⟨I, u, hu, hIu⟩ := hO₁ _ h0O₁
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp hO₂ 1 h1O₂
  let N : ℕ := I.sup id + 1
  refine ⟨N, δ, hδ, fun x hx0 hxn ↦ ?_⟩
  rw [← hOV]
  apply hsub
  refine ⟨hIu fun k hk ↦ ?_, hball (by rw [Metric.mem_ball, Real.dist_eq]; exact hxn)⟩
  have hkN : k < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) hk)
  change x.val k ∈ u k
  rw [hx0 k hkN]
  exact (hu k hk).2

private theorem mem_carrier_of_shared_coord {z₀ : OmegaOne → SplitIter.BitBlock}
    (hz₀ : ∀ (F : Finset (OmegaOne × ℝ)) (N : ℕ) (δ : ℝ), 0 < δ →
      ∀ (Q : Set ℚ), IsOpen Q → (0 : ℚ) ∈ Q →
      ∀ (T : Set Target), T.Countable →
        ∃ (x : CompleteErdosSpace) (q : ℚ), q ∈ Q ∧
          (ErdosNormExtension.coordinates (ErdosNormExtension.ofErdos x), q) ∉
            SplitIter.splitSet targetBasis F ∪ T ∧
          (∀ k < N, x.val k = 0) ∧ ‖x.val‖ < δ ∧
          ∀ p ∈ F, SplitIter.Φ targetBasis coordMap p.1 (ErdosNormExtension.ofErdos x, q) p.2 =
            z₀ p.1 p.2) :
    ((ErdosNormExtension.ofErdos 0, (0 : ℚ)), z₀) ∈ SplitIter.carrier targetBasis coordMap ∧
    ((ErdosNormExtension.point, (0 : ℚ)), z₀) ∈ SplitIter.carrier targetBasis coordMap := by
  constructor
  · intro F U hU hmemU
    rw [isOpen_prod_iff] at hU
    obtain ⟨V, Q, hV, hQ, h0V, h0Q, hVQ⟩ := hU _ _ hmemU
    obtain ⟨N, δ, hδ, hbox⟩ := nhds_ofErdos_zero_box hV h0V
    obtain ⟨x, q, hqQ, hnotS, hx0, hxn, hΦ⟩ := hz₀ F N δ hδ Q hQ h0Q ∅ countable_empty
    exact ⟨(ErdosNormExtension.ofErdos x, q), hVQ ⟨hbox x hx0 hxn, hqQ⟩,
      fun h ↦ hnotS (Or.inl h), hΦ⟩
  · intro F U hU hmemU
    rw [isOpen_prod_iff] at hU
    obtain ⟨V, Q, hV, hQ, hpV, h0Q, hVQ⟩ := hU _ _ hmemU
    obtain ⟨N, δ, hδ, hbox⟩ := nhds_point_box hV hpV
    obtain ⟨x₁, q₁, hq₁Q, hnotS, hx₁0, hx₁n, hΦ₁⟩ :=
      hz₀ F N (1 / 2) (by norm_num) Q hQ h0Q ∅ countable_empty
    have hnotSF : coordMap (ErdosNormExtension.ofErdos x₁, q₁) ∉
        SplitIter.splitSet targetBasis F := fun h ↦ hnotS (Or.inl h)
    obtain ⟨W, hWcl, hWmem, hWeq⟩ :=
      SplitIter.Φ_local_const_finset targetBasis coordMap F (ErdosNormExtension.ofErdos x₁, q₁)
        hnotSF
    have hWopen := hWcl.isOpen
    rw [isOpen_prod_iff] at hWopen
    obtain ⟨W₁, _, hW₁, _, hW₁mem, hq₁W₂, hWsub⟩ := hWopen _ _ hWmem
    rw [isOpen_pi_iff] at hW₁
    obtain ⟨I, u, hu, hIu⟩ := hW₁ _ hW₁mem
    let M : ℕ := max N (I.sup id + 1)
    obtain ⟨x, hxM, hxn, hxnotS⟩ := exists_norm_near_one x₁ (by linarith) M hδ q₁
      (SplitIter.splitSet_countable targetBasis F)
    have hx_in_W : coordMap (ErdosNormExtension.ofErdos x, q₁) ∈ W := by
      apply hWsub
      refine ⟨hIu fun k hk ↦ ?_, hq₁W₂⟩
      have hkM : k < M := lt_of_lt_of_le (Nat.lt_succ_of_le (Finset.le_sup (f := id) hk))
        (le_max_right _ _)
      have hxeq : ErdosNormExtension.coordinates (ErdosNormExtension.ofErdos x) k =
          ErdosNormExtension.coordinates (ErdosNormExtension.ofErdos x₁) k :=
        Subtype.ext (hxM k hkM)
      change ErdosNormExtension.coordinates (ErdosNormExtension.ofErdos x) k ∈ u k
      rw [hxeq]
      exact (hu k hk).2
    refine ⟨(ErdosNormExtension.ofErdos x, q₁), hVQ ⟨hbox x (fun k hk ↦ ?_) hxn, hq₁Q⟩,
      hxnotS, fun p hp ↦ (hWeq _ hx_in_W hxnotS p hp).trans (hΦ₁ p hp)⟩
    rw [hxM k (lt_of_lt_of_le hk (le_max_left _ _))]
    exact hx₁0 k hk

/-- Existence of two distinct points in `ErdosNormSplit.Space` that belong to the exact same
clopen sets. -/
theorem exists_shared_pair :
    ∃ p q : Space, p ≠ q ∧ ∀ {A : Set Space}, IsClopen A → p ∈ A → q ∈ A := by
  obtain ⟨z₀, hz₀⟩ := exists_shared_coord
  obtain ⟨ha_mem, hb_mem⟩ := mem_carrier_of_shared_coord hz₀
  let qPt : Space := ⟨((ErdosNormExtension.ofErdos 0, (0 : ℚ)), z₀), ha_mem⟩
  let pPt : Space := ⟨((ErdosNormExtension.point, (0 : ℚ)), z₀), hb_mem⟩
  refine ⟨pPt, qPt, fun h ↦
    ErdosNormExtension.ofErdos_ne_point 0 (congrArg (fun p : Space ↦ p.val.1.1) h).symm, ?_⟩
  intro A hAcl hbA
  by_contra haA
  -- Basic neighbourhoods of `qPt` in `Aᶜ` and `pPt` in `A`
  obtain ⟨Ua, Fa, hUa_open, haUa, hUa_sub⟩ := SplitIter.exists_basic_nhds targetBasis coordMap
    hAcl.isClosed.isOpen_compl haA
  obtain ⟨Ub, Fb, hUb_open, hbUb, hUb_sub⟩ := SplitIter.exists_basic_nhds targetBasis coordMap
    hAcl.isOpen hbA
  rw [isOpen_prod_iff] at hUa_open hUb_open
  obtain ⟨Va, Qa, hVa, hQa, h0Va, h0Qa, hVaQa⟩ := hUa_open _ _ haUa
  obtain ⟨Vb, Qb, hVb, hQb, hpVb, h0Qb, hVbQb⟩ := hUb_open _ _ hbUb
  obtain ⟨Na, δa, hδa, hboxA⟩ := nhds_ofErdos_zero_box hVa h0Va
  obtain ⟨Nb, δb, hδb, hboxB⟩ := nhds_point_box hVb hpVb
  obtain ⟨T, hTcnt, WA, hWA_cl, hWA_iff⟩ := SplitIter.clopen_factors_off_countable targetBasis
    coordMap coordMap_finite_fibres base_open_uncountable hAcl
  let F₀ : Finset (OmegaOne × ℝ) := Fa ∪ Fb
  let N : ℕ := max Na Nb
  let δ : ℝ := min (min δa δb) (1 / 2)
  have hδ_pos : 0 < δ := lt_min (lt_min hδa hδb) (by norm_num)
  let Q : Set ℚ := Qa ∩ Qb
  have hQ_open : IsOpen Q := hQa.inter hQb
  obtain ⟨x₁, q₁, hq₁Q, hnotST, hx₁0, hx₁n, hΦ₁⟩ :=
    hz₀ F₀ N (δ / 2) (half_pos hδ_pos) Q hQ_open ⟨h0Qa, h0Qb⟩ T hTcnt
  have hnotSF₀ : coordMap (ErdosNormExtension.ofErdos x₁, q₁) ∉
      SplitIter.splitSet targetBasis F₀ := fun h ↦ hnotST (Or.inl h)
  obtain ⟨Wc, hWc_cl, hWc_mem, hWc_eq⟩ :=
    SplitIter.Φ_local_const_finset targetBasis coordMap F₀ (ErdosNormExtension.ofErdos x₁, q₁)
      hnotSF₀
  have hWc_open := hWc_cl.isOpen
  rw [isOpen_prod_iff] at hWc_open
  obtain ⟨W₁, _, hW₁, _, hW₁mem, hq₁W₂, hWsub⟩ := hWc_open _ _ hWc_mem
  rw [isOpen_pi_iff] at hW₁
  obtain ⟨I, u, hu, hIu⟩ := hW₁ _ hW₁mem
  let M : ℕ := max N (I.sup id + 1)
  let p : CompleteErdosSpace := CompleteErdosSpace.truncate M x₁
  have hp_supp : ∀ k ≥ M, p.val k = 0 := fun k hk ↦ by
    simp only [CompleteErdosSpace.truncate_apply, not_lt.mpr hk, ↓reduceIte, p]
  have hp_norm_lt : ‖p.val‖ < δ / 2 := by
    have hle : ‖p.val‖ ≤ ‖x₁.val‖ := by
      have hsq : ‖p.val‖ ^ 2 ≤ ‖x₁.val‖ ^ 2 := by
        have h1 := lp.norm_rpow_eq_tsum (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal) p.val
        have h2 := lp.norm_rpow_eq_tsum (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal) x₁.val
        simp only [ENNReal.toReal_ofNat, Real.rpow_two] at h1 h2
        rw [h1, h2]
        have hs1 : Summable (fun k : ℕ ↦ ‖p.val k‖ ^ 2) := by
          have h := p.val.property.summable (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal)
          simpa only [ENNReal.toReal_ofNat, Real.rpow_two] using h
        have hs2 : Summable (fun k : ℕ ↦ ‖x₁.val k‖ ^ 2) := by
          have h := x₁.val.property.summable (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal)
          simpa only [ENNReal.toReal_ofNat, Real.rpow_two] using h
        refine hs1.tsum_le_tsum (fun k ↦ ?_) hs2
        by_cases hk : k < M
        · simp only [CompleteErdosSpace.truncate_apply, hk, ↓reduceIte, Real.norm_eq_abs, sq_abs,
            Std.le_refl, p]
        · simp only [p, CompleteErdosSpace.truncate_apply, hk, ↓reduceIte, norm_zero,
            zero_pow (by norm_num : 2 ≠ 0)]
          positivity
      nlinarith [norm_nonneg p.val, norm_nonneg x₁.val]
    exact lt_of_le_of_lt hle hx₁n
  obtain ⟨M', hM'⟩ := exists_pow_lt_of_lt_one (show (0 : ℝ) < δ / 4 by linarith)
    (by norm_num : (1 / 2 : ℝ) < 1)
  let T_all : Set Target := SplitIter.splitSet targetBasis F₀ ∪ T
  have hTall_cnt : T_all.Countable := (SplitIter.splitSet_countable targetBasis F₀).union hTcnt
  let S_avoid : Set CompleteErdosSpace :=
    (fun x : CompleteErdosSpace ↦
      (ErdosNormExtension.coordinates (ErdosNormExtension.ofErdos x), q₁)) ⁻¹' T_all
  have hS_cnt : S_avoid.Countable := by
    have hinj : Function.Injective (fun x : CompleteErdosSpace ↦
        (ErdosNormExtension.coordinates (ErdosNormExtension.ofErdos x), q₁)) :=
      fun x y h ↦ ErdosNormExtension.original_eq_of_coordinates_eq (congrArg Prod.fst h)
    exact hTall_cnt.preimage hinj
  obtain ⟨a, ha⟩ := ErdosSplit.exists_avoiding_bool hS_cnt
    (ErdosSplit.spliceComplete M M' p hp_supp)
    (fun hne z₁ z₂ ↦ ErdosSplit.spliceComplete_disjoint M M' p hp_supp hne z₁ z₂)
  let φ : CompleteErdosSpace → CompleteErdosSpace := ErdosSplit.spliceComplete M M' p hp_supp a
  have hφ_cont : Continuous φ := (ErdosSplit.isometry_spliceComplete M M' p hp_supp a).continuous
  have hφ_prefix : ∀ z k, k < M → (φ z).val k = x₁.val k := fun z k hk ↦ by
    change p.val k + ErdosSplit.evenTailFun M M' a k + ErdosSplit.oddShiftFun M z.val k = x₁.val k
    have he : ErdosSplit.evenTailFun M M' a k = 0 := by
      simp only [ErdosSplit.evenTailFun, not_le.mpr hk, false_and, ↓reduceIte]
    have ho : ErdosSplit.oddShiftFun M z.val k = 0 := by
      simp only [ErdosSplit.oddShiftFun, not_le.mpr hk, false_and, ↓reduceIte]
    rw [he, ho, add_zero, add_zero]
    simp only [CompleteErdosSpace.truncate_apply, hk, ↓reduceIte, p]
  have hφ_in_Wc : ∀ z, coordMap (ErdosNormExtension.ofErdos (φ z), q₁) ∈ Wc := fun z ↦ by
    apply hWsub
    refine ⟨hIu fun k hk ↦ ?_, hq₁W₂⟩
    have hkM : k < M := lt_of_lt_of_le (Nat.lt_succ_of_le (Finset.le_sup (f := id) hk))
      (le_max_right _ _)
    have hxeq : ErdosNormExtension.coordinates (ErdosNormExtension.ofErdos (φ z)) k =
        ErdosNormExtension.coordinates (ErdosNormExtension.ofErdos x₁) k :=
      Subtype.ext (hφ_prefix z k hkM)
    change ErdosNormExtension.coordinates (ErdosNormExtension.ofErdos (φ z)) k ∈ u k
    rw [hxeq]
    exact (hu k hk).2
  have hφ_lift : ∀ z, ∃ y : Space, SplitIter.proj targetBasis coordMap y =
      (ErdosNormExtension.ofErdos (φ z), q₁) ∧ ∀ q ∈ F₀, y.val.2 q.1 q.2 = z₀ q.1 q.2 := by
    intro z
    have hnotSF : coordMap (ErdosNormExtension.ofErdos (φ z), q₁) ∉
        SplitIter.splitSet targetBasis F₀ := fun h ↦ ha z (Or.inl h)
    obtain ⟨y, hyproj, hyeq⟩ := SplitIter.exists_lift_matching targetBasis coordMap
      coordMap_finite_fibres base_open_uncountable (ErdosNormExtension.ofErdos (φ z), q₁) F₀ hnotSF
    refine ⟨y, hyproj, fun q hq ↦ ?_⟩
    exact (hyeq q hq).trans ((hWc_eq _ (hφ_in_Wc z) hnotSF q hq).trans (hΦ₁ q hq))
  let ψ : CompleteErdosSpace → {b : Base // coordMap b ∉ T} :=
    fun z ↦ ⟨(ErdosNormExtension.ofErdos (φ z), q₁), fun h ↦ ha z (Or.inr h)⟩
  have hψ_cont : Continuous ψ :=
    ((ErdosNormExtension.continuous_ofErdos.comp hφ_cont).prodMk continuous_const).subtype_mk _
  let WL : Set CompleteErdosSpace :=
    {z : CompleteErdosSpace | ‖(φ z).val‖ < 1} ∩ (ψ ⁻¹' WAᶜ)
  have hfnorm_cont :
      Continuous (fun z : CompleteErdosSpace ↦ ‖(CompleteErdosSpace.inclusion (φ z))‖) :=
    continuous_norm.comp (CompleteErdosSpace.isometry_inclusion.continuous.comp hφ_cont)
  have hWL_open : IsOpen WL :=
    (isOpen_Iio.preimage hfnorm_cont).inter (hWA_cl.isClosed.isOpen_compl.preimage hψ_cont)
  have hWL_eq : WL = {z : CompleteErdosSpace | ‖(φ z).val‖ ≤ 1} ∩ (ψ ⁻¹' WAᶜ) := by
    ext z; constructor
    · rintro ⟨hlt, hnot⟩; exact ⟨le_of_lt (show ‖(φ z).val‖ < 1 from hlt), hnot⟩
    · rintro ⟨hle, hnot⟩
      refine ⟨lt_of_le_of_ne (show ‖(φ z).val‖ ≤ 1 from hle) fun heq ↦ hnot ?_, hnot⟩
      obtain ⟨y, hyproj, hyF₀⟩ := hφ_lift z
      have hyT : coordMap (SplitIter.proj targetBasis coordMap y) ∉ T := by
        rw [hyproj]; exact fun h ↦ ha z (Or.inr h)
      have hyA : y ∈ A := by
        refine hUb_sub ⟨?_, fun q hq ↦ hyF₀ q (Finset.mem_union_right _ hq)⟩
        rw [hyproj]
        refine hVbQb ⟨hboxB (φ z) (fun k hk ↦ ?_) (by rw [heq]; simpa using hδb), hq₁Q.2⟩
        rw [hφ_prefix z k (lt_of_lt_of_le (lt_of_lt_of_le hk (le_max_right _ _)) (le_max_left _ _))]
        exact hx₁0 k (lt_of_lt_of_le hk (le_max_right _ _))
      have hsubeq : (⟨SplitIter.proj targetBasis coordMap y, hyT⟩ : {b : Base // coordMap b ∉ T}) =
          ψ z := Subtype.ext hyproj
      exact hsubeq ▸ (hWA_iff y hyT).mp hyA
  have hWL_closed : IsClosed WL := by
    rw [hWL_eq]
    exact (isClosed_Iic.preimage hfnorm_cont).inter (hWA_cl.isOpen.isClosed_compl.preimage hψ_cont)
  have h0_mem : (0 : CompleteErdosSpace) ∈ WL := by
    have hnorm0 : ‖(φ 0).val‖ < δ := by
      have heq0 : (φ 0).val = p.val + ErdosSplit.evenTail M M' a := by
        change p.val + ErdosSplit.evenTail M M' a + ErdosSplit.oddShift M 0 = _
        rw [ErdosSplit.oddShift_zero, add_zero]
      rw [heq0]
      linarith [norm_add_le p.val (ErdosSplit.evenTail M M' a),
        ErdosSplit.norm_evenTail_le M M' a]
    have hδ_le_half : δ ≤ 1 / 2 := min_le_right _ _
    have hδ_le_a : δ ≤ δa := (min_le_left _ _).trans (min_le_left _ _)
    refine ⟨show ‖(φ 0).val‖ < 1 by linarith, fun hmem ↦ ?_⟩
    obtain ⟨y, hyproj, hyF₀⟩ := hφ_lift 0
    have hyT : coordMap (SplitIter.proj targetBasis coordMap y) ∉ T := by
      rw [hyproj]; exact fun h ↦ ha 0 (Or.inr h)
    have hsubeq : (⟨SplitIter.proj targetBasis coordMap y, hyT⟩ : {b : Base // coordMap b ∉ T}) =
        ψ 0 := Subtype.ext hyproj
    have hyA : y ∈ A := (hWA_iff y hyT).mpr (hsubeq.symm ▸ hmem)
    have hyNotA : y ∉ A := by
      refine hUa_sub ⟨?_, fun q hq ↦ hyF₀ q (Finset.mem_union_left _ hq)⟩
      rw [hyproj]
      refine hVaQa ⟨hboxA (φ 0) (fun k hk ↦ ?_) (lt_of_lt_of_le hnorm0 hδ_le_a), hq₁Q.1⟩
      rw [hφ_prefix 0 k (lt_of_lt_of_le (lt_of_lt_of_le hk (le_max_left _ _)) (le_max_left _ _))]
      exact hx₁0 k (lt_of_lt_of_le hk (le_max_left _ _))
    exact hyNotA hyA
  refine CompleteErdosSpace.not_clopen_bounded_zero ⟨hWL_closed, hWL_open⟩ h0_mem
    (1 + ‖p.val‖ + 2 * (1 / 2 : ℝ) ^ M') fun z hz ↦ ?_
  have hlt1 : ‖(φ z).val‖ < 1 := hz.1
  change ‖z.val‖ ≤ 1 + ‖p.val‖ + 2 * (1 / 2 : ℝ) ^ M'
  rw [← ErdosSplit.norm_oddShift M z.val]
  have heq : ErdosSplit.oddShift M z.val =
      (φ z).val - (p.val + ErdosSplit.evenTail M M' a) := by
    change ErdosSplit.oddShift M z.val =
      (p.val + ErdosSplit.evenTail M M' a + ErdosSplit.oddShift M z.val) -
        (p.val + ErdosSplit.evenTail M M' a)
    abel
  rw [heq]
  linarith [norm_sub_le (φ z).val (p.val + ErdosSplit.evenTail M M' a),
    norm_add_le p.val (ErdosSplit.evenTail M M' a), ErdosSplit.norm_evenTail_le M M' a]

/-- `ErdosNormSplit.Space` is not totally separated: the shared-coordinate points above
`(ofErdos 0, 0)` and `(point, 0)` belong to the same clopen sets. -/
theorem not_totallySeparatedSpace : ¬ TotallySeparatedSpace Space := by
  obtain ⟨pPt, qPt, hne, hcl⟩ := exists_shared_pair
  intro hts
  let := hts
  obtain ⟨A, hAcl, hpA, hqA⟩ := exists_isClopen_of_totally_separated hne
  exact hqA (hcl hAcl hpA)

end Space

end TopologyByExample.ErdosNormSplit
