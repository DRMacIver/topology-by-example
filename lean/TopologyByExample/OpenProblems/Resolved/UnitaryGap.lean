/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import Mathlib.SetTheory.Cardinal.Arithmetic
import TopologyByExample.OpenProblems.Resolved.UnitaryFixed

/-!
# Property (T) for the unitary group of a Hilbert space

Let `H` be a complex Hilbert space of infinite dimension. We show that the group of unitary
operators of `H` with the strong operator topology has Kazhdan's property (T), and that four
involutions form a Kazhdan set. For separable `H` this is a theorem of B. Bekka. For nonseparable
`H` it answers his question, which is Question 39 in V. Pestov's chapter of *Open Problems in
Topology II*. The proof does not use the classification of the representations of the group.

Let `X` be the set of the words in four letters in which neighbouring letters are different. Every
letter `i` gives an involution of `X`: it deletes the first letter of a word if this letter is `i`,
and puts `i` in front of the word otherwise. The function `F x = 2 ^ (- length x)` is an eigenvector
or a supersolution: the sum of the values of `F` at the four images of `x` is at most `7 / 2 * F x`.
So at most `C * (7 / 2) ^ n` of the `4 ^ n` compositions of `n` involutions move a given point to
another given point.

The space `H` has a Hilbert basis indexed by `X × I`, and so the four involutions give involutions
of `H`. Let `a` be the sum of their images under a strongly continuous representation without
nonzero fixed vectors, and let `v` be a vector which is fixed by the stabilizer of a finite set `J`
of basis vectors. Then `v` is orthogonal to its image under each composition which moves `J` off
itself. So the inner product of `v` and `a ^ n v` is at most `C * (7 / 2) ^ n`, and as `a` is
symmetric, the norm of `a v` is at most `7 / 2 * ‖v‖`. Such vectors are dense, so this holds for all
vectors. Therefore no unit vector is moved by less than `1 / 8` by all four involutions.

## References

* B. Bekka, *Kazhdan's property (T) for the unitary group of a separable Hilbert space*, Geom.
  Funct. Anal. 13 (2003), 509–520.
* E. Pearl (ed.), *Open Problems in Topology II*, Elsevier, 2007, Chapter 44, Question 39.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.UnitaryT

/-! ### Reduced words -/

