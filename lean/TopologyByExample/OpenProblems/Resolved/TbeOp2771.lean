/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
import TopologyByExample.Theorems.CpInterpolation

/-!
# Linear equivalence of function spaces preserves `K_{σδ}`-spaces

If `X` is a `K_{σδ}`-space and `C_p(X)` is linearly homeomorphic to `C_p(Y)`, then `Y` is a
`K_{σδ}`-space.

Let `T : C_p(X) → C_p(Y)` be the linear homeomorphism and let `S` be its inverse. Every value
`(T f)(y)` is a finite linear combination of values of `f`, and similarly for `S`. Write `X` as the
intersection over `n` of the unions of compact sets `K n m` in `βX`. For bounds `m`, `r`, `l`,
consider the points `p` of `βY` for which there are `r` points `x i` of `βX`, taken from the first
`m` compact sets of level `n`, and coefficients `a i` bounded by `l`, such that
`(T f)(p) = ∑ a i * f (x i)` for bounded `f`, and `g p = ∑ a i * (S g)(x i)` with
`|(S g)(x i)| ≤ l` for every `g` bounded by one. These sets are compact. The first family of
equations shows that the finitely supported measure `∑ a i δ (x i)` depends only on `p`, so that
its support lies in `X`; the second family then shows that `p` lies in `Y`. The bounds on the values
of `S g` ensure that points of the remainder with cancelling coefficients do no harm.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.TkachukCpVol4

namespace TopologyByExample.OpenProblems.Resolved.TbeOp2771

section Clamp

variable {Z : Type} [TopologicalSpace Z]

/-- The truncation of a real number to the interval `[-M, M]`. -/
private def cut (M t : ℝ) : ℝ := max (-M) (min M t)

private theorem cut_of_abs_le {M t : ℝ} (h : |t| ≤ M) : cut M t = t := by
  rw [abs_le] at h
  rw [cut, min_eq_right h.2, max_eq_right h.1]

private theorem continuous_cut (M : ℝ) : Continuous (cut M) :=
  continuous_const.max (continuous_const.min continuous_id)

private theorem cut_mem {M : ℝ} (hM : 0 ≤ M) (t : ℝ) : cut M t ∈ Icc (-M) M :=
  ⟨le_max_left _ _, max_le (by linarith) (min_le_left _ _)⟩

/-- The extension to the Stone--Čech compactification of a truncated function. -/
private theorem exists_ext {M : ℝ} (hM : 0 ≤ M) {u : Z → ℝ} (hu : Continuous u) :
    ∃ U : StoneCech Z → ℝ, Continuous U ∧ ∀ z, U (stoneCechUnit z) = cut M (u z) := by
  have : CompactSpace (Icc (-M) M) := isCompact_iff_compactSpace.mp isCompact_Icc
  have hv : Continuous fun z ↦ (⟨cut M (u z), cut_mem hM _⟩ : Icc (-M) M) :=
    ((continuous_cut M).comp hu).subtype_mk _
  refine ⟨fun q ↦ (stoneCechExtend hv q).val,
    continuous_subtypeVal.comp (continuous_stoneCechExtend hv), fun z ↦ ?_⟩
  simp only [stoneCechExtend_stoneCechUnit]

private noncomputable def ext (M : ℝ) (u : Z → ℝ) : StoneCech Z → ℝ :=
  open Classical in
  if h : 0 ≤ M ∧ Continuous u then (exists_ext h.1 h.2).choose else 0

private theorem continuous_ext {M : ℝ} (hM : 0 ≤ M) {u : Z → ℝ} (hu : Continuous u) :
    Continuous (ext M u) := by
  rw [ext, dite_eq_left ⟨hM, hu⟩]
  exact (exists_ext hM hu).choose_spec.1

private theorem ext_unit {M : ℝ} (hM : 0 ≤ M) {u : Z → ℝ} (hu : Continuous u) (z : Z) :
    ext M u (stoneCechUnit z) = cut M (u z) := by
  rw [ext, dite_eq_left ⟨hM, hu⟩]
  exact (exists_ext hM hu).choose_spec.2 z

