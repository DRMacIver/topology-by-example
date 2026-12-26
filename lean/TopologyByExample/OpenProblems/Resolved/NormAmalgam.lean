/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Algebra.Group.Prod
public import Mathlib.Data.Finsupp.BigOperators
public import Mathlib.Data.Finsupp.Order
public import TopologyByExample.OpenProblems.Resolved.ClassNorm
public import Mathlib.Topology.ContinuousMap.Ordered
import Mathlib.Order.Interval.Finset.Nat

/-!
# Amalgamation of norms

Let `F` be the free abelian group with the basis `ℕ`. We consider a norm on a group `A`, a norm on
`F`, and elements `u i` of `A` such that the two norms almost agree on the first `n` basis elements
of `F` and on `u i`. There is a norm on `A × F` that extends both norms such that the distances
between `u i` and the basis elements are small.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.ClassNorm

/-- The free abelian group with the basis `ℕ`. -/
abbrev F : Type := ℕ →₀ ℤ

/-- The basis elements. -/
noncomputable abbrev gen (i : ℕ) : F := Finsupp.single i 1

section Lin

variable {A B : Type*} [AddCommGroup A] [AddCommGroup B]

/-- The homomorphism with the given values at the basis elements. -/
noncomputable def lin (u : ℕ → A) : F →+ A := Finsupp.liftAddHom fun i ↦ zmultiplesHom A (u i)

theorem lin_apply (u : ℕ → A) (b : F) : lin u b = b.sum fun i z ↦ z • u i := rfl

@[simp]
theorem lin_gen (u : ℕ → A) (i : ℕ) : lin u (gen i) = u i := by simp [lin]

theorem hom_ext {f g : F →+ A} (h : ∀ i, f (gen i) = g (gen i)) : f = g :=
  Finsupp.addHom_ext' fun i ↦ AddMonoidHom.ext_int (h i)

theorem map_lin (h : A →+ B) (u : ℕ → A) (b : F) : h (lin u b) = lin (h ∘ u) b :=
  DFunLike.congr_fun (f := h.comp (lin u)) (hom_ext fun i ↦ by simp) b

theorem lin_eq (h : F →+ A) (b : F) : h b = lin (h ∘ gen) b :=
  DFunLike.congr_fun (hom_ext fun i ↦ by simp) b

/-- Only the first `n` coordinates are different from zero. -/
def Below (n : ℕ) (b : F) : Prop := ∀ i, n ≤ i → b i = 0

theorem Below.mono {n m : ℕ} (h : n ≤ m) {b : F} (hb : Below n b) : Below m b :=
  fun i hi ↦ hb i (h.trans hi)

theorem below_zero (n : ℕ) : Below n 0 := fun _ _ ↦ rfl

theorem Below.add {n : ℕ} {b c : F} (hb : Below n b) (hc : Below n c) : Below n (b + c) :=
  fun i hi ↦ by simp [hb i hi, hc i hi]

theorem Below.neg {n : ℕ} {b : F} (hb : Below n b) : Below n (-b) := fun i hi ↦ by simp [hb i hi]

theorem below_gen {n i : ℕ} (h : i < n) : Below n (gen i) := fun j hj ↦
  Finsupp.single_eq_of_ne (by omega)

theorem exists_below (S : Finset F) : ∃ m, ∀ b ∈ S, Below m b := by
  classical
  induction S using Finset.induction with
  | empty => exact ⟨0, by simp⟩
  | insert b S _ ih =>
    obtain ⟨m, hm⟩ := ih
    refine ⟨max m (b.support.sup id + 1), fun c hc ↦ ?_⟩
    rcases Finset.mem_insert.1 hc with rfl | hc
    · intro i hi
      by_contra h
      have := Finset.le_sup (f := id) (Finsupp.mem_support_iff.2 h)
      simp only [id] at this
      omega
    · exact (hm c hc).mono (le_max_left _ _)