/-- The words in four letters in which neighbouring letters are different. -/
abbrev Red : Type := {l : List (Fin 4) // l.IsChain (· ≠ ·)}

/-- The involution given by a letter. -/
def step (i : Fin 4) : Red → Red
  | ⟨[], _⟩ => ⟨[i], List.isChain_singleton i⟩
  | ⟨j :: t, h⟩ => if hij : i = j then ⟨t, h.tail⟩ else ⟨i :: j :: t, h.cons_cons hij⟩

theorem step_step (i : Fin 4) (x : Red) : step i (step i x) = x := by
  obtain ⟨l, hl⟩ := x
  rcases l with _ | ⟨j, t⟩
  · simp [step]
  · by_cases hij : i = j
    · subst hij
      rcases t with _ | ⟨k, t⟩
      · simp [step]
      · have h1 : i ≠ k := (List.isChain_cons_cons.mp hl).1
        simp [step, h1]
    · simp [step, hij]

/-- The weight of a word. -/
def weight (x : Red) : ℝ := (1 / 2) ^ x.val.length

theorem weight_pos (x : Red) : 0 < weight x := by unfold weight; positivity

theorem sum_weight_le (x : Red) : ∑ i, weight (step i x) ≤ 7 / 2 * weight x := by
  obtain ⟨l, hl⟩ := x
  rcases l with _ | ⟨j, t⟩
  · simp [step, weight]
    norm_num
  · have h1 (i : Fin 4) : weight (step i ⟨j :: t, hl⟩) =
        if i = j then (1 / 2) ^ t.length else (1 / 2) ^ t.length * (1 / 4 : ℝ) := by
      by_cases hij : i = j
      · simp [step, weight, hij]
      · simp only [step, weight, hij, dite_false, ite_false, List.length_cons]
        ring
    simp only [h1]
    have h2 : weight ⟨j :: t, hl⟩ = (1 / 2) ^ t.length * (1 / 2 : ℝ) := by
      simp only [weight, List.length_cons]
      ring
    rw [h2, Fin.sum_univ_four]
    fin_cases j <;> simp <;> linarith

/-- The number of compositions of `n` involutions which move `x` to `y`. -/
def count : ℕ → Red → Red → ℝ
  | 0, x, y => if x = y then 1 else 0
  | n + 1, x, y => ∑ i, count n (step i x) y

theorem count_nonneg (n : ℕ) (x y : Red) : 0 ≤ count n x y := by
  induction n generalizing x with
  | zero => unfold count; split_ifs <;> norm_num
  | succ n ih => exact Finset.sum_nonneg fun i _ ↦ ih _

theorem count_le (n : ℕ) (x y : Red) : count n x y * weight y ≤ (7 / 2) ^ n * weight x := by
  induction n generalizing x with
  | zero =>
    unfold count
    split_ifs with h
    · rw [h, pow_zero]
    · rw [zero_mul, pow_zero, one_mul]
      exact (weight_pos x).le
  | succ n ih =>
    calc count (n + 1) x y * weight y = ∑ i, count n (step i x) y * weight y := by
          rw [count, Finset.sum_mul]
      _ ≤ ∑ i, (7 / 2) ^ n * weight (step i x) := Finset.sum_le_sum fun i _ ↦ ih _
      _ = (7 / 2) ^ n * ∑ i, weight (step i x) := (Finset.mul_sum _ _ _).symm
      _ ≤ (7 / 2) ^ n * (7 / 2 * weight x) :=
          mul_le_mul_of_nonneg_left (sum_weight_le x) (by positivity)
      _ = (7 / 2) ^ (n + 1) * weight x := by ring

variable {H V : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
  [NormedAddCommGroup V] [InnerProductSpace ℂ V]

/-! ### Symmetric operators -/

/-- The norm of a symmetric operator on a vector is controlled by the growth of the moments. -/
theorem norm_le_of_moments {a : V →ₗ[ℂ] V} (ha : ∀ x y, inner ℂ (a x) y = inner ℂ x (a y)) {v : V}
    {C r : ℝ} (hr : 0 < r) (h : ∀ n, ‖inner ℂ v ((a ^ n) v)‖ ≤ C * r ^ n) : ‖a v‖ ≤ r * ‖v‖ := by
  have hpow (n : ℕ) : (a ^ (n + 1)) v = a ((a ^ n) v) := by rw [pow_succ']; rfl
  have hsym (m n : ℕ) : inner ℂ ((a ^ m) v) ((a ^ n) v) = inner ℂ v ((a ^ (m + n)) v) := by
    induction m generalizing n with
    | zero => rw [zero_add]; rfl
    | succ m ih => rw [hpow, ha, ← hpow, ih, Nat.add_right_comm, Nat.add_assoc]
  by_contra! hcon
  have hv : 0 < ‖v‖ := by
    rw [norm_pos_iff]
    rintro rfl
    simp at hcon
  let q : ℝ := ‖a v‖ / ‖v‖
  have hq : r < q := (lt_div_iff₀ hv).mpr hcon
  have hq0 : 0 < q := hr.trans hq
  have hconv (n : ℕ) : ‖(a ^ (n + 1)) v‖ ^ 2 ≤ ‖(a ^ n) v‖ * ‖(a ^ (n + 2)) v‖ := by
    have h1 : inner ℂ ((a ^ (n + 1)) v) ((a ^ (n + 1)) v) =
        inner ℂ ((a ^ n) v) ((a ^ (n + 2)) v) := by
      rw [hsym, hsym]
      congr 3
      ring
    have h2 := norm_inner_le_norm (𝕜 := ℂ) ((a ^ n) v) ((a ^ (n + 2)) v)
    rw [← h1, inner_self_eq_norm_sq_to_K, norm_pow] at h2
    simpa using h2
  have hgrow (n : ℕ) : 0 < ‖(a ^ n) v‖ ∧ q * ‖(a ^ n) v‖ ≤ ‖(a ^ (n + 1)) v‖ := by
    induction n with
    | zero =>
      refine ⟨hv, ?_⟩
      rw [hpow]
      exact (div_mul_cancel₀ _ hv.ne').le
    | succ n ih =>
      have h1 : 0 < ‖(a ^ (n + 1)) v‖ := (mul_pos hq0 ih.1).trans_le ih.2
      refine ⟨h1, ?_⟩
      refine le_of_mul_le_mul_left ?_ ih.1
      calc ‖(a ^ n) v‖ * (q * ‖(a ^ (n + 1)) v‖) = (q * ‖(a ^ n) v‖) * ‖(a ^ (n + 1)) v‖ := by ring
        _ ≤ ‖(a ^ (n + 1)) v‖ * ‖(a ^ (n + 1)) v‖ := mul_le_mul_of_nonneg_right ih.2 h1.le
        _ = ‖(a ^ (n + 1)) v‖ ^ 2 := (sq _).symm
        _ ≤ _ := hconv n
  have hlow (n : ℕ) : q ^ n * ‖v‖ ≤ ‖(a ^ n) v‖ := by
    induction n with
    | zero => rw [pow_zero, one_mul]; exact le_rfl
    | succ n ih =>
      calc q ^ (n + 1) * ‖v‖ = q * (q ^ n * ‖v‖) := by ring
        _ ≤ q * ‖(a ^ n) v‖ := mul_le_mul_of_nonneg_left ih hq0.le
        _ ≤ _ := (hgrow n).2
  have hbound (n : ℕ) : ((q / r) ^ 2) ^ n ≤ C / ‖v‖ ^ 2 := by
    have h1 : (q ^ n * ‖v‖) ^ 2 ≤ C * r ^ (n + n) := by
      refine (pow_le_pow_left₀ (by positivity) (hlow n) 2).trans ?_
      have h2 := h (n + n)
      rw [← hsym, inner_self_eq_norm_sq_to_K, norm_pow] at h2
      simpa using h2
    rw [le_div_iff₀ (by positivity)]
    refine le_of_mul_le_mul_right ?_ (show 0 < r ^ (n + n) by positivity)
    have h3 : (q / r) ^ n * r ^ n = q ^ n := by rw [← mul_pow, div_mul_cancel₀ _ hr.ne']
    calc ((q / r) ^ 2) ^ n * ‖v‖ ^ 2 * r ^ (n + n) = ((q / r) ^ n * r ^ n * ‖v‖) ^ 2 := by ring
      _ = (q ^ n * ‖v‖) ^ 2 := by rw [h3]
      _ ≤ _ := h1
  have h1 : 1 < (q / r) ^ 2 := one_lt_pow₀ ((one_lt_div hr).mpr hq) two_ne_zero
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (C / ‖v‖ ^ 2) h1
  exact (hbound n).not_gt hn

/-! ### Four involutions of the Hilbert space -/

/-- The permutation of the basis given by a letter. -/
def permute (I : Type*) (i : Fin 4) : Red × I ≃ Red × I where
  toFun p := (step i p.1, p.2)
  invFun p := (step i p.1, p.2)
  left_inv p := by simp [step_step]
  right_inv p := by simp [step_step]

variable [CompleteSpace H] {I : Type*} (b : HilbertBasis (Red × I) ℂ H)

/-- The unitary operator given by a letter. -/
def gen (i : Fin 4) : H ≃ₗᵢ[ℂ] H := b.repr.trans (b.reindex (permute I i).symm).repr.symm

theorem gen_apply (i : Fin 4) (p : Red × I) : gen b i (b p) = b (step i p.1, p.2) := by
  classical
  rw [gen, LinearIsometryEquiv.trans_apply, b.repr_self, HilbertBasis.repr_symm_single,
    HilbertBasis.reindex_apply]
  rfl

theorem gen_mul_gen (i : Fin 4) : gen b i * gen b i = 1 := by
  have h1 : ((gen b i * gen b i).toContinuousLinearEquiv : H →L[ℂ] H) =
      ContinuousLinearMap.id ℂ H := by
    refine ContinuousLinearMap.ext_on
      (Submodule.dense_iff_topologicalClosure_eq_top.mpr b.dense_span) ?_
    rintro _ ⟨p, rfl⟩
    change gen b i (gen b i (b p)) = b p
    rw [gen_apply, gen_apply, step_step]
  ext x
  exact DFunLike.congr_fun h1 x

variable (ρ : (H ≃ₗᵢ[ℂ] H) →* (V ≃ₗᵢ[ℂ] V))

/-- The sum of the four operators of the representation. -/
def total : V →ₗ[ℂ] V := ∑ i, (ρ (gen b i)).toLinearEquiv.toLinearMap

theorem total_apply (v : V) : total b ρ v = ∑ i, ρ (gen b i) v := by
  simp [total]

theorem total_symm (x y : V) : inner ℂ (total b ρ x) y = inner ℂ x (total b ρ y) := by
  rw [total_apply, total_apply, sum_inner, inner_sum]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  rw [← (ρ (gen b i)).inner_map_map, ← mul_ap, ← map_mul, gen_mul_gen, map_one]
  rfl

variable {b ρ}

/-- The moments of a vector which is fixed by the stabilizer of finitely many basis vectors. -/
theorem moment_le [CompleteSpace V] (hH : ¬ FiniteDimensional ℂ H)
    (h0 : ∀ v, (∀ g, ρ g v = v) → v = 0) {J : Finset (Red × I)} {v : V}
    (hv : FixedBy ρ (b '' J) v) (n : ℕ) (g : H ≃ₗᵢ[ℂ] H) (t : Red → Red)
    (hg : ∀ p, g (b p) = b (t p.1, p.2)) :
    ‖inner ℂ v ((total b ρ ^ n) (ρ g v))‖ ≤
      ‖v‖ ^ 2 * ∑ p ∈ J, ∑ q ∈ J, count n (t p.1) q.1 := by
  induction n generalizing g t with
  | zero =>
    rw [pow_zero, one_apply_eq_self]
    have hnn : ∀ p ∈ J, 0 ≤ ∑ q ∈ J, count 0 (t p.1) q.1 := fun p _ ↦
      Finset.sum_nonneg fun q _ ↦ count_nonneg _ _ _
    by_cases h : ∃ p ∈ J, (t p.1, p.2) ∈ J
    · obtain ⟨p, hp, hq⟩ := h
      have h1 : 1 ≤ ∑ p ∈ J, ∑ q ∈ J, count 0 (t p.1) q.1 := by
        refine le_trans ?_ (Finset.single_le_sum hnn hp)
        refine le_trans ?_ (Finset.single_le_sum (fun q _ ↦ count_nonneg _ _ _) hq)
        simp [count]
      refine (norm_inner_le_norm _ _).trans ?_
      rw [(ρ g).norm_map, ← sq]
      exact le_mul_of_one_le_right (by positivity) h1
    · rw [inner_eq_zero hH h0 (J.finite_toSet.image b) hv hv, norm_zero]
      · exact mul_nonneg (by positivity) (Finset.sum_nonneg hnn)
      · rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩
        rw [hg]
        refine b.orthonormal.2 fun h1 ↦ h ⟨p, hp, ?_⟩
        rw [h1]
        exact hq
  | succ n ih =>
    have h1 : (total b ρ ^ (n + 1)) (ρ g v) =
        ∑ i, (total b ρ ^ n) (ρ (gen b i * g) v) := by
      rw [pow_succ, mul_apply_eq_comp, total_apply, map_sum]
      exact Finset.sum_congr rfl fun i _ ↦ by rw [map_mul, mul_ap]
    rw [h1, inner_sum]
    refine (norm_sum_le _ _).trans ?_
    calc ∑ i, ‖inner ℂ v ((total b ρ ^ n) (ρ (gen b i * g) v))‖
        ≤ ∑ i, ‖v‖ ^ 2 * ∑ p ∈ J, ∑ q ∈ J, count n (step i (t p.1)) q.1 := by
          refine Finset.sum_le_sum fun i _ ↦ ih _ (fun x ↦ step i (t x)) fun p ↦ ?_
          rw [mul_ap, hg, gen_apply]
      _ = ‖v‖ ^ 2 * ∑ p ∈ J, ∑ q ∈ J, count (n + 1) (t p.1) q.1 := by
          rw [← Finset.mul_sum, Finset.sum_comm]
          congr 1
          refine Finset.sum_congr rfl fun p _ ↦ ?_
          rw [Finset.sum_comm]
          rfl

/-- The sum of the four operators has norm at most `7 / 2` if there are no fixed vectors. -/
theorem norm_total_le [CompleteSpace V] (hH : ¬ FiniteDimensional ℂ H)
    (h0 : ∀ v, (∀ g, ρ g v = v) → v = 0)
    (hρ : ∀ v, ∀ ε > 0, ∃ A : Set H, A.Finite ∧ ∃ δ > 0, ∀ g : H ≃ₗᵢ[ℂ] H,
      (∀ a ∈ A, ‖g a - a‖ < δ) → ‖ρ g v - v‖ ≤ ε) (v : V) :
    ‖∑ i, ρ (gen b i) v‖ ≤ 7 / 2 * ‖v‖ := by
  have hcl : IsClosed {v : V | ‖∑ i, ρ (gen b i) v‖ ≤ 7 / 2 * ‖v‖} :=
    isClosed_le (continuous_finsetSum _ fun i _ ↦ (ρ (gen b i)).continuous).norm
      (continuous_const.mul continuous_norm)
  refine hcl.closure_subset (Metric.mem_closure_iff.mpr fun ε hε ↦ ?_)
  obtain ⟨J, w, hw, hwv⟩ := exists_fixedBy_near b hρ v (half_pos hε)
  refine ⟨w, ?_, ?_⟩
  · change ‖∑ i, ρ (gen b i) w‖ ≤ 7 / 2 * ‖w‖
    rw [← total_apply]
    refine norm_le_of_moments (total_symm b ρ)
      (C := ‖w‖ ^ 2 * ∑ p ∈ J, ∑ q ∈ J, weight p.1 / weight q.1) (by norm_num) fun n ↦ ?_
    have h1 := moment_le hH h0 hw n 1 id fun p ↦ rfl
    rw [map_one] at h1
    refine h1.trans ?_
    rw [mul_assoc, Finset.sum_mul]
    refine mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun p _ ↦ ?_) (by positivity)
    rw [Finset.sum_mul]
    refine Finset.sum_le_sum fun q _ ↦ ?_
    rw [div_mul_eq_mul_div, le_div_iff₀ (weight_pos _), mul_comm (weight p.1)]
    exact count_le n p.1 q.1
  · rw [dist_comm, dist_eq_norm]
    exact hwv.trans_lt (half_lt_self hε)

/-- A unit vector which is moved by less than `1 / 8` by the four operators gives a fixed vector. -/
theorem exists_fixed_of_near [CompleteSpace V] (hH : ¬ FiniteDimensional ℂ H)
    (hρ : ∀ v, ∀ ε > 0, ∃ A : Set H, A.Finite ∧ ∃ δ > 0, ∀ g : H ≃ₗᵢ[ℂ] H,
      (∀ a ∈ A, ‖g a - a‖ < δ) → ‖ρ g v - v‖ ≤ ε) {v : V} (hv : ‖v‖ = 1)
    (h : ∀ i, ‖ρ (gen b i) v - v‖ < 1 / 8) : ∃ w, w ≠ 0 ∧ ∀ g, ρ g w = w := by
  by_contra! hcon
  have h0 : ∀ v, (∀ g, ρ g v = v) → v = 0 := fun v hv ↦ by
    by_contra hne
    obtain ⟨g, hg⟩ := hcon v hne
    exact hg (hv g)
  have h1 := norm_total_le (b := b) hH h0 hρ v
  have h2 : (4 : ℂ) • v = ∑ i, ρ (gen b i) v - ∑ i, (ρ (gen b i) v - v) := by
    rw [← Finset.sum_sub_distrib]
    simp only [sub_sub_cancel, Finset.sum_const, Finset.card_univ, Fintype.card_fin]
    module
  have h3 : ‖∑ i, (ρ (gen b i) v - v)‖ < 1 / 2 := by
    refine (norm_sum_le _ _).trans_lt ?_
    rw [Fin.sum_univ_four]
    linarith [h 0, h 1, h 2, h 3]
  have h4 := congrArg norm h2
  rw [norm_smul, hv, Complex.norm_ofNat, mul_one] at h4
  have h5 := norm_sub_le (∑ i, ρ (gen b i) v) (∑ i, (ρ (gen b i) v - v))
  rw [← h4] at h5
  rw [hv] at h1
  linarith

/-! ### The unitary group as a topological group -/

open Opit2Ch38To55

/-- A unitary operator as a linear isometric equivalence. -/
def toIso {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] (T : UnitaryOp H) :
    H ≃ₗᵢ[ℂ] H where
  toLinearEquiv := LinearEquiv.ofBijective
    { toFun := T.val, map_add' := T.property.1, map_smul' := T.property.2.1 } T.property.2.2.1
  norm_map' := T.property.2.2.2

/-- A linear isometric equivalence as a unitary operator. -/
def ofIso {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] (g : H ≃ₗᵢ[ℂ] H) :
    UnitaryOp H :=
  ⟨g, map_add g, map_smul g, g.bijective, g.norm_map⟩

/-- The unitary group of an infinite-dimensional Hilbert space with the strong operator topology has
property (T). -/
theorem propertyT {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (hH : ¬ FiniteDimensional ℂ H) {U : Type} [Group U] [TopologicalSpace U]
    (e : U ≃ₜ UnitaryOp H) (he : ∀ v : H, (e 1).val v = v)
    (hmul : ∀ a b : U, ∀ v : H, (e (a * b)).val v = (e a).val ((e b).val v)) :
    HasKazhdanPropertyT U := by
  intro V _ _ π hV ⟨hπ, hπ1, hπm⟩ hK
  obtain ⟨I, b, -⟩ := exists_hilbertBasis ℂ H
  have hI : Infinite I := by
    by_contra hI
    rw [not_infinite_iff_finite] at hI
    have := Fintype.ofFinite I
    exact hH (.of_basis b.toOrthonormalBasis.toBasis)
  have hcard : Cardinal.mk I = Cardinal.mk (Red × I) := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
    exact (Cardinal.mul_eq_right (Cardinal.infinite_iff.mp hI)
      (Cardinal.mk_le_aleph0.trans (Cardinal.infinite_iff.mp hI))
      (Cardinal.mk_ne_zero_iff.mpr ⟨⟨[], List.isChain_nil⟩⟩)).symm
  obtain ⟨f⟩ := Cardinal.eq.mp hcard
  let b' : HilbertBasis (Red × I) ℂ H := b.reindex f
  have h1 : e.symm (ofIso 1) = 1 := by
    rw [Homeomorph.symm_apply_eq]
    exact Subtype.ext (funext fun v ↦ (he v).symm)
  let ρ : (H ≃ₗᵢ[ℂ] H) →* (V ≃ₗᵢ[ℂ] V) :=
    { toFun g := toIso (π (e.symm (ofIso g)))
      map_one' := by
        ext v
        change (π (e.symm (ofIso 1))).val v = v
        rw [h1, hπ1]
      map_mul' g h := by
        ext v
        have h2 : e.symm (ofIso (g * h)) = e.symm (ofIso g) * e.symm (ofIso h) := by
          rw [Homeomorph.symm_apply_eq]
          refine Subtype.ext (funext fun v ↦ ?_)
          rw [hmul, e.apply_symm_apply, e.apply_symm_apply]
          rfl
        change (π (e.symm (ofIso (g * h)))).val v = _
        rw [h2, hπm]
        rfl }
  have hρ (g : H ≃ₗᵢ[ℂ] H) (v : V) : ρ g v = (π (e.symm (ofIso g))).val v := rfl
  have hcont : ∀ v, ∀ ε > 0, ∃ A : Set H, A.Finite ∧ ∃ δ > 0, ∀ g : H ≃ₗᵢ[ℂ] H,
      (∀ a ∈ A, ‖g a - a‖ < δ) → ‖ρ g v - v‖ ≤ ε := by
    intro v ε hε
    have h2 : Continuous fun T : UnitaryOp H ↦ (π (e.symm T)).val v :=
      (continuous_apply v).comp (continuous_subtypeVal.comp (hπ.comp e.symm.continuous))
    have h3 : {T : UnitaryOp H | ‖(π (e.symm T)).val v - v‖ < ε} ∈ 𝓝 (ofIso 1) := by
      refine (isOpen_lt (h2.sub continuous_const).norm continuous_const).mem_nhds ?_
      change ‖(π (e.symm (ofIso 1))).val v - v‖ < ε
      rw [h1, hπ1, sub_self, norm_zero]
      exact hε
    rw [nhds_subtype_eq_comap] at h3
    obtain ⟨O, hO, hOs⟩ := mem_comap.mp h3
    rw [nhds_pi, Filter.mem_pi] at hO
    obtain ⟨A, hA, t, ht, hts⟩ := hO
    have h4 : ∀ᶠ δ : ℝ in 𝓝[>] 0, ∀ a ∈ A, Metric.ball a δ ⊆ t a := by
      refine (eventually_all_finite hA).mpr fun a _ ↦ ?_
      obtain ⟨r, hr, hrt⟩ := Metric.mem_nhds_iff.mp (ht a)
      filter_upwards [Ioo_mem_nhdsGT hr] with δ hδ
      exact (Metric.ball_subset_ball hδ.2.le).trans hrt
    obtain ⟨δ, hδ, hδ0⟩ := (h4.and eventually_mem_nhdsWithin).exists
    refine ⟨A, hA, δ, hδ0, fun g hg ↦ ?_⟩
    have h5 : ofIso g ∈ {T : UnitaryOp H | ‖(π (e.symm T)).val v - v‖ < ε} :=
      hOs (hts fun a ha ↦ hδ a ha (mem_ball_iff_norm.mpr (hg a ha)))
    exact le_of_lt h5
  obtain ⟨ξ, hξ, hξK⟩ := hK (range fun i ↦ e.symm (ofIso (gen b' i))) (1 / 8)
    (finite_range _).isCompact (by norm_num)
  obtain ⟨w, hw, hfix⟩ := exists_fixed_of_near (b := b') (ρ := ρ) hH hcont hξ
    fun i ↦ hξK _ ⟨i, rfl⟩
  have hw' : ‖w‖ ≠ 0 := norm_ne_zero_iff.mpr hw
  refine ⟨((‖w‖⁻¹ : ℝ) : ℂ) • w, ?_, fun g ↦ ?_⟩
  · rw [norm_smul, Complex.norm_real, norm_inv, norm_norm, inv_mul_cancel₀ hw']
  · have h2 : e.symm (ofIso (toIso (e g))) = g := by
      rw [Homeomorph.symm_apply_eq]
      rfl
    have h3 := hfix (toIso (e g))
    rw [hρ, h2] at h3
    rw [(π g).property.2.1, h3]

/-- The unitary group of a nonseparable Hilbert space with the strong operator topology has
Kazhdan's property (T). -/
public theorem op1537 : BekkaNonseparableUnitaryHilbertStrongTopologyPropertyT := by
  intro H _ _ hc hs U _ _ e _ he hmul
  refine propertyT (fun hfin ↦ hs ?_) e he hmul
  have := FiniteDimensional.proper ℂ H
  infer_instance

end TopologyByExample.OpenProblems.Resolved.UnitaryT