/-- Truncated extensions which do not reach the smaller bound agree. -/
private theorem ext_eq_of_abs_lt {M N : ℝ} (hM : 0 ≤ M) (hMN : M ≤ N) {u : Z → ℝ}
    (hu : Continuous u) {q : StoneCech Z} (h : |ext M u q| < M) : ext N u q = ext M u q := by
  have hN : 0 ≤ N := hM.trans hMN
  have he : (fun q ↦ cut M (ext N u q)) = ext M u := by
    refine denseRange_stoneCechUnit.equalizer ((continuous_cut M).comp (continuous_ext hN hu))
      (continuous_ext hM hu) (funext fun z ↦ ?_)
    simp only [comp_apply, ext_unit hN hu, ext_unit hM hu, cut]
    rcases le_total (u z) (-N) with h1 | h1
    · rw [min_eq_right (show u z ≤ N by linarith), max_eq_left h1,
        min_eq_right (show -N ≤ M by linarith), min_eq_right (show u z ≤ M by linarith),
        max_eq_left (show -N ≤ -M by linarith), max_eq_left (show u z ≤ -M by linarith)]
    rcases le_total (u z) N with h2 | h2
    · rw [min_eq_right h2, max_eq_right h1]
    · rw [min_eq_left h2, max_eq_right (show -N ≤ N by linarith), min_eq_left hMN,
        min_eq_left (hMN.trans h2)]
  have h1 : cut M (ext N u q) = ext M u q := congrFun he q
  rw [abs_lt] at h
  rw [← h1] at h ⊢
  unfold cut at h ⊢
  rcases max_cases (-M) (min M (ext N u q)) with ⟨e1, -⟩ | ⟨e1, -⟩
  · rw [e1] at h
    exact (lt_irrefl _ h.1).elim
  rcases min_cases M (ext N u q) with ⟨e2, -⟩ | ⟨e2, -⟩
  · rw [e1, e2] at h
    exact (lt_irrefl _ h.2).elim
  rw [e1, e2]

end Clamp

