/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Analysis.InnerProductSpace.Adjoint
public import Mathlib.Topology.MetricSpace.Sequences
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.AffineRotations`

Consolidated from 6 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AffineRotations/Balls.lean
section _Consolidated_001

/-!
# Orthogonal finite-dimensional word balls

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function
open scoped RealInnerProductSpace
namespace TopologyByExample.OpenProblems.Solutions.AffineRotations
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [hComplete : CompleteSpace H]

omit hComplete in
private theorem exists_unit_orthogonal (hi : ¬ FiniteDimensional ℝ H) (S : Finset H) :
    ∃ x : H, ‖x‖ = 1 ∧ ∀ s ∈ S, ⟪s,x⟫ = 0 := by
  let E := Submodule.span ℝ (S : Set H)
  have : FiniteDimensional ℝ E := inferInstance
  have hn : E ≠ ⊤ := by
    intro h
    rw [h] at this
    exact hi (FiniteDimensional.of_injective
      (Submodule.topEquiv (R := ℝ) (M := H)).symm.toLinearMap
      (Submodule.topEquiv (R := ℝ) (M := H)).symm.injective)
  obtain ⟨w,hw,hnw⟩ := Eᗮ.ne_bot_iff.mp (mt E.orthogonal_eq_bot_iff.mp hn)
  refine ⟨‖w‖⁻¹ • w, norm_smul_inv_norm (𝕜 := ℝ) hnw, ?_⟩
  intro s hs
  exact (Eᗮ.smul_mem _ hw) s (Submodule.subset_span hs)

/-- Simultaneously orthogonal finite operator orbits on a Hilbert space. -/
theorem exists_orthogonal_images (hi : ¬ FiniteDimensional ℝ H) (W : Finset (H →L[ℝ] H))
    (V : Finset H) : ∃ f : ℕ → H,
    (∀ n, ‖f n‖ = 1 ∧ ∀ T ∈ W, ∀ v ∈ V, ⟪v, T (f n)⟫ = 0) ∧
    ∀ m n, m < n → ∀ T ∈ W, ∀ U ∈ W, ⟪T (f m), U (f n)⟫ = 0 := by
  classical
  apply exists_seq_of_forall_finset_exists
    (fun x : H => ‖x‖ = 1 ∧ ∀ T ∈ W, ∀ v ∈ V, ⟪v, T x⟫ = 0)
    (fun x y : H => ∀ T ∈ W, ∀ U ∈ W, ⟪T x, U y⟫ = 0)
  intro s _
  let E := V ∪ W.biUnion (fun T => s.image T)
  let D := W.biUnion (fun T => E.image (T.adjoint))
  obtain ⟨x,hx,ho⟩ := exists_unit_orthogonal hi D
  have h (v : H) (hv : v ∈ E) (T : H →L[ℝ] H) (hT : T ∈ W) : ⟪v, T x⟫ = 0 := by
    rw [← T.adjoint_inner_left]
    exact ho _ (Finset.mem_biUnion.mpr ⟨T,hT,Finset.mem_image_of_mem _ hv⟩)
  refine ⟨x, ⟨hx,fun T hT v hv => h v (Finset.mem_union_left _ hv) T hT⟩, ?_⟩
  intro z hz T hT U hU
  exact h _ (Finset.mem_union_right _ (Finset.mem_biUnion.mpr
    ⟨T,hT,Finset.mem_image_of_mem _ hz⟩)) U hU

omit hComplete
attribute [local instance] Classical.propDecidable

/-- Operator words of length at most a given radius, including the empty word. -/
noncomputable def words (A : Finset (H →L[ℝ] H)) : ℕ → Finset (H →L[ℝ] H) := by
  classical
  exact Nat.rec {1} fun _ W => W ∪ A.biUnion (fun T => W.image (T * ·))

lemma words_mono (A : Finset (H →L[ℝ] H)) : Monotone (words A) := by
  apply monotone_nat_of_le_succ
  intro n
  exact Finset.subset_union_left
lemma one_mem_words (A : Finset (H →L[ℝ] H)) (n : ℕ) : 1 ∈ words A n :=
  words_mono A (Nat.zero_le n) (Finset.mem_singleton_self _)
lemma mul_mem_words {A : Finset (H →L[ℝ] H)} {T U : H →L[ℝ] H} {n : ℕ}
    (ht : T ∈ A) (hu : U ∈ words A n) : T*U ∈ words A (n+1) := by
  classical
  exact Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨T,ht,Finset.mem_image_of_mem _ hu⟩)

/-- The radius-`r` word ball is the span of the orbit of a single vector under short words. -/
noncomputable def ball (A : Finset (H →L[ℝ] H)) (v : H) (r : ℕ) : Submodule ℝ H := by
  classical
  exact Submodule.span ℝ ((words A r).image (fun T => T v) : Set H)
noncomputable instance ball_finite (A : Finset (H →L[ℝ] H)) (v : H) (r : ℕ) :
    FiniteDimensional ℝ (ball A v r) := by unfold ball; infer_instance
lemma mem_ball_self (A : Finset (H →L[ℝ] H)) (v : H) (r : ℕ) : v ∈ ball A v r := by
  apply Submodule.subset_span
  exact Finset.mem_image.mpr ⟨1,one_mem_words A r,rfl⟩
lemma ball_mono (A : Finset (H →L[ℝ] H)) (v : H) : Monotone (ball A v) := by
  intro r s hrs
  apply Submodule.span_mono
  exact Finset.image_subset_image (words_mono A hrs)
lemma mapsTo_ball {A : Finset (H →L[ℝ] H)} {T : H →L[ℝ] H} (ht : T ∈ A) (v : H) (r : ℕ) :
    ball A v r ≤ (ball A v (r+1)).comap T.toLinearMap := by
  apply Submodule.span_le.mpr
  intro u hu
  obtain ⟨W,hw,rfl⟩ := Finset.mem_image.mp hu
  exact Submodule.subset_span (s := ((words A (r+1)).image (fun t => t v) : Set H))
    (Finset.mem_image.mpr ⟨T*W,mul_mem_words ht hw,rfl⟩)
lemma finrank_ball_le (A : Finset (H →L[ℝ] H)) (v : H) (r : ℕ) :
    Module.finrank ℝ (ball A v r) ≤ (words A r).card := by
  classical
  exact (finrank_span_finset_le_card _).trans Finset.card_image_le

private lemma orth_ball_of {A : Finset (H →L[ℝ] H)} {v x : H} {r : ℕ}
    (h : ∀ T ∈ words A r, ⟪x, T v⟫ = 0) : x ∈ (ball A v r)ᗮ := by
  have hle : ball A v r ≤ (ℝ ∙ x)ᗮ := by
    apply Submodule.span_le.mpr
    rintro y hy
    obtain ⟨T,hT,rfl⟩ := Finset.mem_image.mp hy
    exact Submodule.mem_orthogonal_singleton_iff_inner_right.mpr (h T hT)
  exact ((Submodule.orthogonal_gc ℝ H) (ℝ ∙ x) (ball A v r)).mp hle
    (Submodule.mem_span_singleton_self x)

include hComplete in
theorem exists_balls (hi : ¬ FiniteDimensional ℝ H) (A : Finset (H →L[ℝ] H))
    (V : Finset H) (N : ℕ) : ∃ f : ℕ → H,
    (∀ n, ‖f n‖ = 1 ∧ ∀ v ∈ V, v ∈ (ball A (f n) N)ᗮ) ∧
    ∀ m n, m < n → ball A (f m) N ≤ (ball A (f n) N)ᗮ := by
  obtain ⟨f,hf,hcross⟩ := exists_orthogonal_images hi (words A N) V
  refine ⟨f,fun n => ⟨(hf n).1,fun v hv => orth_ball_of (fun T hT => (hf n).2 T hT v hv)⟩, ?_⟩
  intro m n hmn
  apply Submodule.span_le.mpr
  intro y hy
  obtain ⟨T,hT,rfl⟩ := Finset.mem_image.mp hy
  exact orth_ball_of (hcross m n hmn T hT)

end TopologyByExample.OpenProblems.Solutions.AffineRotations

end
end _Consolidated_001

-- Source: AffineRotations/Cayley.lean
section _Consolidated_002

/-!
# Uniform commutator and displacement bounds for the Cayley transform

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open scoped RealInnerProductSpace
namespace TopologyByExample.OpenProblems.Solutions.AffineRotations
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H] [Nontrivial H]

/-- A small real skew-adjoint operator gives an exactly isometric unit. The estimates
are uniform in the ambient Hilbert space and the finite set of test operators. -/
theorem exists_cayley (T : H →L[ℝ] H) (hs : T.adjoint = -T) (ht : ‖T‖ < 1) :
    ∃ U : (H →L[ℝ] H)ˣ, ‖U.val‖ ≤ 1 ∧ ‖U.inv‖ ≤ 1 ∧ ‖T‖ ≤ ‖U.val - 1‖ ∧
      (∀ x, T x = 0 → U.val x = x) ∧
      ∀ A : H →L[ℝ] H, ‖A * U.val - U.val * A‖ ≤ 2 * ‖A * T - T * A‖ := by
  let M := Units.oneSub T ht
  let P := Units.oneSub (-T) (by simpa only [norm_neg] using ht)
  let U := P * M⁻¹
  have hm : M.val = 1 - T := rfl
  have hp : P.val = 1 + T := by change 1 - -T = _; abel
  have hu : U.val * M.val = P.val := by simp only [Units.val_mul, Units.inv_mul_cancel_right, U]
  have hmi (x : H) : M.val (M.inv x) = x := by
    exact DFunLike.congr_fun M.val_inv x
  have ho (x : H) : ⟪x,T x⟫ = 0 := by
    have e := T.adjoint_inner_left x x
    rw [hs, neg_apply, inner_neg_left, real_inner_comm (T x) x] at e
    rw [real_inner_comm]
    linarith
  have he (x : H) : ‖P.val x‖ = ‖M.val x‖ := by
    rw [hp,hm]
    change ‖x + T x‖ = ‖x - T x‖
    nlinarith [norm_add_sq_real x (T x), norm_sub_sq_real x (T x),ho x,
      norm_nonneg (x + T x),norm_nonneg (x - T x)]
  have hi (x : H) : ‖U.val x‖ = ‖x‖ := by
    change ‖P.val (M.inv x)‖ = _
    rw [he,hmi]
  have hun : ‖U.val‖ ≤ 1 := ContinuousLinearMap.opNorm_le_bound _ zero_le_one
    (fun x => by simp only [hi, one_mul, Std.le_refl])
  have hmin : ‖M.inv‖ ≤ 1 := by
    apply ContinuousLinearMap.opNorm_le_bound _ zero_le_one
    intro x
    rw [one_mul, ← hmi x, hm]
    change ‖M.inv (M.inv x - T (M.inv x))‖ ≤ _
    rw [show M.inv (M.inv x - T (M.inv x)) = M.inv x by
      change M.inv (M.val (M.inv x)) = _; rw [hmi]]
    change ‖M.inv x‖ ≤ ‖M.inv x - T (M.inv x)‖
    nlinarith [norm_sub_sq_real (M.inv x) (T (M.inv x)), ho (M.inv x), sq_nonneg ‖T (M.inv x)‖,
      norm_nonneg (M.inv x - T (M.inv x)), norm_nonneg (M.inv x)]
  refine ⟨U,hun,?_,?_,?_,?_⟩
  · apply ContinuousLinearMap.opNorm_le_bound _ zero_le_one
    intro x
    rw [one_mul, ← hi (U.inv x)]
    exact congrArg norm (DFunLike.congr_fun U.val_inv x) |>.le
  · have e : (U.val - 1) * M.val = T + T := by rw [sub_mul,hu,hp,one_mul,hm]; abel
    have hn := norm_mul_le (U.val - 1) M.val
    rw [e, ← two_smul ℝ, norm_smul] at hn
    have hmle : ‖M.val‖ ≤ 2 := by
      rw [hm]; exact (norm_sub_le ..).trans (by rw [norm_one]; linarith)
    have := mul_le_mul_of_nonneg_left hmle (norm_nonneg (U.val-1))
    norm_num at hn
    linarith
  · intro x hx
    have e := DFunLike.congr_fun hu x
    change U.val (M.val x) = P.val x at e
    simpa only [hm, sub_apply, one_apply_eq_self, hx, sub_zero, hp, add_apply, add_zero] using e
  · intro A
    have e : (A * U.val - U.val * A) * M.val = (1 + U.val) * (A * T - T * A) := by
      have e' : U.val * (1 - T) = 1 + T := by simpa only [← hm, ← hp] using hu
      calc
        _ = A * (U.val * M.val) - U.val * A * M.val := by noncomm_ring
        _ = A * (1 + T) - U.val * A * (1 - T) := by rw [hu,hp,hm]
        _ = (1 + U.val) * (A * T - T * A) + ((1 + T) - U.val * (1 - T)) * A := by noncomm_ring
        _ = _ := by rw [e']; simp only [sub_self, zero_mul, add_zero]
    have h : A * U.val - U.val * A = (1 + U.val) * (A * T - T * A) * M.inv := by
      rw [← e, mul_assoc, M.val_inv, mul_one]
    rw [h]
    calc
      _ ≤ ‖1 + U.val‖ * ‖A * T - T * A‖ * ‖M.inv‖ :=
        (norm_mul_le ..).trans (mul_le_mul_of_nonneg_right (norm_mul_le ..) (norm_nonneg _))
      _ ≤ 2 * ‖A * T - T * A‖ * 1 := by
        gcongr
        exact (norm_add_le ..).trans (by rw [norm_one]; linarith)
      _ = _ := mul_one _

end TopologyByExample.OpenProblems.Solutions.AffineRotations

end
end _Consolidated_002

-- Source: AffineRotations/Cutoff.lean
section _Consolidated_003

/-!
# Almost central averages of orthogonal projections

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function
open scoped RealInnerProductSpace
namespace TopologyByExample.OpenProblems.Solutions.AffineRotations

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [hComplete : CompleteSpace H]
variable (K : ℕ → Submodule ℝ H) [∀ r, FiniteDimensional ℝ (K r)]
omit hComplete
private noncomputable def off (A : H →L[ℝ] H) (r : ℕ) : H →L[ℝ] H :=
  (1 - (K r).starProjection) * A * (K r).starProjection

private lemma off_mem_next {A : H →L[ℝ] H} (hK : Monotone K)
    (hA : ∀ r, K r ≤ (K (r + 1)).comap A.toLinearMap) (r : ℕ) (x : H) :
    off K A r x ∈ K (r + 1) := by
  change A ((K r).starProjection x) - (K r).starProjection (A ((K r).starProjection x)) ∈ K _
  exact (K _).sub_mem (hA r ((K r).starProjection_apply_mem x))
    (hK (Nat.le_succ r) ((K r).starProjection_apply_mem _))
private lemma off_mem_orth (A : H →L[ℝ] H) (r : ℕ) (x : H) :
    off K A r x ∈ (K r)ᗮ := Submodule.sub_starProjection_mem_orthogonal _
private lemma off_norm_le (A : H →L[ℝ] H) (r : ℕ) : ‖off K A r‖ ≤ ‖A‖ := by
  have h : 1 - (K r).starProjection = (K r)ᗮ.starProjection := by
    apply sub_eq_iff_eq_add.mpr
    rw [add_comm]
    exact (K r).id_eq_sum_starProjection_self_orthogonalComplement
  rw [off,h]
  calc
    _ ≤ ‖(K r)ᗮ.starProjection‖ * ‖A‖ * ‖(K r).starProjection‖ :=
      (norm_mul_le ..).trans (mul_le_mul_of_nonneg_right (norm_mul_le ..) (norm_nonneg _))
    _ ≤ 1 * ‖A‖ * 1 := by
      gcongr
      exacts [(K r)ᗮ.starProjection_norm_le,(K r).starProjection_norm_le]
    _ = _ := by ring

private lemma off_sum_norm {A : H →L[ℝ] H} (hK : Monotone K)
    (hA : ∀ r, K r ≤ (K (r + 1)).comap A.toLinearMap) (N : ℕ) :
    ‖∑ r ∈ Finset.range N, off K A r‖ ≤ Real.sqrt N * ‖A‖ := by
  apply ContinuousLinearMap.opNorm_le_bound _ (by positivity)
  intro x
  change ‖(∑ r ∈ Finset.range N, off K A r) x‖ ≤ _
  rw [sum_apply]
  have horth {i j : ℕ} (hij : i < j) :
      ⟪off K A i x, off K A j x⟫ = 0 :=
    off_mem_orth K A j x _ (hK (by omega : i+1 ≤ j) (off_mem_next K hK hA i x))
  have he (i j : ℕ) (hne : i ≠ j) : ⟪off K A i x, off K A j x⟫ = 0 := by
    rcases lt_or_gt_of_ne hne with hij|hji
    · exact horth hij
    · rw [real_inner_comm]; exact horth hji
  have hsq : ‖∑ r ∈ Finset.range N, off K A r x‖^2 =
      ∑ r ∈ Finset.range N, ‖off K A r x‖^2 := by
    rw [← real_inner_self_eq_norm_sq, sum_inner]
    apply Finset.sum_congr rfl
    intro i hi
    rw [inner_sum, Finset.sum_eq_single_of_mem i hi (fun j _ h => he i j h.symm),
      real_inner_self_eq_norm_sq]
  have hbound : _ ≤ ∑ _r ∈ Finset.range N, (‖A‖*‖x‖)^2 :=
    Finset.sum_le_sum fun r _ => pow_le_pow_left₀ (norm_nonneg _) ((off K A r).le_opNorm x |>.trans
      (mul_le_mul_of_nonneg_right (off_norm_le K A r) (norm_nonneg _))) 2
  simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul] at hbound
  rw [← hsq] at hbound
  have hs := Real.sq_sqrt (Nat.cast_nonneg N : 0 ≤ (N : ℝ))
  apply le_of_sq_le_sq _ (by positivity)
  nlinarith only [hbound, congrArg (fun t : ℝ => t*(‖A‖*‖x‖)^2) hs]

/-- The arithmetic mean of the first `N` projections in an increasing finite-dimensional flag. -/
noncomputable def cutoff (N : ℕ) : H →L[ℝ] H :=
  (N : ℝ)⁻¹ • ∑ r ∈ Finset.range N, (K r).starProjection

lemma cutoff_mem (hK : Monotone K) (N : ℕ) (x : H) : cutoff K N x ∈ K N := by
  change (N : ℝ)⁻¹ • (∑ r ∈ Finset.range N, (K r).starProjection) x ∈ K N
  rw [sum_apply]
  apply (K N).smul_mem
  exact (K N).sum_mem fun r hr => hK (Finset.mem_range.mp hr).le ((K r).starProjection_apply_mem _)

lemma cutoff_fixed (hK : Monotone K) {N : ℕ} (hN : 0 < N) {v : H} (hv : v ∈ K 0) :
    cutoff K N v = v := by
  change (N : ℝ)⁻¹ • (∑ r ∈ Finset.range N, (K r).starProjection) v = v
  rw [sum_apply]
  have hh (r : ℕ) : (K r).starProjection v = v :=
    (K r).starProjection_eq_self_iff.mpr (hK (Nat.zero_le _) hv)
  simp only [hh, Finset.sum_const, Finset.card_range, ← Nat.cast_smul_eq_nsmul ℝ, smul_smul, ne_eq,
      Nat.cast_eq_zero, Nat.ne_of_gt hN, not_false_eq_true, inv_mul_cancel₀, one_smul]

lemma norm_cutoff_le (N : ℕ) : ‖cutoff K N‖ ≤ 1 := by
  rcases N.eq_zero_or_pos with rfl|hN
  · simp only [cutoff, CharP.cast_eq_zero, inv_zero, Finset.range_zero, Finset.sum_empty,
      smul_zero, norm_zero, zero_le_one]
  rw [cutoff, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
  calc
    _ ≤ (N : ℝ)⁻¹ * ∑ _r ∈ Finset.range N, (1 : ℝ) := by
      gcongr
      exact (norm_sum_le ..).trans (Finset.sum_le_sum (fun r _ => (K r).starProjection_norm_le))
    _ = _ := by simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one, ne_eq,
        Nat.cast_eq_zero, Nat.ne_of_gt hN, not_false_eq_true, inv_mul_cancel₀]

include hComplete in
lemma cutoff_selfAdjoint (N : ℕ) : IsSelfAdjoint (cutoff K N) := by
  rw [cutoff]
  apply IsSelfAdjoint.smul (IsSelfAdjoint.all _)
  change star (∑ r ∈ Finset.range N, (K r).starProjection) = _
  simp only [star_sum, (isSelfAdjoint_starProjection _).star_eq]

include hComplete in
lemma cutoff_commutes_approx {A : H →L[ℝ] H} (hK : Monotone K)
    (hA : ∀ r, K r ≤ (K (r + 1)).comap A.toLinearMap)
    (hAt : ∀ r, K r ≤ (K (r + 1)).comap A.adjoint.toLinearMap) (N : ℕ) :
    ‖A * cutoff K N - cutoff K N * A‖ ≤ (N : ℝ)⁻¹ * (2 * Real.sqrt N * ‖A‖) := by
  have he (r : ℕ) : A * (K r).starProjection - (K r).starProjection * A =
      off K A r - star (off K (star A) r) := by
    simp only [off, star_mul, star_sub, star_one, star_star,
      (isSelfAdjoint_starProjection _).star_eq]
    noncomm_ring
  have he' : A * cutoff K N - cutoff K N * A =
      (N : ℝ)⁻¹ • ((∑ r ∈ Finset.range N, off K A r) -
        star (∑ r ∈ Finset.range N, off K (star A) r)) := by
    simp only [cutoff, mul_smul_comm, smul_mul_assoc, ← smul_sub, Finset.mul_sum,
      Finset.sum_mul, ← Finset.sum_sub_distrib, he, star_sum]
  rw [he', norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
  gcongr
  apply (norm_sub_le ..).trans
  change ‖_‖ + ‖ContinuousLinearMap.adjoint (∑ r ∈ Finset.range N, off K (star A) r)‖ ≤ _
  rw [ContinuousLinearMap.adjoint.norm_map]
  have h1 := off_sum_norm K hK hA N
  have h2 := off_sum_norm K hK hAt N
  change ‖∑ r ∈ Finset.range N, off K (star A) r‖ ≤ _ at h2
  rw [show ‖A.adjoint‖ = ‖A‖ from ContinuousLinearMap.adjoint.norm_map _] at h2
  linarith

end TopologyByExample.OpenProblems.Solutions.AffineRotations

end
end _Consolidated_003

-- Source: AffineRotations/Match.lean
section _Consolidated_004

/-!
# Matching finite-dimensional compressions

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Filter Topology
namespace TopologyByExample.OpenProblems.Solutions.AffineRotations

/-- The standard real Euclidean space of a specified finite dimension. -/
abbrev Model (d : ℕ) := EuclideanSpace ℝ (Fin d)
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]
/-- Compression of an operator to an isometrically embedded Euclidean space. -/
noncomputable def compress {d : ℕ} (u : Model d →ₗᵢ[ℝ] H) (A : H →L[ℝ] H) :
    Model d →L[ℝ] Model d :=
  u.toContinuousLinearMap.adjoint ∘L A ∘L u.toContinuousLinearMap

lemma norm_compress_le {d : ℕ} (u : Model d →ₗᵢ[ℝ] H) (A : H →L[ℝ] H) :
    ‖compress u A‖ ≤ ‖A‖ := by
  apply (ContinuousLinearMap.opNorm_comp_le ..).trans
  rw [ContinuousLinearMap.adjoint.norm_map]
  calc
    _ ≤ ‖u.toContinuousLinearMap‖ * (‖A‖ * ‖u.toContinuousLinearMap‖) :=
      mul_le_mul_of_nonneg_left (ContinuousLinearMap.opNorm_comp_le ..) (norm_nonneg _)
    _ ≤ 1 * (‖A‖ * 1) := by gcongr <;> exact u.norm_toContinuousLinearMap_le
    _ = _ := by ring

/-- Two bounded tuples of compressed operators on an infinite family of subspaces of uniformly
bounded finite dimension can be made arbitrarily close in orthonormal coordinates. -/
theorem exists_match {ι : Type*} [Finite ι] (K : ℕ → Submodule ℝ H)
    [∀ n, FiniteDimensional ℝ (K n)] (dmax : ℕ) (hd : ∀ n, Module.finrank ℝ (K n) ≤ dmax)
    (A : ℕ → ι → H →L[ℝ] H) (C : ℝ) (hC : 0 ≤ C) (hA : ∀ n i, ‖A n i‖ ≤ C)
    {δ : ℝ} (hδ : 0 < δ) : ∃ (m n d : ℕ) (p q : Model d →ₗᵢ[ℝ] H),
      m ≠ n ∧ p.toLinearMap.range = K m ∧ q.toLinearMap.range = K n ∧
      ∀ i, ‖compress p (A m i) - compress q (A n i)‖ < δ := by
  classical
  let := Fintype.ofFinite ι
  let rank (n : ℕ) : Fin (dmax+1) := ⟨Module.finrank ℝ (K n), by simpa using hd n⟩
  obtain ⟨d,hinf⟩ := Finite.exists_infinite_fiber rank
  let f : ℕ ↪ (rank ⁻¹' {d}) := Infinite.natEmbedding _
  let n (k : ℕ) := (f k).val
  have he (k : ℕ) : Module.finrank ℝ (K (n k)) = d.val := congrArg Fin.val (f k).prop
  let b (k : ℕ) := ((stdOrthonormalBasis ℝ (K (n k))).reindex (finCongr (he k))).repr.symm
  let u (k : ℕ) : Model d.val →ₗᵢ[ℝ] H := (K (n k)).subtypeₗᵢ.comp (b k).toLinearIsometry
  have hu (k : ℕ) : (u k).toLinearMap.range = K (n k) := by
    ext v
    exact ⟨fun ⟨w,hw⟩ => hw ▸ (b k w).prop,
      fun hv => ⟨(b k).symm ⟨v,hv⟩, by change ((b k ((b k).symm ⟨v,hv⟩) : K _) : H) = v; simp⟩⟩
  let v (k : ℕ) (i : ι) := compress (u k) (A (n k) i)
  have hv : ∀ k, v k ∈ Metric.closedBall 0 C := by
    intro k
    rw [Metric.mem_closedBall,dist_zero_right,pi_norm_le_iff_of_nonneg hC]
    exact fun i => (norm_compress_le ..).trans (hA _ i)
  obtain ⟨z,_,φ,hφ,ht⟩ := (isCompact_closedBall _ _).tendsto_subseq hv
  obtain ⟨a,ha⟩ := Metric.cauchySeq_iff.mp ht.cauchySeq δ hδ
  obtain h := ha a le_rfl (a+1) (Nat.le_succ _)
  rw [dist_eq_norm] at h
  refine ⟨n (φ a), n (φ (a+1)), d.val, u _, u _, ?_,hu _,hu _,
    fun i => (norm_le_pi_norm _ i).trans_lt h⟩
  exact fun heq => (hφ (Nat.lt_succ_self a)).ne (f.injective (Subtype.ext heq))

end TopologyByExample.OpenProblems.Solutions.AffineRotations

end
end _Consolidated_004

-- Source: AffineRotations/Pair.lean
section _Consolidated_005

/-!
# Skew-adjoint operators from two matched compressions

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open ContinuousLinearMap
open scoped InnerProduct RealInnerProductSpace
namespace TopologyByExample.OpenProblems.Solutions.AffineRotations
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H] {d : ℕ}


/-- A self-adjoint finite-rank contraction supported in the range of u. -/
structure Cut (u : Model d →ₗᵢ[ℝ] H) where
  /-- The contraction on the ambient Hilbert space. -/
  op : H →L[ℝ] H
  /-- The contraction is self-adjoint. -/
  sa : op.adjoint = op
  /-- The range of the contraction is contained in the coordinate subspace. -/
  range_le : op.range ≤ u.toLinearMap.range
  /-- The operator norm is at most one. -/
  norm_le : ‖op‖ ≤ 1

namespace Cut
variable {u : Model d →ₗᵢ[ℝ] H} (C : Cut u)
/-- The supported contraction applied to the coordinate embedding. -/
noncomputable abbrev lift : Model d →L[ℝ] H := C.op ∘L u.toContinuousLinearMap

lemma coisometry_on_range {x : H} (hx : x ∈ u.toLinearMap.range) :
    u (u.toContinuousLinearMap.adjoint x) = x := by
  obtain ⟨w, rfl⟩ := hx
  exact congrArg u (DFunLike.congr_fun u.adjoint_comp_self w)

lemma left_proj : (u.toContinuousLinearMap ∘L u.toContinuousLinearMap.adjoint) ∘L C.op = C.op := by
  ext x
  exact coisometry_on_range (C.range_le ⟨x,rfl⟩)

lemma right_proj : C.op ∘L (u.toContinuousLinearMap ∘L u.toContinuousLinearMap.adjoint) = C.op := by
  simpa only [adjoint_comp, C.sa,
      adjoint_adjoint] using congrArg ContinuousLinearMap.adjoint C.left_proj

lemma lift_bound : ‖C.lift‖ ≤ 1 := by
  simpa using (opNorm_comp_le C.op u.toContinuousLinearMap).trans <|
    mul_le_mul C.norm_le u.norm_toContinuousLinearMap_le (norm_nonneg _) zero_le_one

lemma intertwine (A : H →L[ℝ] H) :
    ‖A ∘L C.lift - C.lift ∘L compress u A‖ ≤ ‖A * C.op - C.op * A‖ := by
  have h (x : H) : C.op (u (u.toContinuousLinearMap.adjoint x)) = C.op x :=
    DFunLike.congr_fun C.right_proj x
  have e : A ∘L C.lift - C.lift ∘L compress u A =
      (A * C.op - C.op * A) ∘L u.toContinuousLinearMap := by
    ext x
    change A (C.op (u x)) - C.op (u (u.toContinuousLinearMap.adjoint (A (u x)))) = _
    rw [h]; rfl
  rw [e]
  exact (opNorm_comp_le ..).trans (by
    simpa using mul_le_mul_of_nonneg_left u.norm_toContinuousLinearMap_le
      (norm_nonneg (A * C.op - C.op * A)))

lemma intertwine_adj (A : H →L[ℝ] H) :
    ‖C.lift.adjoint ∘L A - compress u A ∘L C.lift.adjoint‖ ≤
      ‖A.adjoint * C.op - C.op * A.adjoint‖ := by
  have e := C.intertwine A.adjoint
  have he := ContinuousLinearMap.adjoint.norm_map
    (A.adjoint ∘L C.lift - C.lift ∘L compress u A.adjoint)
  simpa only [map_sub, adjoint_comp, adjoint_adjoint, compress, comp_assoc] using he.le.trans e

lemma lift_kernel {x : H} (hx : x ∈ u.toLinearMap.rangeᗮ) : C.lift.adjoint x = 0 := by
  change x ∈ C.lift.adjoint.ker
  rw [← C.lift.orthogonal_range]
  exact Submodule.orthogonal_le (show C.lift.range ≤ u.toLinearMap.range from
    (LinearMap.range_comp_le_range ..).trans C.range_le) hx
end Cut

variable {u v : Model d →ₗᵢ[ℝ] H} (P : Cut u) (Q : Cut v)
/-- A finite-rank map transferring the supported contractions between their common coordinates. -/
noncomputable abbrev transport : H →L[ℝ] H := Q.lift ∘L P.lift.adjoint

lemma norm_transport : ‖transport P Q‖ ≤ 1 := by
  apply (opNorm_comp_le ..).trans
  rw [ContinuousLinearMap.adjoint.norm_map]
  simpa only [mul_one] using mul_le_mul Q.lift_bound P.lift_bound (norm_nonneg _) zero_le_one

lemma transport_commutator (A : H →L[ℝ] H) :
    ‖A * transport P Q - transport P Q * A‖ ≤ ‖A * Q.op - Q.op * A‖ +
      ‖compress v A - compress u A‖ + ‖A.adjoint * P.op - P.op * A.adjoint‖ := by
  let Aq := compress v A
  let Ap := compress u A
  let Ql := Q.lift
  let Pr := P.lift.adjoint
  have hP : ‖Pr‖ ≤ 1 := by
    rw [show Pr = P.lift.adjoint by rfl, adjoint.norm_map]
    exact P.lift_bound
  have e : A * transport P Q - transport P Q * A =
      (A ∘L Ql - Ql ∘L Aq) ∘L Pr + (Ql ∘L (Aq-Ap)) ∘L Pr -
        Ql ∘L (Pr ∘L A - Ap ∘L Pr) := by
    ext x
    simp only [transport, adjoint_comp, sub_apply, mul_apply_eq_comp, comp_apply,
        LinearIsometry.coe_toContinuousLinearMap, sub_comp, comp_sub, sub_add_sub_cancel,
        sub_sub_sub_cancel_right, Ql, Aq, Pr, Ap]
  rw [e]
  have rightBound (B : Model d →L[ℝ] H) : ‖B ∘L Pr‖ ≤ ‖B‖ := (opNorm_comp_le ..).trans
    (by simpa only [mul_one] using mul_le_mul_of_nonneg_left hP (norm_nonneg B))
  have leftBound (B : Model d →L[ℝ] Model d) :
      ‖Ql ∘L B‖ ≤ ‖B‖ := (opNorm_comp_le ..).trans
        (by simpa only [one_mul] using mul_le_mul_of_nonneg_right Q.lift_bound (norm_nonneg B))
  exact (norm_sub_le ..).trans <| add_le_add
    ((norm_add_le ..).trans <| add_le_add ((rightBound _).trans (Q.intertwine A))
      ((rightBound _).trans (leftBound _)))
    ((opNorm_comp_le _ _).trans ((mul_le_mul_of_nonneg_right Q.lift_bound
      (norm_nonneg (Pr ∘L A - Ap ∘L Pr))).trans (by rw [one_mul]; exact P.intertwine_adj A)))


lemma transport_adjoint : (transport P Q).adjoint = transport Q P := by simp only [transport,
    adjoint_comp, adjoint_adjoint]

/-- The difference of the two opposite transfers, giving a skew-adjoint operator. -/
noncomputable abbrev skewPair : H →L[ℝ] H := transport P Q - transport Q P

lemma skewPair_adjoint : (skewPair P Q).adjoint = -skewPair P Q := by
  rw [skewPair, map_sub, transport_adjoint,transport_adjoint]; abel

lemma skewPair_kernel {x : H} (hp : x ∈ u.toLinearMap.rangeᗮ) (hq : x ∈ v.toLinearMap.rangeᗮ) :
    skewPair P Q x = 0 := by
  change Q.lift (P.lift.adjoint x) - P.lift (Q.lift.adjoint x) = 0
  rw [P.lift_kernel hp,Q.lift_kernel hq,map_zero,map_zero,sub_zero]

lemma skewPair_lower {x : H} (hx : ‖x‖ = 1) (hfix : P.op x = x)
    (ho : x ∈ v.toLinearMap.rangeᗮ) :
    1 - ‖compress u P.op - compress v Q.op‖ ≤ ‖skewPair P Q‖ := by
  have hr : x ∈ u.toLinearMap.range := P.range_le ⟨x,hfix⟩
  obtain ⟨w,hw⟩ := hr
  change u w = x at hw
  have h1 : ‖w‖ = 1 := by simpa only [← hw, u.norm_map] using hx
  have h2 : (compress u P.op) w = w := by
    change u.toContinuousLinearMap.adjoint (P.op (u w)) = w
    rw [hw,hfix,← hw]; exact DFunLike.congr_fun u.adjoint_comp_self w
  have h3 : P.lift.adjoint x = w := by
    change (P.op ∘L u.toContinuousLinearMap).adjoint x = w
    rw [adjoint_comp]; change u.toContinuousLinearMap.adjoint (P.op.adjoint x) = _
    rw [P.sa,hfix,← hw]; exact DFunLike.congr_fun u.adjoint_comp_self w
  have h4 : skewPair P Q x = v ((compress v Q.op) w) := by
    change Q.op (v (P.lift.adjoint x)) - P.op (u (Q.lift.adjoint x)) = _
    rw [h3,Q.lift_kernel ho,map_zero,map_zero,sub_zero]
    exact (Cut.coisometry_on_range (Q.range_le ⟨v w,rfl⟩)).symm
  have h := (compress u P.op - compress v Q.op).le_opNorm w
  rw [sub_apply,h2,h1,mul_one] at h
  have hb := (skewPair P Q).le_opNorm x
  rw [h4,v.norm_map,hx,mul_one] at hb
  linarith [norm_sub_norm_le w ((compress v Q.op) w)]


lemma skewPair_norm_le : ‖skewPair P Q‖ ≤ 2 := by
  exact (norm_sub_le ..).trans (by linarith [norm_transport P Q,norm_transport Q P])

lemma skewPair_commutator (A : H →L[ℝ] H) (δ : ℝ)
    (hp : ‖A * P.op - P.op * A‖ ≤ δ) (hq : ‖A * Q.op - Q.op * A‖ ≤ δ)
    (hpa : ‖A.adjoint * P.op - P.op * A.adjoint‖ ≤ δ)
    (hqa : ‖A.adjoint * Q.op - Q.op * A.adjoint‖ ≤ δ)
    (hm : ‖compress u A - compress v A‖ ≤ δ) :
    ‖A * skewPair P Q - skewPair P Q * A‖ ≤ 6 * δ := by
  have e : A * skewPair P Q - skewPair P Q * A =
      (A * transport P Q - transport P Q * A) - (A * transport Q P - transport Q P * A) := by
    unfold skewPair; noncomm_ring
  rw [e]
  have ht := transport_commutator P Q A
  rw [norm_sub_rev (compress v A)] at ht
  exact (norm_sub_le ..).trans (by linarith [ht, transport_commutator Q P A])

end TopologyByExample.OpenProblems.Solutions.AffineRotations

end
end _Consolidated_005

-- Source: AffineRotations/Rotation.lean
section _Consolidated_006

/-!
# Simultaneous almost commutation by isometries on an infinite real Hilbert space

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set ContinuousLinearMap
open scoped InnerProduct
namespace TopologyByExample.OpenProblems.Solutions.AffineRotations
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H] [Nontrivial H]

private lemma large_radius {C δ : ℝ} (hC : 0 ≤ C) (hδ : 0 < δ) :
    ∃ N : ℕ, 0 < N ∧ (N : ℝ)⁻¹ * (2 * Real.sqrt N * C) ≤ δ := by
  obtain ⟨m,hm⟩ := exists_nat_gt (2*C/δ + 1)
  have hp : 0 < (m : ℝ) := by linarith [div_nonneg (by positivity : 0 ≤ 2*C) hδ.le]
  refine ⟨m^2, pow_pos (by exact_mod_cast hp) _, ?_⟩
  rw [Nat.cast_pow,Real.sqrt_sq hp.le]
  have hh : 2*C ≤ (m : ℝ) * δ := (div_le_iff₀ hδ).mp (by linarith)
  field_simp
  nlinarith [mul_le_mul_of_nonneg_left hh hp.le]

/-- Finite sets of operators on an infinite-dimensional real Hilbert space admit
uniformly nontrivial, almost central isometries which fix a prescribed finite set. -/
theorem rotation (hd : ¬ FiniteDimensional ℝ H) (F : Finset (H →L[ℝ] H)) (V : Finset H)
    {ε : ℝ} (hε : 0 < ε) : ∃ U : (H →L[ℝ] H)ˣ,
    ‖U.val‖ ≤ 1 ∧ ‖U.inv‖ ≤ 1 ∧ 1 / 8 ≤ ‖U.val - 1‖ ∧ (∀ x ∈ V, U.val x = x) ∧
    (∀ A ∈ F, ‖A * U.val - U.val * A‖ < ε) := by
  classical
  let δ := min (ε/8) (1/4)
  have hδ : 0 < δ := lt_min (by positivity) (by norm_num)
  have hδ1 : δ ≤ 1/4 := min_le_right ..
  have hδε : δ ≤ ε/8 := min_le_left ..
  let G := F ∪ F.image ContinuousLinearMap.adjoint
  have inc {A} (ha : A ∈ F) : A ∈ G := Finset.mem_union_left _ ha
  have cl {A} (h : A ∈ G) : A.adjoint ∈ G := by
    rcases Finset.mem_union.mp h with h|h
    · exact Finset.mem_union_right _ (Finset.mem_image_of_mem _ h)
    · obtain ⟨B,hB,rfl⟩ := Finset.mem_image.mp h
      simpa only [adjoint_adjoint] using inc hB
  let C : ℝ := 1 + ∑ A ∈ G, ‖A‖
  have hC1 : 1 ≤ C := by
    dsimp only [C]
    exact le_add_of_nonneg_right (Finset.sum_nonneg fun _ _ => norm_nonneg _)
  have hbound (A) (hA : A ∈ G) : ‖A‖ ≤ C := by
    have h := Finset.single_le_sum (f := fun A : H →L[ℝ] H => ‖A‖)
      (fun B _ => norm_nonneg B) hA
    dsimp only [C]; linarith
  obtain ⟨N,hN,hr⟩ := large_radius (zero_le_one.trans hC1) hδ
  obtain ⟨f,hf,ho⟩ := exists_balls hd G V N
  let K n := ball G (f n)
  let D (n : ℕ) := cutoff (K n) N
  have hn (n : ℕ) : ‖D n‖ ≤ 1 := norm_cutoff_le ..
  have hcomm (n : ℕ) (A) (hA : A ∈ G) : ‖A * D n - D n * A‖ ≤ δ := by
    apply (cutoff_commutes_approx (K n) (ball_mono ..)
      (mapsTo_ball hA (f n)) (mapsTo_ball (cl hA) (f n)) N).trans
    exact le_trans (by gcongr; exact hbound A hA) hr
  let tup (n : ℕ) : Option G → (H →L[ℝ] H)
    | none => D n
    | some i => i.val
  obtain ⟨m,n,d,u,v,hmn,hu,hv,hm⟩ := exists_match (fun n => K n N) (words G N).card
    (fun n => finrank_ball_le ..) tup C (zero_le_one.trans hC1)
    (fun n i => by cases i with
                   | none => exact (hn n).trans hC1
                   | some i => exact hbound _ i.prop) hδ
  let mk {k} {w : Model d →ₗᵢ[ℝ] H} (hw : w.toLinearMap.range = K k N) : Cut w :=
    ⟨D k, (cutoff_selfAdjoint ..).star_eq, by
      rw [hw]; rintro y ⟨z,rfl⟩; exact cutoff_mem (K k) (ball_mono ..) _ _, hn k⟩
  let P := mk hu
  let Q := mk hv
  have hp : P.op = D m := rfl
  have hq : Q.op = D n := rfl
  have hxo : f m ∈ v.toLinearMap.rangeᗮ := by
    rw [hv]
    have e : K m N ≤ (K n N)ᗮ := by
      rcases lt_or_gt_of_ne hmn with h|h
      · exact ho _ _ h
      · exact ((Submodule.orthogonal_gc ℝ H) (K n N) (K m N)).mpr (ho _ _ h)
    exact e (mem_ball_self G (f m) N)
  have hlo : 1 - ‖compress u P.op - compress v Q.op‖ ≤ ‖skewPair P Q‖ :=
    skewPair_lower P Q (hf m).1 (cutoff_fixed (K m) (ball_mono G (f m)) hN
      (mem_ball_self G (f m) 0)) hxo
  have hcut : ‖compress u P.op - compress v Q.op‖ < δ := hm none
  let T := (1/4 : ℝ) • skewPair P Q
  have hnorm : ‖T‖ = 1/4 * ‖skewPair P Q‖ := by
    rw [show T = (1/4 : ℝ) • skewPair P Q by rfl, norm_smul]
    norm_num
  have ht : ‖T‖ < 1 := by rw [hnorm]; linarith [skewPair_norm_le P Q]
  have hs : T.adjoint = -T := by
    change ContinuousLinearMap.adjoint ((1/4 : ℝ) • skewPair P Q) = _
    calc
      _ = (1/4 : ℝ) • (skewPair P Q).adjoint := by
        simp only [map_smulₛₗ, starRingEnd_apply, star_trivial]
      _ = _ := by rw [skewPair_adjoint, smul_neg]
  obtain ⟨U,hU,hI,hT,hfix,hc⟩ := exists_cayley T hs ht
  refine ⟨U,hU,hI,by linarith [hnorm],fun x hx => hfix _ ?_,?_⟩
  · change (1/4 : ℝ) • (skewPair P Q x) = 0
    rw [skewPair_kernel P Q (hu ▸ (hf m).2 x hx) (hv ▸ (hf n).2 x hx),smul_zero]
  · intro A hA
    have hh := skewPair_commutator P Q A δ (hcomm m _ (inc hA)) (hcomm n _ (inc hA))
      (hcomm m _ (cl (inc hA))) (hcomm n _ (cl (inc hA))) (hm (some ⟨A,inc hA⟩)).le
    have h := hc A
    change ‖_‖ ≤ 2 * ‖A * ((1/4 : ℝ) • skewPair P Q) - ((1/4 : ℝ) • skewPair P Q) * A‖ at h
    rw [mul_smul_comm,smul_mul_assoc,← smul_sub,norm_smul] at h
    norm_num at h
    linarith

end TopologyByExample.OpenProblems.Solutions.AffineRotations

end
end _Consolidated_006
