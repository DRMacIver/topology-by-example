/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
public import Mathlib.MeasureTheory.Integral.RieszMarkovKakutani.Real
import Mathlib.Topology.TietzeExtension
import Mathlib.Analysis.Convex.Cone.Extension

/-!
# Linear bi-condensations of `C_p`-spaces preserve compactness

Let `X` be compact Hausdorff, `Y` Tychonoff, and let `T : C_p(Y) → C_p(X)` be a continuous linear
bijection. Then `Y` is compact. In particular only one of the two condensations of the catalogue
statement is used.

Each functional `f ↦ T f x` is a finite combination of evaluations on `Y`. If some continuous
function on `Y` were unbounded, there would be nonzero bumps `b n` with locally finite supports,
and `c ↦ T (∑ c n • b n)` would be a map from `ℕ → ℝ` to functions on `X` whose values are bounded;
the Baire category theorem shows that it depends on finitely many coordinates, contradicting
injectivity. Hence `Y` is pseudocompact, `T` identifies `C(βY)` with `C(X)`, and it is an
isomorphism of Banach spaces by the closed graph theorem. For `p ∈ βY \ Y`, the Riesz
representation theorem writes evaluation at `p` as an integral of the finitely supported
functionals. Regularity of the representing measure, applied to the lower semicontinuous total
variations, gives a function equal to `1` at `p` whose integral is arbitrarily small.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology MeasureTheory
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.TkachukCpVol4
open scoped CompactlySupported ENNReal

namespace TopologyByExample.OpenProblems.Resolved.TbeOp1115

/-- Interpolation in a compact Hausdorff space: prescribed values of modulus at most `1` on a
finite set are attained by a continuous function of modulus at most `1`. -/
private theorem interpolate {Z : Type} [TopologicalSpace Z] [CompactSpace Z] [T2Space Z]
    {A : Set Z} (hA : A.Finite) (d : Z → ℝ) {t : Set ℝ} [OrdConnected t] (ht : t.Nonempty)
    (hd : ∀ a ∈ A, d a ∈ t) :
    ∃ g : C(Z, ℝ), (∀ z, g z ∈ t) ∧ ∀ a ∈ A, g a = d a := by
  have : Finite A := hA.to_subtype
  let f : C(A, ℝ) := ⟨fun a ↦ d a, continuous_of_discreteTopology⟩
  obtain ⟨g, hg, hr⟩ := f.exists_restrict_eq_forall_mem_of_closed (t := t)
    (fun a ↦ hd a a.property) ht hA.isClosed
  exact ⟨g, hg, fun _ ha ↦ DFunLike.congr_fun hr ⟨_, ha⟩⟩

/-- A continuous linear functional on `C_p(Y)` is a finite combination of evaluations. -/
private theorem finite_support {Y : Type} [TopologicalSpace Y] [T35Space Y]
    (l : C(Y, ℝ) →ₗ[ℝ] ℝ) {s : Finset Y} {δ : ℝ} (hδ : 0 < δ)
    (hs : ∀ f : C(Y, ℝ), (∀ y ∈ s, |f y| < δ) → |l f| < 1) :
    ∃ c : Y → ℝ, ∀ f : C(Y, ℝ), l f = ∑ y ∈ s, c y * f y := by
  classical
  have hzero : ∀ f : C(Y, ℝ), (∀ y ∈ s, f y = 0) → l f = 0 := by
    intro f hf
    by_contra hne
    have h := hs ((2 / l f) • f) fun y hy ↦ by simp [hf y hy, hδ]
    rw [map_smul, smul_eq_mul, div_mul_cancel₀ _ hne] at h
    norm_num at h
  have hbump : ∀ a : Y, ∃ w : C(Y, ℝ), ∀ y ∈ s, w y = if y = a then 1 else 0 := by
    intro a
    obtain ⟨g, -, hg⟩ := interpolate (Z := StoneCech Y) (t := univ)
      (A := stoneCechUnit '' (s : Set Y)) (s.finite_toSet.image _)
      (fun q ↦ if q = stoneCechUnit a then 1 else 0) univ_nonempty (fun _ _ ↦ mem_univ _)
    refine ⟨g.comp ⟨stoneCechUnit, continuous_stoneCechUnit⟩, fun y hy ↦ ?_⟩
    have := hg (stoneCechUnit y) (mem_image_of_mem _ hy)
    simpa [isDenseEmbedding_stoneCechUnit.injective.eq_iff] using this
  choose w hw using hbump
  refine ⟨fun a ↦ l (w a), fun f ↦ ?_⟩
  have h := hzero (f - ∑ a ∈ s, f a • w a) fun y hy ↦ by
    have : ∑ a ∈ s, f a * w a y = f y := by
      rw [Finset.sum_eq_single_of_mem y hy]
      · simp [hw y y hy]
      · intro a _ hay
        simp [hw a y hy, Ne.symm hay]
    simp [this]
  rw [map_sub, map_sum, sub_eq_zero] at h
  rw [h]
  exact Finset.sum_congr rfl fun a _ ↦ by rw [map_smul, smul_eq_mul, mul_comm]

