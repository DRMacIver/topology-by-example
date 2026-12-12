/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyMayerVietoris


/-!
# Augmented rational chains on finite tuples

We index by tuple length, so length zero is the augmentation. Prepending a vertex
contracts the chain complex, which forces a diagonal coefficient in any augmented
chain endomorphism vanishing in high degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Lefschetz

/-- Rational chains on tuples of length `n`. -/
abbrev K (A : Type*) (n : ℕ) := (Fin n → A) →₀ ℚ

variable {A : Type*}

/-- The alternating deletion map on tuples. -/
def del (n : ℕ) : K A (n + 1) →ₗ[ℚ] K A n :=
  ∑ i : Fin (n + 1), (-1 : ℚ) ^ i.val • Finsupp.lmapDomain ℚ ℚ (fun w ↦ w ∘ i.succAbove)

theorem del_single {n : ℕ} (w : Fin (n + 1) → A) (r : ℚ) :
    del n (Finsupp.single w r) =
      ∑ i : Fin (n + 1), (-1 : ℚ) ^ i.val • Finsupp.single (w ∘ i.succAbove) r := by
  simp only [del, LinearMap.sum_apply, LinearMap.smul_apply, Finsupp.lmapDomain_apply,
    Finsupp.mapDomain_single]

/-- Cone with vertex `a`. -/
def prepend (a : A) (n : ℕ) : K A n →ₗ[ℚ] K A (n + 1) :=
  Finsupp.lmapDomain ℚ ℚ (fun w ↦ Fin.cons a w)

theorem prepend_single (a : A) {n : ℕ} (w : Fin n → A) (r : ℚ) :
    prepend a n (Finsupp.single w r) = Finsupp.single (Fin.cons a w) r :=
  Finsupp.mapDomain_single

theorem del_prepend_zero (a : A) (c : K A 0) : del 0 (prepend a 0 c) = c := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy]
  | single w r =>
    rw [prepend_single, del_single, Fin.sum_univ_one]
    simp only [Fin.val_zero, pow_zero, one_smul]
    rw [Subsingleton.elim (Fin.cons a w ∘ (0 : Fin 1).succAbove) w]

theorem del_prepend (a : A) (n : ℕ) (c : K A (n + 1)) :
    del (n + 1) (prepend a (n + 1) c) = c - prepend a n (del n c) := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy =>
    simp only [map_add, hx, hy]
    abel
  | single w r =>
    rw [prepend_single, del_single, Fin.sum_univ_succ, del_single, map_sum]
    simp only [Fin.val_zero, pow_zero, one_smul, Fin.val_succ, pow_succ, mul_neg_one, neg_smul,
      Finset.sum_neg_distrib, map_smul, prepend_single, ← sub_eq_add_neg]
    have h0 : Fin.cons a w ∘ (0 : Fin (n + 2)).succAbove = w := by funext i; simp
    rw [h0]
    congr 1
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    have he : Fin.cons a w ∘ i.succ.succAbove = Fin.cons a (w ∘ i.succAbove) := by
      funext j
      cases j using Fin.cases <;> simp
    rw [he]

theorem del_del (n : ℕ) (c : K A (n + 2)) : del n (del (n + 1) c) = 0 := by
  induction n with
  | zero =>
    induction c using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
    | single w r =>
      rw [← Fin.cons_self_tail w, ← prepend_single, del_prepend, map_sub, del_prepend_zero,
        sub_self]
  | succ n ih =>
    induction c using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
    | single w r =>
      rw [← Fin.cons_self_tail w, ← prepend_single, del_prepend, map_sub, del_prepend, ih,
        map_zero, sub_zero, sub_self]


section Trace

section
variable [Fintype A]

private def tr {n : ℕ} (f : K A n →ₗ[ℚ] K A n) : ℚ :=
  ∑ w, f (Finsupp.single w 1) w

private theorem expand {m n : ℕ} (f : K A m →ₗ[ℚ] K A n) (c : K A m) (w : Fin n → A) :
    f c w = ∑ v, c v * f (Finsupp.single v 1) w := by
  conv_lhs => rw [← Finsupp.univ_sum_single c, map_sum, Finset.sum_apply']
  refine Finset.sum_congr rfl fun v _ ↦ ?_
  have he : Finsupp.single v (c v) = c v • Finsupp.single v (1 : ℚ) := by
    rw [Finsupp.smul_single, smul_eq_mul, mul_one]
  rw [he, map_smul, Finsupp.smul_apply, smul_eq_mul]

private theorem tr_comm {m n : ℕ} (f : K A m →ₗ[ℚ] K A n) (g : K A n →ₗ[ℚ] K A m) :
    tr (f.comp g) = tr (g.comp f) := by
  unfold tr
  simp only [LinearMap.comp_apply]
  simp_rw [expand f (g _), expand g (f _)]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun _ _ ↦ Finset.sum_congr rfl fun _ _ ↦ mul_comm _ _

end

/-- An augmentation-preserving chain endomorphism vanishing on tuples of length
`d + 2` has a nonzero diagonal coefficient in some positive length at most `d + 1`. -/
theorem diagonal [Finite A] (a : A) (d : ℕ) (F : ∀ n, K A n →ₗ[ℚ] K A n)
    (h0 : ∀ c, F 0 c = c)
    (hd : ∀ n, n ≤ d + 1 → ∀ c, del n (F (n + 1) c) = F n (del n c))
    (ht : ∀ c, F (d + 2) c = 0) :
    ∃ n ≤ d, ∃ w, F (n + 1) (Finsupp.single w 1) w ≠ 0 := by
  classical
  by_contra! h
  let := Fintype.ofFinite A
  let D (n : ℕ) := tr ((del n).comp ((F (n + 1)).comp (prepend a n)))
  have hD (n : ℕ) (hn : n ≤ d + 1) : D n ≠ 0 := by
    induction n with
    | zero =>
      simp [D, tr, hd 0 hn, del_prepend_zero, h0]
    | succ n ih =>
      apply ne_of_eq_of_ne _ (neg_ne_zero.mpr (ih (by omega)))
      dsimp only [D]
      rw [tr_comm (del n)]
      unfold tr
      rw [← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl fun w _ ↦ ?_
      simp only [LinearMap.comp_apply, hd (n + 1) hn, del_prepend, map_sub, Finsupp.sub_apply,
        h n (by omega) w, zero_sub]
  apply hD (d + 1) le_rfl
  simp [D, tr, ht]

end Trace

end TopologyByExample.CWComplexes.Lefschetz