theorem lin_congr {u v : ℕ → A} {n : ℕ} (h : ∀ i < n, u i = v i) {b : F} (hb : Below n b) :
    lin u b = lin v b := by
  rw [lin_apply, lin_apply]
  refine Finsupp.sum_congr fun i hi ↦ ?_
  rw [h i]
  by_contra! hc
  exact Finsupp.mem_support_iff.1 hi (hb i hc)

end Lin

section Size

/-- The sum of the absolute values of the coordinates. -/
def size (b : F) : ℕ := b.sum fun _ z ↦ z.natAbs

theorem size_zero : size 0 = 0 := rfl

theorem size_gen (i : ℕ) : size (gen i) = 1 := by simp [size]

theorem size_neg (b : F) : size (-b) = size b := by
  rw [size, Finsupp.sum_neg_index (by simp)]
  simp [size]

theorem size_add (b c : F) : size (b + c) ≤ size b + size c := by
  classical
  have h (d : F) (hd : d.support ⊆ b.support ∪ c.support) :
      size d = ∑ i ∈ b.support ∪ c.support, (d i).natAbs :=
    Finsupp.sum_of_support_subset _ hd _ (by simp)
  rw [h _ Finsupp.support_add, h b Finset.subset_union_left, h c Finset.subset_union_right,
    ← Finset.sum_add_distrib]
  exact Finset.sum_le_sum fun i _ ↦ Int.natAbs_add_le _ _

theorem natAbs_le_size (b : F) (i : ℕ) : (b i).natAbs ≤ size b := by
  by_cases h : i ∈ b.support
  · exact Finset.single_le_sum (f := fun i ↦ (b i).natAbs) (fun _ _ ↦ Nat.zero_le _) h
  · simp [Finsupp.notMem_support_iff.1 h]

theorem one_le_size {b : F} (hb : b ≠ 0) : 1 ≤ size b := by
  obtain ⟨i, hi⟩ := Finsupp.ne_iff.1 hb
  have := natAbs_le_size b i
  have h : (b i).natAbs ≠ 0 := Int.natAbs_ne_zero.2 hi
  omega