/-- A linear map into functions on a compact space which is continuous for pointwise convergence
and injective forces its domain to be pseudocompact. -/
private theorem pseudocompact {X Y : Type} [TopologicalSpace X] [CompactSpace X]
    [TopologicalSpace Y] (L : C(Y, ℝ) →ₗ[ℝ] C(X, ℝ)) (hinj : Injective L)
    (hL : ∀ {α : Type} (l : Filter α) (F : α → C(Y, ℝ)) (f : C(Y, ℝ)),
      (∀ y, Tendsto (fun a ↦ F a y) l (𝓝 (f y))) → ∀ x, Tendsto (fun a ↦ L (F a) x) l (𝓝 (L f x)))
    (h : C(Y, ℝ)) : ∃ R : ℝ, ∀ y, |h y| ≤ R := by
  by_contra hcon
  push Not at hcon
  choose next hnext using hcon
  let q : ℕ → Y := fun n ↦ Nat.rec (next 0) (fun _ y ↦ next (|h y| + 2)) n
  let a : ℕ → ℝ := fun n ↦ |h (q n)|
  have hstep : ∀ n, a n + 2 < a (n + 1) := fun n ↦ hnext (a n + 2)
  have ha : ∀ n : ℕ, 2 * (n : ℝ) ≤ a n := by
    intro n
    induction n with
    | zero => simp [a]
    | succ n ih =>
      have := hstep n
      push_cast
      linarith
  let β : ℕ → ℝ → ℝ := fun n t ↦ max 0 (1 - |t - a n|)
  have hβ : ∀ n t, β n t ≠ 0 → |t - a n| < 1 := by
    intro n t ht
    by_contra h1
    exact ht (max_eq_left (by linarith [not_lt.mp h1]))
  have hβc : ∀ n, Continuous (β n) := fun n ↦
    continuous_const.max (continuous_const.sub (continuous_id.sub continuous_const).abs)
  have hfin : LocallyFinite fun n ↦ support (β n) := by
    intro t
    refine ⟨Iio (t + 1), Iio_mem_nhds (by linarith), ?_⟩
    obtain ⟨N, hN⟩ := exists_nat_ge (t + 2)
    refine (finite_Iio N).subset ?_
    rintro n ⟨u, hu, hut⟩
    have h1 := (abs_lt.mp (hβ n u hu)).1
    have h2 := ha n
    have hut' : u < t + 1 := hut
    have h3 : (n : ℝ) < (N : ℝ) := by
      have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
      linarith
    exact_mod_cast h3
  have hsupp : ∀ (c : ℕ → ℝ) n, support (fun t ↦ c n * β n t) ⊆ support (β n) :=
    fun c n ↦ support_mul_subset_right _ _
  let f : (ℕ → ℝ) → C(Y, ℝ) := fun c ↦
    ⟨fun y ↦ ∑ᶠ n, c n * β n |h y|,
      (continuous_finsum (fun n ↦ continuous_const.mul (hβc n))
        (hfin.subset (hsupp c))).comp h.continuous.abs⟩
  have hsum : ∀ y : Y, ∃ s : Finset ℕ, ∀ c : ℕ → ℝ, f c y = ∑ n ∈ s, c n * β n |h y| := by
    intro y
    have hy := hfin.point_finite |h y|
    refine ⟨hy.toFinset, fun c ↦ finsum_eq_sum_of_support_subset _ fun n hn ↦ ?_⟩
    rw [Finite.coe_toFinset]
    exact right_ne_zero_of_mul hn
  have hcont : ∀ x, Continuous fun c ↦ L (f c) x := by
    intro x
    refine continuous_iff_continuousAt.mpr fun c₀ ↦ hL (𝓝 c₀) f (f c₀) (fun y ↦ ?_) x
    obtain ⟨s, hs⟩ := hsum y
    simp only [hs]
    exact tendsto_finsetSum _ fun n _ ↦ ((continuous_apply n).tendsto c₀).mul_const _
  let A : ℕ → Set (ℕ → ℝ) := fun M ↦ {c | ∀ x, |L (f c) x| ≤ M}
  have hA : ∀ M, IsClosed (A M) := by
    intro M
    simp only [A, ofPred_forall]
    exact isClosed_iInter fun x ↦ isClosed_le (hcont x).abs continuous_const
  have hU : ⋃ M, A M = univ := by
    refine eq_univ_of_forall fun c ↦ mem_iUnion.mpr ?_
    obtain ⟨M, hM⟩ := exists_nat_ge ‖L (f c)‖
    exact ⟨M, fun x ↦ ((L (f c)).norm_coe_le_norm x).trans hM⟩
  obtain ⟨M, c₀, hc₀⟩ := nonempty_interior_of_iUnion_of_closed hA hU
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.mp isOpen_interior c₀ hc₀
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset I
  have hbump : f (Pi.single n 1) (q n) = 1 := by
    change ∑ᶠ m, (Pi.single n (1 : ℝ) : ℕ → ℝ) m * β m (a n) = 1
    rw [finsum_eq_single _ n fun m hm ↦ by simp [hm]]
    simp [β]
  have hadd : ∀ t : ℝ, f (c₀ + t • Pi.single n 1) = f c₀ + t • f (Pi.single n 1) := by
    intro t
    ext y
    obtain ⟨s, hs⟩ := hsum y
    simp only [ContinuousMap.add_apply, ContinuousMap.smul_apply, hs, smul_eq_mul,
      Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun m _ ↦ ?_
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    ring
  have hmem : ∀ t : ℝ, c₀ + t • Pi.single n 1 ∈ A M := by
    intro t
    refine interior_subset (hIu fun i hi ↦ ?_)
    have hin : i ≠ n := fun e ↦ hn (e ▸ hi)
    simpa [hin] using (hu i hi).2
  have hzero : L (f (Pi.single n 1)) = 0 := by
    ext x
    by_contra hne
    change L (f (Pi.single n 1)) x ≠ 0 at hne
    have h0 := hmem 0 x
    have h1 := hmem ((2 * M + 1) / L (f (Pi.single n 1)) x) x
    rw [zero_smul, add_zero] at h0
    rw [hadd, map_add, map_smul, ContinuousMap.add_apply, ContinuousMap.smul_apply, smul_eq_mul,
      div_mul_cancel₀ _ hne] at h1
    have := (abs_le.mp h0).1
    have := (abs_le.mp h1).2
    linarith
  have : f (Pi.single n 1) = 0 := hinj (by rw [hzero, map_zero])
  rw [this] at hbump
  exact zero_ne_one hbump

/-- In a finite regular measure space, a union of a directed family of open sets is approximated
in measure by a single member. -/
private theorem directed_open {Z ι : Type} [TopologicalSpace Z] [T2Space Z] [MeasurableSpace Z]
    [OpensMeasurableSpace Z] (ν : Measure Z) [IsFiniteMeasure ν] [ν.Regular] [Nonempty ι]
    (U : ι → Set Z) (hU : ∀ i, IsOpen (U i)) (hd : Directed (· ⊆ ·) U) {δ : ℝ≥0∞} (hδ : δ ≠ 0) :
    ∃ i, ν ((⋃ j, U j) \ U i) < δ := by
  have hO : IsOpen (⋃ j, U j) := isOpen_iUnion hU
  obtain ⟨K, hKO, hK, hlt⟩ := hO.measurableSet.exists_isCompact_sdiff_lt (measure_ne_top ν _) hδ
  obtain ⟨i, hi⟩ := hK.elim_directed_cover U hU hKO hd
  exact ⟨i, (measure_mono (sdiff_subset_sdiff_right hi)).trans_lt hlt⟩

/-- A continuous function of modulus at most `1` realising the signs of finitely many
coefficients. -/
private theorem exists_signs {W : Type} [TopologicalSpace W] [CompactSpace W] [T2Space W]
    (A : Finset W) (d : W → ℝ) :
    ∃ w : C(W, ℝ), (∀ q, w q ∈ Icc (-1 : ℝ) 1) ∧ ∀ q ∈ A, d q * w q = |d q| := by
  classical
  obtain ⟨w, hw, hwa⟩ := interpolate (A.finite_toSet) (fun q ↦ if 0 ≤ d q then 1 else -1)
    (t := Icc (-1 : ℝ) 1) (nonempty_Icc.mpr (by norm_num)) fun q _ ↦ by split <;> norm_num
  refine ⟨w, hw, fun q hq ↦ ?_⟩
  rw [hwa _ hq]
  split_ifs with h
  · rw [mul_one, abs_of_nonneg h]
  · rw [mul_neg_one, abs_of_neg (not_le.mp h)]

/-- The total variation of a finitely supported functional is bounded by its norm. -/
private theorem sum_abs_le {W : Type} [TopologicalSpace W] [CompactSpace W] [T2Space W]
    (A : Finset W) (d : W → ℝ) {M : ℝ} (hM : 0 ≤ M)
    (h : ∀ F : C(W, ℝ), |∑ q ∈ A, d q * F q| ≤ M * ‖F‖) : ∑ q ∈ A, |d q| ≤ M := by
  obtain ⟨w, hw, hws⟩ := exists_signs A d
  have h1 : ‖w‖ ≤ 1 := (ContinuousMap.norm_le _ zero_le_one).mpr fun q ↦ abs_le.mpr (hw q)
  calc ∑ q ∈ A, |d q| = ∑ q ∈ A, d q * w q := (Finset.sum_congr rfl hws).symm
    _ ≤ M * ‖w‖ := (le_abs_self _).trans (h w)
    _ ≤ M := mul_le_of_le_one_right hM h1

/-- Riesz representation of the point evaluation at `p` transported by `e`. The signed measure on
`X` is encoded as a positive measure on two copies of `X`. -/
private theorem exists_representation {W X : Type} [TopologicalSpace W] [CompactSpace W]
    [TopologicalSpace X] [CompactSpace X] [T2Space X] [MeasurableSpace (X × Bool)]
    [BorelSpace (X × Bool)] (e : C(W, ℝ) ≃L[ℝ] C(X, ℝ)) (p : W) :
    ∃ ν : Measure (X × Bool), IsFiniteMeasure ν ∧ ν.Regular ∧
      ∀ F : C(W, ℝ), ∫ z, cond z.2 (e F z.1) (-e F z.1) ∂ν = F p := by
  let E : C(X, ℝ) →ₗ[ℝ] C(X × Bool, ℝ) :=
    { toFun := fun g ↦ ⟨fun z ↦ cond z.2 (g z.1) (-g z.1), by
        refine continuous_prod_of_discrete_right.mpr fun b ↦ ?_
        cases b
        · exact g.continuous.neg
        · exact g.continuous⟩
      map_add' := fun g h ↦ by
        ext ⟨x, b⟩
        cases b <;> simp [add_comm]
      map_smul' := fun r g ↦ by
        ext ⟨x, b⟩
        cases b <;> simp }
  have hEinj : Injective E := fun g h hgh ↦ by
    ext x
    exact DFunLike.congr_fun hgh (x, true)
  let ℓ : C(X, ℝ) →ₗ[ℝ] ℝ :=
    ((ContinuousMap.evalCLM ℝ p).comp (e.symm : C(X, ℝ) →L[ℝ] C(W, ℝ))).toLinearMap
  let K : ℝ := ‖(e.symm : C(X, ℝ) →L[ℝ] C(W, ℝ))‖
  let N₀ : C(X × Bool, ℝ) → ℝ := fun F ↦ K * ‖F ⊔ 0‖
  have hℓ : ∀ g, ℓ g ≤ N₀ (E g) := by
    intro g
    have h1 : ‖g‖ ≤ ‖E g ⊔ 0‖ := by
      refine (ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun x ↦ ?_
      have ht := (E g ⊔ 0).norm_coe_le_norm (x, true)
      have hf := (E g ⊔ 0).norm_coe_le_norm (x, false)
      change ‖max (g x) 0‖ ≤ _ at ht
      change ‖max (-g x) 0‖ ≤ _ at hf
      rw [Real.norm_of_nonneg (le_max_right _ _)] at ht hf
      rw [Real.norm_eq_abs, abs_le]
      constructor
      · linarith [le_max_left (-g x) 0]
      · exact (le_max_left _ _).trans ht
    calc ℓ g ≤ ‖e.symm g p‖ := le_abs_self _
      _ ≤ ‖e.symm g‖ := (e.symm g).norm_coe_le_norm p
      _ ≤ K * ‖g‖ := (e.symm : C(X, ℝ) →L[ℝ] C(W, ℝ)).le_opNorm g
      _ ≤ K * ‖E g ⊔ 0‖ := mul_le_mul_of_nonneg_left h1 (norm_nonneg _)
  have hmono : ∀ F G : C(X × Bool, ℝ), (∀ z, max (F z) 0 ≤ max (G z) 0) → ‖F ⊔ 0‖ ≤ ‖G ⊔ 0‖ := by
    intro F G h
    refine (ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun z ↦ ?_
    refine le_trans ?_ ((G ⊔ 0).norm_coe_le_norm z)
    change ‖max (F z) 0‖ ≤ ‖max (G z) 0‖
    rw [Real.norm_of_nonneg (le_max_right _ _), Real.norm_of_nonneg (le_max_right _ _)]
    exact h z
  have N_hom : ∀ r : ℝ, 0 < r → ∀ F, N₀ (r • F) = r * N₀ F := by
    intro r hr F
    have : (r • F) ⊔ 0 = r • (F ⊔ 0) := by
      ext z
      change max (r * F z) 0 = r * max (F z) 0
      rw [mul_max_of_nonneg _ _ hr.le, mul_zero]
    simp only [N₀, this, norm_smul, Real.norm_of_nonneg hr.le]
    ring
  have N_add : ∀ F G, N₀ (F + G) ≤ N₀ F + N₀ G := by
    intro F G
    simp only [N₀, ← mul_add]
    refine mul_le_mul_of_nonneg_left ?_ (norm_nonneg _)
    refine le_trans ?_ (norm_add_le _ _)
    refine (ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun z ↦ ?_
    refine le_trans ?_ ((F ⊔ 0 + (G ⊔ 0)).norm_coe_le_norm z)
    change ‖max (F z + G z) 0‖ ≤ ‖max (F z) 0 + max (G z) 0‖
    have h0 : (0 : ℝ) ≤ max (F z) 0 + max (G z) 0 :=
      add_nonneg (le_max_right _ _) (le_max_right _ _)
    rw [Real.norm_of_nonneg (le_max_right _ _), Real.norm_of_nonneg h0]
    exact max_le (add_le_add (le_max_left _ _) (le_max_left _ _)) h0
  let E' := LinearEquiv.ofInjective E hEinj
  let part : C(X × Bool, ℝ) →ₗ.[ℝ] ℝ := ⟨LinearMap.range E, ℓ.comp E'.symm.toLinearMap⟩
  have hpart : ∀ F : part.domain, part F ≤ N₀ F := by
    intro F
    have h1 : E (E'.symm F) = (F : C(X × Bool, ℝ)) :=
      congrArg Subtype.val (E'.apply_symm_apply F)
    change ℓ (E'.symm F) ≤ N₀ F
    rw [← h1]
    exact hℓ _
  obtain ⟨Λ, hΛ, hΛN⟩ := exists_extension_of_le_sublinear part N₀ N_hom N_add hpart
  have hΛE : ∀ g, Λ (E g) = ℓ g := by
    intro g
    refine (hΛ (E' g)).trans ?_
    change ℓ (E'.symm (E' g)) = ℓ g
    rw [E'.symm_apply_apply]
  have hΛpos : ∀ F : C(X × Bool, ℝ), 0 ≤ F → 0 ≤ Λ F := by
    intro F hF
    have h1 := hΛN (-F)
    have h2 : N₀ (-F) = 0 := by
      have : (-F) ⊔ 0 = 0 := by
        ext z
        exact max_eq_right (neg_nonpos.mpr (hF z))
      simp only [N₀, this, norm_zero, mul_zero]
    rw [map_neg, h2] at h1
    linarith
  let Λc : C_c(X × Bool, ℝ) →ₚ[ℝ] ℝ := PositiveLinearMap.mk₀
    { toFun := fun F ↦ Λ F.toContinuousMap
      map_add' := fun F G ↦ by
        rw [← map_add]
        rfl
      map_smul' := fun r F ↦ by
        rw [RingHom.id_apply, ← map_smul]
        rfl }
    fun F hF ↦ hΛpos _ fun z ↦ hF z
  refine ⟨RealRMK.rieszMeasure Λc, inferInstance, inferInstance, fun F ↦ ?_⟩
  have h1 : ∫ z, E (e F) z ∂(RealRMK.rieszMeasure Λc) = Λ (E (e F)) :=
    RealRMK.integral_rieszMeasure Λc ⟨E (e F), HasCompactSupport.of_compactSpace _⟩
  change ∫ z, E (e F) z ∂(RealRMK.rieszMeasure Λc) = F p
  rw [h1, hΛE]
  change e.symm (e F) p = F p
  rw [e.symm_apply_apply]

/-- A point `p` cannot be represented as an integral of uniformly bounded finitely supported
functionals none of which charges `p`. -/
private theorem false_of_representation {W Z : Type} [TopologicalSpace W] [CompactSpace W]
    [T2Space W] [TopologicalSpace Z] [CompactSpace Z] [T2Space Z] [MeasurableSpace Z]
    [BorelSpace Z] (ν : Measure Z) [IsFiniteMeasure ν] [ν.Regular] (p : W) (A : Z → Finset W)
    (d : Z → W → ℝ) (hp : ∀ z, p ∉ A z) {M : ℝ} (hM : 0 ≤ M) (hVM : ∀ z, ∑ q ∈ A z, |d z q| ≤ M)
    (hcont : ∀ F : C(W, ℝ), Continuous fun z ↦ ∑ q ∈ A z, d z q * F q)
    (hrep : ∀ F : C(W, ℝ), ∫ z, ∑ q ∈ A z, d z q * F q ∂ν = F p) : False := by
  classical
  let μ : C(W, ℝ) → Z → ℝ := fun F z ↦ ∑ q ∈ A z, d z q * F q
  let V : Z → ℝ := fun z ↦ ∑ q ∈ A z, |d z q|
  -- the functions equal to `1` at `p`
  let U := {u : C(W, ℝ) // (∀ q, u q ∈ Icc (0 : ℝ) 1) ∧ u p = 1}
  have : Nonempty U := ⟨⟨1, fun _ ↦ by simp, rfl⟩⟩
  let G : U → Z → ℝ := fun u z ↦ ∑ q ∈ A z, |d z q| * (1 - u.val (q))
  have hGlsc : ∀ (u : U) (t : ℝ), IsOpen {z | t < G u z} := by
    intro u t
    refine isOpen_iff_forall_mem_open.mpr fun z hz ↦ ?_
    obtain ⟨w, hw, hws⟩ := exists_signs (A z) (d z)
    let v := (1 - u.val) * w
    refine ⟨{z' | t < μ v z'}, fun z' hz' ↦ ?_,
      isOpen_lt continuous_const (hcont v), ?_⟩
    · refine lt_of_lt_of_le (show t < μ v z' from hz') (Finset.sum_le_sum fun q _ ↦ ?_)
      have h1 : 0 ≤ 1 - u.val q := sub_nonneg.mpr (u.property.1 _).2
      have h2 : |w q| ≤ 1 := abs_le.mpr (hw _)
      change d z' q * ((1 - u.val q) * w q) ≤ _
      refine (le_abs_self _).trans ?_
      rw [abs_mul, abs_mul, abs_of_nonneg h1]
      exact mul_le_mul_of_nonneg_left (mul_le_of_le_one_right h1 h2) (abs_nonneg _)
    · change t < μ v z
      have : μ v z = G u z := by
        refine Finset.sum_congr rfl fun q hq ↦ ?_
        change d z q * ((1 - u.val q) * w q) = _
        rw [← hws q hq]
        ring
      rw [this]
      exact hz
  have hGmono : ∀ u v : U, (∀ q, v.val q ≤ u.val q) → ∀ z, G u z ≤ G v z := by
    intro u v huv z
    exact Finset.sum_le_sum fun q _ ↦
      mul_le_mul_of_nonneg_left (sub_le_sub_left (huv _) _) (abs_nonneg _)
  let mul : U → U → U := fun u v ↦ ⟨u.val * v.val, fun q ↦
    ⟨mul_nonneg (u.property.1 q).1 (v.property.1 q).1,
      (mul_le_of_le_one_right (u.property.1 q).1 (v.property.1 q).2).trans (u.property.1 q).2⟩, by
      rw [ContinuousMap.mul_apply, u.property.2, v.property.2, mul_one]⟩
  have hmul_left : ∀ u v : U, ∀ q, (mul u v).val q ≤ u.val q := fun u v q ↦
    mul_le_of_le_one_right (u.property.1 q).1 (v.property.1 q).2
  have hmul_right : ∀ u v : U, ∀ q, (mul u v).val q ≤ v.val q := fun u v q ↦
    mul_le_of_le_one_left (v.property.1 q).1 (u.property.1 q).2
  have hunion : ∀ t : ℝ, (⋃ u : U, {z | t < G u z}) = {z | t < V z} := by
    intro t
    ext z
    rw [mem_iUnion]
    constructor
    · rintro ⟨u, hu⟩
      change t < G u z at hu
      refine lt_of_lt_of_le hu (Finset.sum_le_sum fun q _ ↦ ?_)
      exact mul_le_of_le_one_right (abs_nonneg _) (sub_le_self _ (u.property.1 _).1)
    · intro hz
      obtain ⟨u, hu, hua⟩ := interpolate ((A z).finite_toSet.insert p)
        (fun q ↦ if q = p then 1 else 0) (t := Icc (0 : ℝ) 1)
        (nonempty_Icc.mpr zero_le_one) fun q _ ↦ by split <;> norm_num
      have hup : u p = 1 := by simpa using hua p (mem_insert _ _)
      refine ⟨⟨u, hu, hup⟩, ?_⟩
      have : G ⟨u, hu, hup⟩ z = V z := by
        refine Finset.sum_congr rfl fun q hq ↦ ?_
        have hne : q ≠ p := fun h ↦ hp z (h ▸ hq)
        change |d z q| * (1 - u q) = _
        rw [hua _ (mem_insert_of_mem _ hq), ite_eq_right hne, sub_zero, mul_one]
      change t < G ⟨u, hu, hup⟩ z
      rw [this]
      exact hz
  -- choose the constants
  let m : ℝ := ν.real univ
  have hm : 0 ≤ m := measureReal_nonneg
  let η : ℝ := 1 / (2 * (m + 1))
  have hη : 0 < η := by positivity
  obtain ⟨J, hJ⟩ := exists_nat_gt (M / η)
  have hJM : M < J * η := (div_lt_iff₀ hη).mp hJ
  let δ : ℝ := 1 / (2 * (M + 1) * (J + 1))
  have hδ : 0 < δ := by positivity
  have happ : ∀ j : ℕ, ∃ u : U, ν ({z | (j : ℝ) * η < V z} \ {z | (j : ℝ) * η < G u z}) <
      ENNReal.ofReal δ := by
    intro j
    rw [← hunion]
    refine directed_open ν _ (fun u ↦ hGlsc u _) (fun u v ↦ ⟨mul u v, ?_, ?_⟩)
      (ENNReal.ofReal_pos.mpr hδ).ne'
    · exact fun z hz ↦ lt_of_lt_of_le hz (hGmono _ _ (hmul_left u v) z)
    · exact fun z hz ↦ lt_of_lt_of_le hz (hGmono _ _ (hmul_right u v) z)
  choose uj huj using happ
  have hprod : ∀ k : ℕ, ∃ u : U, ∀ j < k, ∀ q, u.val q ≤ (uj j).val q := by
    intro k
    induction k with
    | zero => exact ⟨uj 0, fun j hj ↦ absurd hj (Nat.not_lt_zero j)⟩
    | succ k ih =>
      obtain ⟨u, hu⟩ := ih
      refine ⟨mul u (uj k), fun j hj q ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hj with h | rfl
      · exact (hmul_left _ _ q).trans (hu j h q)
      · exact hmul_right _ _ q
  obtain ⟨u, hu⟩ := hprod J
  let B : Set Z := ⋃ j ∈ Finset.range J,
    ({z | (j : ℝ) * η < V z} \ {z | (j : ℝ) * η < G u z})
  have hVopen : ∀ t : ℝ, IsOpen {z | t < V z} := fun t ↦
    hunion t ▸ isOpen_iUnion fun v ↦ hGlsc v t
  have hBm : MeasurableSet B := Finset.measurableSet_biUnion _ fun j _ ↦
    (hVopen _).measurableSet.diff (hGlsc u _).measurableSet
  have hBν : ν.real B ≤ J * δ := by
    refine (measureReal_biUnion_finset_le _ _).trans ?_
    have : ∀ j ∈ Finset.range J,
        ν.real ({z | (j : ℝ) * η < V z} \ {z | (j : ℝ) * η < G u z}) ≤ δ := by
      intro j hj
      refine ENNReal.toReal_le_of_le_ofReal hδ.le ?_
      refine (measure_mono (sdiff_subset_sdiff_right fun z hz ↦ ?_)).trans (huj j).le
      exact lt_of_lt_of_le (show (j : ℝ) * η < G (uj j) z from hz)
        (hGmono _ _ (hu j (Finset.mem_range.mp hj)) z)
    exact (Finset.sum_le_sum this).trans_eq (by simp)
  have hpoint : ∀ z, μ u.val z ≤ η + B.indicator (fun _ ↦ M) z := by
    intro z
    have h1 : μ u.val z ≤ V z - G u z := by
      simp only [μ, V, G, ← Finset.sum_sub_distrib]
      refine Finset.sum_le_sum fun q _ ↦ ?_
      have : |d z q| - |d z q| * (1 - u.val (q)) =
          |d z q| * u.val (q) := by ring
      rw [this]
      exact mul_le_mul_of_nonneg_right (le_abs_self _) (u.property.1 _).1
    have hG0 : 0 ≤ G u z := Finset.sum_nonneg fun q _ ↦
      mul_nonneg (abs_nonneg _) (sub_nonneg.mpr (u.property.1 _).2)
    by_cases hz : z ∈ B
    · rw [indicator_of_mem hz]
      have := hVM z
      change V z ≤ M at this
      linarith
    rw [indicator_of_notMem hz, add_zero]
    refine h1.trans ?_
    by_contra hbig
    rw [not_le] at hbig
    have hVη : η < V z := by linarith
    have hV0 : 0 < V z / η := div_pos (hη.trans hVη) hη
    set j := ⌈V z / η⌉₊ - 1 with hj
    have hj1 : j + 1 = ⌈V z / η⌉₊ := by
      have := Nat.ceil_pos.mpr hV0
      omega
    have hlow : (j : ℝ) * η < V z := by
      have : (j : ℝ) < V z / η := Nat.lt_ceil.mp (by omega)
      exact (lt_div_iff₀ hη).mp this
    have hhigh : V z ≤ ((j : ℝ) + 1) * η := by
      have : V z / η ≤ ((j + 1 : ℕ) : ℝ) := by
        rw [hj1]
        exact Nat.le_ceil _
      push_cast at this
      exact (div_le_iff₀ hη).mp this
    have hjJ : j < J := by
      have h2 : (j : ℝ) * η < J * η := hlow.trans_le ((hVM z).trans hJM.le)
      exact_mod_cast lt_of_mul_lt_mul_right h2 hη.le
    have hG : (j : ℝ) * η < G u z := by
      by_contra h2
      exact hz (mem_biUnion (Finset.mem_range.mpr hjJ) ⟨hlow, h2⟩)
    linarith
  have hfinal : (1 : ℝ) ≤ η * m + M * ν.real B := by
    have hint : Integrable (μ u.val) ν :=
      (hcont u.val).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    have hind : Integrable (B.indicator fun _ ↦ M) ν := (integrable_const M).indicator hBm
    have h1 : ∫ z, μ u.val z ∂ν ≤ ∫ z, (η + B.indicator (fun _ ↦ M) z) ∂ν :=
      integral_mono hint ((integrable_const η).add hind) hpoint
    rw [show ∫ z, μ u.val z ∂ν = u.val p from hrep u.val,
      u.property.2, integral_add (integrable_const η) hind,
      integral_const,
      integral_indicator_const M hBm, smul_eq_mul, smul_eq_mul] at h1
    linarith
  have h1 : η * m < 1 / 2 := by
    rw [show η * m = m / (2 * (m + 1)) by simp only [η]; ring, div_lt_iff₀ (by positivity)]
    linarith
  have h2 : M * ν.real B ≤ 1 / 2 := by
    refine (mul_le_mul_of_nonneg_left hBν hM).trans ?_
    have : M * (J * δ) = (M / (M + 1)) * ((J : ℝ) / (J + 1)) * (1 / 2) := by
      simp only [δ]
      field_simp
    rw [this]
    have a1 : M / (M + 1) ≤ 1 := (div_le_one (by positivity)).mpr (by linarith)
    have a2 : (J : ℝ) / (J + 1) ≤ 1 := (div_le_one (by positivity)).mpr (by linarith)
    have := (mul_le_of_le_one_right (show 0 ≤ M / (M + 1) by positivity) a2).trans a1
    linarith
  linarith

private theorem compact_of_condensation {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [T35Space Y] [CompactSpace X] [T2Space X] (ψ : CpSpace Y → CpSpace X) (hψ : Continuous ψ)
    (hbij : Bijective ψ) (hlin : IsLinearCpMap ψ) : CompactSpace Y := by
  classical
  let mk : C(Y, ℝ) → CpSpace Y := fun f ↦ ⟨f, f.continuous⟩
  let L : C(Y, ℝ) →ₗ[ℝ] C(X, ℝ) :=
    { toFun := fun f ↦ ⟨(ψ (mk f)).val, (ψ (mk f)).property⟩
      map_add' := fun f g ↦ by
        ext x
        exact hlin.1 (mk f) (mk g) x
      map_smul' := fun c f ↦ by
        ext x
        exact hlin.2 c (mk f) x }
  have hLinj : Injective L := by
    intro f g h
    have : ψ (mk f) = ψ (mk g) := Subtype.ext (congrArg (fun F : C(X, ℝ) ↦ ⇑F) h)
    exact DFunLike.coe_injective (congrArg Subtype.val (hbij.1 this))
  have hLsurj : Surjective L := by
    intro g
    obtain ⟨f, hf⟩ := hbij.2 ⟨g, g.continuous⟩
    refine ⟨⟨f.val, f.property⟩, DFunLike.coe_injective ?_⟩
    exact congrArg Subtype.val hf
  have hL : ∀ {α : Type} (l : Filter α) (F : α → C(Y, ℝ)) (f : C(Y, ℝ)),
      (∀ y, Tendsto (fun a ↦ F a y) l (𝓝 (f y))) →
        ∀ x, Tendsto (fun a ↦ L (F a) x) l (𝓝 (L f x)) := by
    intro α l F f hF x
    have h1 : Tendsto (fun a ↦ mk (F a)) l (𝓝 (mk f)) :=
      tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr hF)
    have h2 := tendsto_subtype_rng.mp ((hψ.tendsto (mk f)).comp h1)
    exact tendsto_pi_nhds.mp h2 x
  -- finite supports
  have hsupp : ∀ x : X, ∃ (s : Finset Y) (c : Y → ℝ), ∀ f : C(Y, ℝ),
      L f x = ∑ y ∈ s, c y * f y := by
    intro x
    have hV : IsOpen {g : CpSpace Y | |(ψ g).val x| < 1} :=
      isOpen_lt (((continuous_apply x).comp continuous_subtypeVal).comp hψ).abs
        continuous_const
    obtain ⟨W, hW, hWV⟩ := isOpen_induced_iff.mp hV
    have h0W : (mk 0).val ∈ W := by
      have h0 : mk 0 ∈ {g : CpSpace Y | |(ψ g).val x| < 1} := by
        have : L 0 x = 0 := by rw [map_zero, ContinuousMap.zero_apply]
        change |L 0 x| < 1
        rw [this]
        norm_num
      rw [← hWV] at h0
      exact h0
    obtain ⟨s, u, hu, hsu⟩ := isOpen_pi_iff.mp hW _ h0W
    have hδ : ∀ y ∈ s, ∃ δ > 0, Metric.ball (0 : ℝ) δ ⊆ u y := fun y hy ↦
      Metric.isOpen_iff.mp (hu y hy).1 0 (hu y hy).2
    choose! δ hδ0 hδu using hδ
    obtain ⟨δ₀, hδ₀, hle⟩ : ∃ δ₀ > 0, ∀ y ∈ s, δ₀ ≤ δ y := by
      rcases s.eq_empty_or_nonempty with rfl | hne
      · exact ⟨1, one_pos, by simp⟩
      · exact ⟨s.inf' hne δ, (Finset.lt_inf'_iff hne).mpr hδ0, fun y hy ↦ Finset.inf'_le _ hy⟩
    obtain ⟨c, hc⟩ := finite_support ((ContinuousMap.evalCLM ℝ x).toLinearMap.comp L) (s := s) hδ₀
      fun f hf ↦ by
        have : mk f ∈ Subtype.val ⁻¹' W := hsu fun y hy ↦ hδu y hy (by
          rw [Metric.mem_ball, Real.dist_eq, sub_zero]
          exact (hf y hy).trans_le (hle y hy))
        exact hWV.subset this
    exact ⟨s, c, hc⟩
  choose s c hsc using hsupp
  have hbdd := pseudocompact L hLinj hL
  -- pass to the Stone–Čech compactification
  let ι : C(Y, StoneCech Y) := ⟨stoneCechUnit, continuous_stoneCechUnit⟩
  let T : C(StoneCech Y, ℝ) →ₗ[ℝ] C(X, ℝ) := L.comp
    (ContinuousMap.compRightAlgHom ℝ ℝ ι).toLinearMap
  have hT : ∀ F x, T F x = ∑ y ∈ s x, c x y * F (stoneCechUnit y) :=
    fun F x ↦ hsc x (F.comp ι)
  have hTinj : Injective T := by
    intro F G h
    have h' : F.comp ι = G.comp ι := hLinj h
    exact DFunLike.coe_injective (denseRange_stoneCechUnit.equalizer F.continuous G.continuous
      (funext fun y ↦ DFunLike.congr_fun h' y))
  have hTsurj : Surjective T := by
    intro g
    obtain ⟨f, hf⟩ := hLsurj g
    obtain ⟨R, hR⟩ := hbdd f
    let f' : Y → Icc (-R) R := fun y ↦ ⟨f y, abs_le.mp (hR y)⟩
    have hf' : Continuous f' := f.continuous.subtype_mk _
    refine ⟨⟨fun q ↦ (stoneCechExtend hf' q).val,
      continuous_subtypeVal.comp (continuous_stoneCechExtend hf')⟩, ?_⟩
    rw [← hf]
    change L _ = L f
    congr 1
    ext y
    exact congrArg Subtype.val (stoneCechExtend_stoneCechUnit hf' y)
  have hTc : Continuous T := by
    refine T.continuous_of_seq_closed_graph fun F G g hF hg ↦ ?_
    ext x
    have h1 : Tendsto (fun n ↦ T (F n) x) atTop (𝓝 (g x)) :=
      ((ContinuousMap.evalCLM ℝ x).continuous.tendsto g).comp hg
    have h2 : Tendsto (fun n ↦ T (F n) x) atTop (𝓝 (T G x)) :=
      hL atTop (fun n ↦ (F n).comp ι) (G.comp ι)
        (fun y ↦ ((ContinuousMap.evalCLM ℝ (ι y)).continuous.tendsto G).comp hF) x
    exact tendsto_nhds_unique h1 h2
  let e : C(StoneCech Y, ℝ) ≃L[ℝ] C(X, ℝ) :=
    (LinearEquiv.ofBijective T ⟨hTinj, hTsurj⟩).toContinuousLinearEquivOfContinuous hTc
  have he : ∀ F, e F = T F := fun _ ↦ rfl
  suffices hsur : Surjective (stoneCechUnit : Y → StoneCech Y) by
    have h1 : IsCompact (range (stoneCechUnit : Y → StoneCech Y)) := by
      rw [hsur.range_eq]
      exact isCompact_univ
    rw [← image_univ] at h1
    exact ⟨isDenseEmbedding_stoneCechUnit.isEmbedding.isCompact_iff.mpr h1⟩
  intro p
  by_contra hp
  borelize (X × Bool)
  obtain ⟨ν, _, _, hrep⟩ := exists_representation e p
  -- the finitely supported functionals, as functionals on `C(βY)`
  have hinj : Injective (stoneCechUnit : Y → StoneCech Y) :=
    isDenseEmbedding_stoneCechUnit.injective
  let A : X × Bool → Finset (StoneCech Y) := fun z ↦ (s z.1).image stoneCechUnit
  let d : X × Bool → StoneCech Y → ℝ := fun z ↦
    extend stoneCechUnit (fun y ↦ cond z.2 (c z.1 y) (-c z.1 y)) 0
  have hμ : ∀ F z, ∑ q ∈ A z, d z q * F q = cond z.2 (e F z.1) (-e F z.1) := by
    rintro F ⟨x, b⟩
    simp only [A, d]
    rw [Finset.sum_image fun _ _ _ _ h ↦ hinj h]
    simp only [hinj.extend_apply, he, hT]
    cases b <;> simp
  have hbound : ∀ z, ∑ q ∈ A z, |d z q| ≤ ‖(e : C(StoneCech Y, ℝ) →L[ℝ] C(X, ℝ))‖ := by
    refine fun z ↦ sum_abs_le _ _ (norm_nonneg _) fun F ↦ ?_
    have h1 : |e F z.1| ≤ ‖(e : C(StoneCech Y, ℝ) →L[ℝ] C(X, ℝ))‖ * ‖F‖ :=
      ((e F).norm_coe_le_norm z.1).trans
        ((e : C(StoneCech Y, ℝ) →L[ℝ] C(X, ℝ)).le_opNorm F)
    rw [hμ]
    obtain ⟨x, b⟩ := z
    cases b
    · rwa [Bool.cond_false, abs_neg]
    · exact h1
  refine false_of_representation ν p A d (fun z h ↦ ?_) (norm_nonneg _) hbound (fun F ↦ ?_)
    fun F ↦ ?_
  · obtain ⟨y, -, hy⟩ := Finset.mem_image.mp h
    exact hp ⟨y, hy⟩
  · simp only [hμ]
    refine continuous_prod_of_discrete_right.mpr fun b ↦ ?_
    cases b
    · exact (e F).continuous.neg
    · exact (e F).continuous
  · simp only [hμ]
    exact hrep F

/-- Open Problem 4.5.1 has a positive answer. -/
theorem proved : LinearBiCondensationCpPreservesCompact := by
  intro X Y _ _ _ _ _ _ _ ⟨ψ, hψ, hbij, hlin⟩
  exact compact_of_condensation ψ hψ hbij hlin

end TopologyByExample.OpenProblems.Resolved.TbeOp1115