/-- A linear map between function spaces which is continuous for pointwise convergence has finitely
supported evaluations. -/
private theorem exists_rep {Z W : Type} [TopologicalSpace Z] [T35Space Z] [TopologicalSpace W]
    (h : {f : Z → ℝ // Continuous f} → {f : W → ℝ // Continuous f}) (hc : Continuous h)
    (T : C(Z, ℝ) →ₗ[ℝ] C(W, ℝ))
    (hT : ∀ f : C(Z, ℝ), ∀ w, T f w = (h ⟨f, f.continuous⟩).val w) (w : W) :
    ∃ (F : Finset Z) (c : Z → ℝ), ∀ f : C(Z, ℝ), T f w = ∑ z ∈ F, c z * f z := by
  classical
  have hcw : Continuous fun f : {f : Z → ℝ // Continuous f} ↦ (h f).val w :=
    (continuous_apply w).comp (continuous_subtypeVal.comp hc)
  obtain ⟨O, hO, hOe⟩ := isOpen_induced_iff.mp
    ((Metric.isOpen_ball (x := (0 : ℝ)) (ε := 1)).preimage hcw)
  have h0 : (0 : Z → ℝ) ∈ O := by
    have : (⟨0, continuous_const⟩ : {f : Z → ℝ // Continuous f}) ∈
        Subtype.val ⁻¹' O := by
      rw [hOe]
      have h1 : (h ⟨0, continuous_const⟩).val w = 0 := by
        have h2 := hT 0 w
        rw [map_zero] at h2
        exact h2.symm
      change (h ⟨0, continuous_const⟩).val w ∈ Metric.ball (0 : ℝ) 1
      rw [h1]
      exact Metric.mem_ball_self one_pos
    exact this
  obtain ⟨F, u, hu, hF⟩ := isOpen_pi_iff.mp hO 0 h0
  have hz : ∀ f : C(Z, ℝ), (∀ z ∈ F, f z = 0) → T f w = 0 := by
    intro f hf
    by_contra hne
    let g : C(Z, ℝ) := (T f w)⁻¹ • f
    have hg : (⟨g, g.continuous⟩ : {f : Z → ℝ // Continuous f}) ∈ Subtype.val ⁻¹' O := by
      refine hF fun z hz ↦ ?_
      have : g z = 0 := by simp [g, hf z hz]
      change g z ∈ u z
      rw [this]
      exact (hu z hz).2
    rw [hOe] at hg
    have h1 : (h ⟨g, g.continuous⟩).val w ∈ Metric.ball (0 : ℝ) 1 := hg
    rw [← hT g w] at h1
    have h2 : T g w = 1 := by
      simp only [g, map_smul, ContinuousMap.smul_apply, smul_eq_mul, inv_mul_cancel₀ hne]
    rw [h2] at h1
    simp at h1
  have he : ∀ z : Z, ∃ e : C(Z, ℝ), ∀ y ∈ F, e y = if y = z then 1 else 0 := by
    intro z
    obtain ⟨g, hg⟩ := PointwiseFunctionSpace.exists_interpolant F.finite_toSet
      (fun y ↦ if y = z then (1 : ℝ) else 0)
    exact ⟨g.toContinuousMap, hg⟩
  choose e he using he
  refine ⟨F, fun z ↦ T (e z) w, fun f ↦ ?_⟩
  have h1 : T (f - ∑ z ∈ F, f z • e z) w = 0 := by
    refine hz _ fun y hy ↦ ?_
    rw [ContinuousMap.sub_apply, ContinuousMap.sum_apply]
    have h2 : ∑ z ∈ F, (f z • e z) y = f y := by
      rw [Finset.sum_eq_single_of_mem y hy]
      · simp [he y y hy]
      · intro z _ hzy
        simp [he z y hy, hzy.symm]
    rw [h2, sub_self]
  rw [map_sub, map_sum, ContinuousMap.sub_apply, ContinuousMap.sum_apply, sub_eq_zero] at h1
  rw [h1]
  refine Finset.sum_congr rfl fun z _ ↦ ?_
  rw [map_smul, ContinuousMap.smul_apply, smul_eq_mul, mul_comm]

section Witness

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- The points of `βY` with `r` points of `L` in `βX` and coefficients bounded by `l` which
represent the linear equivalence `T`. -/
private def witness (T : C(X, ℝ) ≃ₗ[ℝ] C(Y, ℝ)) (L : Set (StoneCech X)) (r l : ℕ) :
    Set (StoneCech Y × (Fin r → StoneCech X) × (Fin r → ℝ)) :=
  {t | (∀ i, t.2.1 i ∈ L) ∧ (∀ i, t.2.2 i ∈ Icc (-(l : ℝ)) l) ∧
    (∀ (f : C(X, ℝ)) (C : ℝ), 0 ≤ C → (∀ x, |f x| ≤ C) →
      ext (r * l * C + 1) (T f) t.1 = ∑ i, t.2.2 i * ext C f (t.2.1 i)) ∧
    (∀ g : C(Y, ℝ), (∀ y, |g y| ≤ 1) →
      (∀ i, |ext (l + 1) (T.symm g) (t.2.1 i)| ≤ l) ∧
      ext 1 g t.1 = ∑ i, t.2.2 i * ext (l + 1) (T.symm g) (t.2.1 i))}

private theorem isCompact_witness (T : C(X, ℝ) ≃ₗ[ℝ] C(Y, ℝ)) {L : Set (StoneCech X)}
    (hL : IsCompact L) (r l : ℕ) : IsCompact (witness T L r l) := by
  have hx : ∀ i : Fin r, Continuous
      fun t : StoneCech Y × (Fin r → StoneCech X) × (Fin r → ℝ) ↦ t.2.1 i :=
    fun i ↦ (continuous_apply i).comp (continuous_fst.comp continuous_snd)
  have ha : ∀ i : Fin r, Continuous
      fun t : StoneCech Y × (Fin r → StoneCech X) × (Fin r → ℝ) ↦ t.2.2 i :=
    fun i ↦ (continuous_apply i).comp (continuous_snd.comp continuous_snd)
  have hbig : IsCompact ((univ : Set (StoneCech Y)) ×ˢ
      ((univ.pi fun _ : Fin r ↦ L) ×ˢ (univ.pi fun _ : Fin r ↦ Icc (-(l : ℝ)) l))) :=
    isCompact_univ.prod ((isCompact_univ_pi fun _ ↦ hL).prod
      (isCompact_univ_pi fun _ ↦ isCompact_Icc))
  refine hbig.of_isClosed_subset ?_ fun t ht ↦
    ⟨mem_univ _, fun i _ ↦ ht.1 i, fun i _ ↦ ht.2.1 i⟩
  refine IsClosed.and ?_ (IsClosed.and ?_ (IsClosed.and ?_ ?_))
  · simp only [ofPred_forall]
    exact isClosed_iInter fun i ↦ hL.isClosed.preimage (hx i)
  · simp only [ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_Icc.preimage (ha i)
  · simp only [ofPred_forall]
    refine isClosed_iInter fun f ↦ isClosed_iInter fun C ↦ isClosed_iInter fun hC ↦
      isClosed_iInter fun _ ↦ isClosed_eq ?_ ?_
    · exact (continuous_ext (by positivity) (T f).continuous).comp continuous_fst
    · exact continuous_finsetSum _ fun i _ ↦
        (ha i).mul ((continuous_ext hC f.continuous).comp (hx i))
  · simp only [ofPred_forall]
    refine isClosed_iInter fun g ↦ isClosed_iInter fun _ ↦ ?_
    have hS : ∀ i : Fin r, Continuous
        fun t : StoneCech Y × (Fin r → StoneCech X) × (Fin r → ℝ) ↦
          ext (l + 1) (T.symm g) (t.2.1 i) :=
      fun i ↦ (continuous_ext (by positivity) (T.symm g).continuous).comp (hx i)
    refine IsClosed.and ?_ (isClosed_eq ?_ ?_)
    · simp only [ofPred_forall]
      exact isClosed_iInter fun i ↦ isClosed_le (hS i).abs continuous_const
    · exact (continuous_ext zero_le_one g.continuous).comp continuous_fst
    · exact continuous_finsetSum _ fun i _ ↦ (ha i).mul (hS i)

/-- Points of `Y` have witnesses. -/
private theorem exists_witness (T : C(X, ℝ) ≃ₗ[ℝ] C(Y, ℝ))
    (repT : ∀ w : Y, ∃ (F : Finset X) (c : X → ℝ),
      ∀ f : C(X, ℝ), T f w = ∑ z ∈ F, c z * f z)
    (G : X → Finset Y) (d : X → Y → ℝ)
    (hGd : ∀ (w : X) (f : C(Y, ℝ)), T.symm f w = ∑ z ∈ G w, d w z * f z)
    (L : ℕ → Set (StoneCech X)) (hL : Monotone L) (hXL : ∀ x : X, ∃ j, stoneCechUnit x ∈ L j)
    (y : Y) : ∃ (m r l : ℕ) (x : Fin r → StoneCech X) (a : Fin r → ℝ),
      (stoneCechUnit y, x, a) ∈ witness T (L m) r l := by
  obtain ⟨F, c, hc⟩ := repT y
  choose j hj using hXL
  let m := F.sup j
  let B : X → ℝ := fun x ↦ ∑ w ∈ G x, |d x w|
  obtain ⟨l, hl⟩ := exists_nat_ge (∑ x ∈ F, (|c x| + B x))
  have hB : ∀ x, 0 ≤ B x := fun x ↦ Finset.sum_nonneg fun _ _ ↦ abs_nonneg _
  have hle : ∀ x ∈ F, |c x| + B x ≤ l := fun x hx ↦
    (Finset.single_le_sum (f := fun x ↦ |c x| + B x)
      (fun z _ ↦ add_nonneg (abs_nonneg _) (hB z)) hx).trans hl
  let e := F.equivFin
  let pt : Fin F.card → X := fun i ↦ (e.symm i).val
  have hpt : ∀ i, pt i ∈ F := fun i ↦ (e.symm i).property
  have hsum : ∀ φ : X → ℝ, ∑ i, φ (pt i) = ∑ x ∈ F, φ x := by
    intro φ
    rw [← Finset.sum_coe_sort F φ]
    exact e.symm.sum_comp fun x : F ↦ φ x.val
  refine ⟨m, F.card, l, fun i ↦ stoneCechUnit (pt i), fun i ↦ c (pt i), ?_⟩
  have hcl : ∀ i, |c (pt i)| ≤ l := fun i ↦ by
    have := hle _ (hpt i)
    linarith [hB (pt i)]
  refine ⟨fun i ↦ ?_, fun i ↦ abs_le.1 (hcl i), fun f C hC hf ↦ ?_, fun g hg ↦ ?_⟩
  · exact hL (Finset.le_sup (f := j) (hpt i)) (hj _)
  · have h1 : ∑ i, c (pt i) * ext C f (stoneCechUnit (pt i)) = T f y := by
      rw [hc f, ← hsum]
      refine Finset.sum_congr rfl fun i _ ↦ ?_
      rw [ext_unit hC f.continuous, cut_of_abs_le (hf _)]
    have h2 : |T f y| ≤ F.card * l * C := by
      rw [← h1]
      refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
      have h3 : ∀ i ∈ Finset.univ, |c (pt i) * ext C f (stoneCechUnit (pt i))| ≤ l * C := by
        intro i _
        rw [abs_mul, ext_unit hC f.continuous, cut_of_abs_le (hf _)]
        exact mul_le_mul (hcl i) (hf _) (abs_nonneg _) (Nat.cast_nonneg _)
      refine (Finset.sum_le_sum h3).trans_eq ?_
      rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_assoc]
    change ext _ (T f) (stoneCechUnit y) = ∑ i, c (pt i) * ext C f (stoneCechUnit (pt i))
    rw [h1, ext_unit (by positivity) (T f).continuous, cut_of_abs_le (by linarith)]
  · have hS : ∀ i, |T.symm g (pt i)| ≤ l := fun i ↦ by
      have h1 : |T.symm g (pt i)| ≤ B (pt i) := by
        rw [hGd]
        refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun w _ ↦ ?_)
        rw [abs_mul]
        exact mul_le_of_le_one_right (abs_nonneg _) (hg w)
      have := hle _ (hpt i)
      linarith [abs_nonneg (c (pt i))]
    have h2 : ∀ i, ext (l + 1) (T.symm g) (stoneCechUnit (pt i)) = T.symm g (pt i) := by
      intro i
      rw [ext_unit (by positivity) (T.symm g).continuous]
      exact cut_of_abs_le (by linarith [hS i])
    refine ⟨fun i ↦ ?_, ?_⟩
    · change |ext (l + 1) (T.symm g) (stoneCechUnit (pt i))| ≤ l
      rw [h2]
      exact hS i
    · change ext 1 g (stoneCechUnit y) =
        ∑ i, c (pt i) * ext (l + 1) (T.symm g) (stoneCechUnit (pt i))
      simp only [h2]
      rw [ext_unit zero_le_one g.continuous, cut_of_abs_le (hg y),
        hsum fun x ↦ c x * T.symm g x, ← hc, T.apply_symm_apply]

/-- Points of `βY` with witnesses at all levels lie in `Y`. -/
private theorem mem_range_of_witness (T : C(X, ℝ) ≃ₗ[ℝ] C(Y, ℝ))
    (G : X → Finset Y) (d : X → Y → ℝ)
    (hGd : ∀ (w : X) (f : C(Y, ℝ)), T.symm f w = ∑ z ∈ G w, d w z * f z)
    (L : ℕ → ℕ → Set (StoneCech X))
    (hLX : ∀ q, (∀ n, ∃ m, q ∈ L n m) → q ∈ range (stoneCechUnit : X → StoneCech X))
    (p : StoneCech Y) (hw : ∀ n, ∃ (m r l : ℕ) (x : Fin r → StoneCech X) (a : Fin r → ℝ),
      (p, x, a) ∈ witness T (L n m) r l) : p ∈ range (stoneCechUnit : Y → StoneCech Y) := by
  choose m r l x a hxa using hw
  let μ : ℕ → StoneCech X →₀ ℝ := fun n ↦ ∑ i, Finsupp.single (x n i) (a n i)
  have hμ : ∀ (n : ℕ) (φ : StoneCech X → ℝ),
      ∑ i, a n i * φ (x n i) = (μ n).sum fun q b ↦ b * φ q := by
    intro n φ
    rw [← Finsupp.sum_finsetSum_index (fun _ ↦ zero_mul _) (fun _ _ _ ↦ add_mul _ _ _)]
    exact Finset.sum_congr rfl fun i _ ↦
      (Finsupp.sum_single_index (h := fun q b ↦ b * φ q) (zero_mul _)).symm
  have hint : ∀ (n n' : ℕ) (φ : C(StoneCech X, ℝ)),
      ∑ i, a n i * φ (x n i) = ∑ i, a n' i * φ (x n' i) := by
    intro n n' φ
    let f : C(X, ℝ) := φ.comp ⟨stoneCechUnit, continuous_stoneCechUnit⟩
    obtain ⟨C, hC⟩ := isCompact_univ.exists_bound_of_continuousOn
      (f := fun q ↦ φ q) φ.continuous.continuousOn
    let C' := max C 0
    have hC' : 0 ≤ C' := le_max_right _ _
    have hf : ∀ z, |f z| ≤ C' := fun z ↦ (hC _ (mem_univ _)).trans (le_max_left _ _)
    have hext : ext C' f = φ := by
      refine denseRange_stoneCechUnit.equalizer (continuous_ext hC' f.continuous)
        φ.continuous (funext fun z ↦ ?_)
      rw [comp_apply, ext_unit hC' f.continuous, cut_of_abs_le (hf z)]
      rfl
    let M : ℕ → ℝ := fun n ↦ r n * l n * C' + 1
    have hM : ∀ n, 0 ≤ M n := fun n ↦ by positivity
    have heq : ∀ n, ext (M n) (T f) p = ∑ i, a n i * φ (x n i) := by
      intro n
      have := (hxa n).2.2.1 f C' hC' hf
      rw [hext] at this
      exact this
    have hlt : ∀ n, |ext (M n) (T f) p| < M n := by
      intro n
      rw [heq]
      refine lt_of_le_of_lt (b := (r n : ℝ) * l n * C') ?_ (lt_add_one _)
      refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
      have h3 : ∀ i ∈ Finset.univ, |a n i * φ (x n i)| ≤ l n * C' := by
        intro i _
        rw [abs_mul]
        exact mul_le_mul (abs_le.2 ((hxa n).2.1 i))
          ((hC _ (mem_univ _)).trans (le_max_left _ _)) (abs_nonneg _) (Nat.cast_nonneg _)
      refine (Finset.sum_le_sum h3).trans_eq ?_
      rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_assoc]
    have hmono : ∀ n n', M n ≤ M n' →
        ∑ i, a n i * φ (x n i) = ∑ i, a n' i * φ (x n' i) := by
      intro n n' hnn
      rw [← heq, ← heq, ext_eq_of_abs_lt (hM n) hnn (T f).continuous (hlt n)]
    rcases le_total (M n) (M n') with hnn | hnn
    · exact hmono _ _ hnn
    · exact (hmono _ _ hnn).symm
  have hsame : ∀ n, μ n = μ 0 := by
    classical
    intro n
    ext q
    let E : Set (StoneCech X) := ((μ n).support ∪ (μ 0).support : Set (StoneCech X)) \ {q}
    have hE : E.Finite :=
      ((μ n).support.finite_toSet.union (μ 0).support.finite_toSet).subset sdiff_subset
    obtain ⟨φ, hφ0, hφ1, -⟩ := exists_continuous_zero_one_of_isClosed hE.isClosed
      (isClosed_singleton (x := q)) (disjoint_singleton_right.2 fun h ↦ h.2 rfl)
    have hval : ∀ k, (k = n ∨ k = 0) → ((μ k).sum fun s b ↦ b * φ s) = μ k q := by
      intro k hk
      rw [Finsupp.sum, Finset.sum_eq_single q]
      · rw [hφ1 rfl, Pi.one_apply, mul_one]
      · intro s hs hsq
        have : s ∈ E := by
          refine ⟨?_, hsq⟩
          rcases hk with rfl | rfl
          · exact Or.inl hs
          · exact Or.inr hs
        rw [hφ0 this, Pi.zero_apply, mul_zero]
      · intro hq
        rw [Finsupp.notMem_support_iff.1 hq, zero_mul]
    rw [← hval n (Or.inl rfl), ← hval 0 (Or.inr rfl), ← hμ, ← hμ]
    exact hint n 0 φ
  have hmem : ∀ n, ∀ q ∈ (μ 0).support, ∃ i, x n i = q := by
    classical
    intro n q hq
    rw [← hsame n] at hq
    obtain ⟨i, -, hi⟩ := Finset.mem_biUnion.1 (Finsupp.support_finsetSum hq)
    exact ⟨i, (Finset.mem_singleton.1 (Finsupp.support_single_subset hi)).symm⟩
  have hsupp : ∀ q ∈ (μ 0).support, ∃ z : X, stoneCechUnit z = q := by
    intro q hq
    refine hLX q fun n ↦ ?_
    obtain ⟨i, hi⟩ := hmem n q hq
    exact ⟨m n, hi ▸ (hxa n).1 i⟩
  choose z hz using hsupp
  by_contra hpY
  classical
  let V : Finset Y := (μ 0).support.attach.biUnion fun q ↦ G (z q.val q.property)
  have hdis : Disjoint (stoneCechUnit '' (V : Set Y)) {p} :=
    disjoint_singleton_right.2 fun ⟨y, _, hy⟩ ↦ hpY ⟨y, hy⟩
  obtain ⟨φ, hφ0, hφ1, hφ⟩ := exists_continuous_zero_one_of_isClosed
    (V.finite_toSet.image stoneCechUnit).isClosed isClosed_singleton hdis
  let g : C(Y, ℝ) := φ.comp ⟨stoneCechUnit, continuous_stoneCechUnit⟩
  have hg : ∀ y, |g y| ≤ 1 := fun y ↦
    abs_le.2 ⟨(neg_nonpos.2 zero_le_one).trans (hφ (stoneCechUnit y)).1,
      (hφ (stoneCechUnit y)).2⟩
  have hext : ext 1 g = φ := by
    refine denseRange_stoneCechUnit.equalizer (continuous_ext zero_le_one g.continuous)
      φ.continuous (funext fun y ↦ ?_)
    rw [comp_apply, ext_unit zero_le_one g.continuous, cut_of_abs_le (hg y)]
    rfl
  obtain ⟨hb, heq⟩ := (hxa 0).2.2.2 g hg
  have h1 : ext 1 g p = 1 := by
    rw [hext]
    exact hφ1 rfl
  have h2 : ∑ i, a 0 i * ext (l 0 + 1) (T.symm g) (x 0 i) = 0 := by
    rw [hμ 0 (ext (l 0 + 1) (T.symm g))]
    refine Finset.sum_eq_zero fun q hq ↦ ?_
    change μ 0 q * ext (l 0 + 1) (T.symm g) q = 0
    obtain ⟨i, hi⟩ := hmem 0 q hq
    have h3 : |ext (l 0 + 1) (T.symm g) q| ≤ l 0 := hi ▸ hb i
    have h4 : T.symm g (z q hq) = 0 := by
      rw [hGd]
      refine Finset.sum_eq_zero fun w hw ↦ ?_
      have : g w = 0 :=
        hφ0 ⟨w, Finset.mem_biUnion.2 ⟨⟨q, hq⟩, Finset.mem_attach _ _, hw⟩, rfl⟩
      rw [this, mul_zero]
    have h5 : ext (l 0 + 1) (T.symm g) q = 0 := by
      have h6 : ext (l 0 + 1) (T.symm g) q = cut (l 0 + 1) (T.symm g (z q hq)) := by
        conv_lhs => rw [← hz q hq]
        rw [ext_unit (by positivity) (T.symm g).continuous]
      rw [h6, h4, cut_of_abs_le]
      rw [abs_zero]
      positivity
    rw [h5, mul_zero]
  rw [h1, h2] at heq
  exact one_ne_zero heq

end Witness

/-- Linear equivalence of function spaces preserves `K_{σδ}`-spaces. -/
theorem proved : LEquivPreservesKSigmaDelta := by
  intro X Y _ _ hX hY hXY ⟨_, K, hK, hKr⟩
  obtain ⟨h, hadd, hsmul⟩ := hXY
  refine ⟨hY, ?_⟩
  let T : C(X, ℝ) ≃ₗ[ℝ] C(Y, ℝ) :=
    { toFun := fun f ↦ ⟨(h ⟨f, f.continuous⟩).val, (h ⟨f, f.continuous⟩).property⟩
      map_add' := fun f g ↦ by
        ext y
        exact hadd ⟨f, f.continuous⟩ ⟨g, g.continuous⟩ y
      map_smul' := fun c f ↦ by
        ext y
        exact hsmul c ⟨f, f.continuous⟩ y
      invFun := fun g ↦ ⟨(h.symm ⟨g, g.continuous⟩).val, (h.symm ⟨g, g.continuous⟩).property⟩
      left_inv := fun f ↦ by
        ext x
        change (h.symm (h ⟨f, f.continuous⟩)).val x = f x
        rw [h.symm_apply_apply]
      right_inv := fun g ↦ by
        ext y
        change (h (h.symm ⟨g, g.continuous⟩)).val y = g y
        rw [h.apply_symm_apply] }
  have repT := exists_rep h h.continuous T.toLinearMap fun _ _ ↦ rfl
  have repS := exists_rep h.symm h.symm.continuous T.symm.toLinearMap fun _ _ ↦ rfl
  simp only [LinearEquiv.coe_toLinearMap] at repT repS
  choose G d hGd using repS
  let L : ℕ → ℕ → Set (StoneCech X) := fun n m ↦ Set.accumulate (K n) m
  have hL : ∀ n m, IsCompact (L n m) := fun n m ↦
    (finite_le_nat m).isCompact_biUnion fun j _ ↦ hK n j
  have hUL : ∀ n, ⋃ m, L n m = ⋃ m, K n m := fun n ↦ iUnion_accumulate
  let Q : ℕ → ℕ × ℕ × ℕ → Set (StoneCech Y) := fun n t ↦
    Prod.fst '' witness T (L n t.1) t.2.1 t.2.2
  let dec : ℕ → ℕ × ℕ × ℕ := fun k ↦ (k.unpair.1, k.unpair.2.unpair.1, k.unpair.2.unpair.2)
  refine ⟨fun n k ↦ Q n (dec k),
    fun n k ↦ (isCompact_witness T (hL _ _) _ _).image continuous_fst, Subset.antisymm ?_ ?_⟩
  · rintro _ ⟨y, rfl⟩
    refine mem_iInter.2 fun n ↦ mem_iUnion.2 ?_
    have hXL : ∀ x : X, ∃ j, stoneCechUnit x ∈ L n j := by
      intro x
      have : stoneCechUnit x ∈ ⋂ n, ⋃ m, K n m := hKr ▸ mem_range_self x
      exact mem_iUnion.1 ((hUL n).symm ▸ mem_iInter.1 this n)
    obtain ⟨m, r, l, x, a, hxa⟩ :=
      exists_witness T repT G d hGd (L n) monotone_accumulate hXL y
    refine ⟨Nat.pair m (Nat.pair r l), ?_⟩
    have hdec : dec (Nat.pair m (Nat.pair r l)) = (m, r, l) := by
      simp only [dec, Nat.unpair_pair]
    change stoneCechUnit y ∈ Q n (dec (Nat.pair m (Nat.pair r l)))
    rw [hdec]
    exact ⟨_, hxa, rfl⟩
  · intro p hp
    refine mem_range_of_witness T G d hGd L (fun q hq ↦ ?_) p fun n ↦ ?_
    · rw [hKr]
      exact mem_iInter.2 fun n ↦ hUL n ▸ mem_iUnion.2 (hq n)
    · obtain ⟨k, ⟨q, x, a⟩, ht, hq⟩ := mem_iUnion.1 (mem_iInter.1 hp n)
      obtain rfl : q = p := hq
      exact ⟨_, _, _, x, a, ht⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp2771