theorem finite_size (n M : ℕ) : {b : F | Below n b ∧ size b ≤ M}.Finite := by
  refine Set.Finite.of_finite_image (f := fun (b : F) (i : Fin n) ↦ b i) ?_ ?_
  · refine (Set.Finite.pi' fun _ : Fin n ↦ finite_Icc (-(M : ℤ)) M).subset ?_
    rintro _ ⟨b, ⟨-, hb⟩, rfl⟩ i
    have := natAbs_le_size b i
    simp only [mem_Icc]
    omega
  · rintro b ⟨hb, -⟩ c ⟨hc, -⟩ h
    ext i
    by_cases hi : i < n
    · exact congrFun h ⟨i, hi⟩
    · rw [hb i (not_lt.1 hi), hc i (not_lt.1 hi)]

end Size

section Amalgam

variable {A : Type*} [AddCommGroup A] {ν : A → C(ℕ∞, ℝ)} {ρ : F → C(ℕ∞, ℝ)} {u : ℕ → A} {n : ℕ}
  {ε : ℝ}

/-- The value that is given by a decomposition. -/
noncomputable def val (ν : A → C(ℕ∞, ℝ)) (ρ : F → C(ℕ∞, ℝ)) (u : ℕ → A) (ε : ℝ) (x : A × F)
    (p : F) : C(ℕ∞, ℝ) :=
  ν (x.1 + lin u p) + ContinuousMap.const _ (ε * size p) + ρ (x.2 - p)

theorem val_apply (x : A × F) (p : F) (t : ℕ∞) :
    val ν ρ u ε x p t = ν (x.1 + lin u p) t + ε * size p + ρ (x.2 - p) t := rfl

theorem exists_inf (hν : IsNorm ν) (hρ : IsNorm ρ) (hε : 0 < ε) (x : A × F) :
    ∃ f : C(ℕ∞, ℝ), (∀ t, f t ≤ 1) ∧ (∀ p, Below n p → ∀ t, f t ≤ val ν ρ u ε x p t) ∧
      ∀ t, f t = 1 ∨ ∃ p, Below n p ∧ f t = val ν ρ u ε x p t := by
  obtain ⟨M, hM⟩ := exists_nat_gt ε⁻¹
  let P : Finset F := (finite_size n M).toFinset
  have h0 : P.Nonempty := ⟨0, by simp [P, below_zero, size_zero]⟩
  refine ⟨1 ⊓ P.inf' h0 (val ν ρ u ε x), fun t ↦ ?_, fun p hp t ↦ ?_, fun t ↦ ?_⟩
  · exact inf_le_left
  · by_cases hpM : size p ≤ M
    · rw [ContinuousMap.inf_apply, ContinuousMap.inf'_apply]
      exact inf_le_right.trans (Finset.inf'_le _ (by simp [P, hp, hpM]))
    · refine le_trans (b := 1) inf_le_left ?_
      have h1 : ε⁻¹ < size p := hM.trans (by exact_mod_cast not_le.1 hpM)
      have h2 : 1 < ε * size p := by
        rw [inv_lt_iff_one_lt_mul₀ hε, mul_comm] at h1
        exact h1
      rw [val_apply]
      linarith [hν.nonneg (x.1 + lin u p) t, hρ.nonneg (x.2 - p) t]
  · rw [ContinuousMap.inf_apply, ContinuousMap.inf'_apply]
    rcases min_choice ((1 : C(ℕ∞, ℝ)) t) (P.inf' h0 fun p ↦ val ν ρ u ε x p t) with h | h
    · exact .inl h
    · obtain ⟨p, hp, hpt⟩ := Finset.exists_mem_eq_inf' h0 fun p ↦ val ν ρ u ε x p t
      exact .inr ⟨p, ((finite_size n M).mem_toFinset.1 hp).1, h.trans hpt⟩

/-- The amalgam of two norms. -/
theorem exists_amalgam (hν : IsNorm ν) (hρ : IsNorm ρ) (hε : 0 < ε)
    (h : ∀ p, Below n p → ‖ν (lin u p) - ρ p‖ ≤ ε * size p) :
    ∃ J : A × F → C(ℕ∞, ℝ), IsNorm J ∧ (∀ q, J (q, 0) = ν q) ∧ (∀ b, J (0, b) = ρ b) ∧
      ∀ i < n, len J (u i, -gen i) ≤ ε := by
  have h' (p) (hp : Below n p) (t) : |ν (lin u p) t - ρ p t| ≤ ε * size p :=
    ((ν (lin u p) - ρ p).norm_coe_le_norm t).trans (h p hp)
  choose J h1 hle hJ using exists_inf (u := u) (n := n) hν hρ hε
  have hval (x : A × F) (p : F) (t) : 0 ≤ val ν ρ u ε x p t := by
    rw [val_apply]
    have h2 : 0 ≤ ε * size p := by positivity
    linarith [hν.nonneg (x.1 + lin u p) t, hρ.nonneg (x.2 - p) t]
  have hnonneg (x t) : 0 ≤ J x t := by
    rcases hJ x t with h | ⟨p, -, h⟩ <;> rw [h]
    exacts [zero_le_one, hval _ _ _]
  have hJν (q : A) : J (q, 0) = ν q := by
    ext t
    refine le_antisymm ?_ ?_
    · have := hle (q, 0) 0 (below_zero n) t
      rw [val_apply] at this
      simpa [size_zero, hρ.apply_zero] using this
    · rcases hJ (q, 0) t with h | ⟨p, hp, h⟩ <;> rw [h]
      · exact hν.le_one _ _
      · rw [val_apply]
        have h2 := hν.add (q + lin u p) (lin u (-p)) t
        rw [map_neg, add_neg_cancel_right, ← map_neg] at h2
        have h3 := (abs_le.1 (h' _ hp.neg t)).2
        rw [size_neg] at h3
        simp only [zero_sub]
        linarith
  have hJρ (b : F) : J (0, b) = ρ b := by
    ext t
    refine le_antisymm ?_ ?_
    · have := hle (0, b) 0 (below_zero n) t
      rw [val_apply] at this
      simpa [size_zero, hν.apply_zero] using this
    · rcases hJ (0, b) t with h | ⟨p, hp, h⟩ <;> rw [h]
      · exact hρ.le_one _ _
      · rw [val_apply]
        have h2 := hρ.add p (b - p) t
        rw [add_sub_cancel] at h2
        have h3 := (abs_le.1 (h' _ hp t)).1
        simp only [zero_add]
        linarith
  refine ⟨J, ⟨hnonneg, h1, ?_, fun x y t ↦ ?_, fun x k ↦ ?_, fun x t ↦ ?_⟩, hJν, hJρ,
    fun i hi ↦ max_le ?_ ?_⟩
  · exact (hJν 0).trans hν.zero
  · rcases hJ x t with hx | ⟨p, hp, hx⟩
    · rw [hx]
      linarith [h1 (x + y) t, hnonneg y t]
    rcases hJ y t with hy | ⟨p', hp', hy⟩
    · rw [hy]
      linarith [h1 (x + y) t, hnonneg x t]
    refine (hle (x + y) _ (hp.add hp') t).trans ?_
    rw [hx, hy, val_apply, val_apply, val_apply]
    have h2 := hν.add (x.1 + lin u p) (y.1 + lin u p') t
    have h3 := hρ.add (x.2 - p) (y.2 - p') t
    have h4 : (size (p + p') : ℝ) ≤ size p + size p' := by exact_mod_cast size_add p p'
    have h5 := mul_le_mul_of_nonneg_left h4 hε.le
    rw [show x.1 + lin u p + (y.1 + lin u p') = (x + y).1 + lin u (p + p') by
      rw [map_add, Prod.fst_add]; abel] at h2
    rw [show x.2 - p + (y.2 - p') = (x + y).2 - (p + p') by rw [Prod.snd_add]; abel] at h3
    linarith
  · have h2 : (1 : ℝ) ≤ 2 ^ k := one_le_pow₀ one_le_two
    rcases hJ x k with hx | ⟨p, hp, hx⟩
    · rw [hx, mul_one]
      exact (h1 _ _).trans h2
    refine (hle (-x) _ hp.neg k).trans ?_
    rw [hx, val_apply, val_apply, size_neg]
    have h3 := hν.neg (x.1 + lin u p) k
    have h4 := hρ.neg (x.2 - p) k
    rw [show -(x.1 + lin u p) = (-x).1 + lin u (-p) by rw [map_neg, Prod.fst_neg]; abel] at h3
    rw [show -(x.2 - p) = (-x).2 - -p by rw [Prod.snd_neg]; abel] at h4
    have h5 : 0 ≤ ε * size p := by positivity
    have h6 := mul_le_mul_of_nonneg_right h2 h5
    linarith
  · rcases hJ x ⊤ with hx | ⟨p, hp, hx⟩ <;> rw [hx]
    · exact h1 _ _
    · refine (hle x p hp t).trans ?_
      rw [val_apply, val_apply]
      linarith [hν.le_top (x.1 + lin u p) t, hρ.le_top (x.2 - p) t]
  · refine (hle _ _ (below_gen hi).neg ⊤).trans ?_
    rw [val_apply]
    simp [size_neg, size_gen, hν.apply_zero, hρ.apply_zero]
  · refine (hle _ _ (below_gen hi) ⊤).trans ?_
    rw [val_apply]
    simp [size_gen, hν.apply_zero, hρ.apply_zero]

end Amalgam

end TopologyByExample.OpenProblems.Resolved.ClassNorm
