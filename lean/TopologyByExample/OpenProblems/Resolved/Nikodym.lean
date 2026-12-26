/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SlidingHump

/-!
# The uniform boundedness theorem of Nikodým for bounded sequences

A sequence of bounded linear functionals on the space of bounded sequences which is bounded at each
indicator function is bounded in norm. This is the theorem of Nikodým for the algebra of all sets of
natural numbers. The proof is a sliding hump argument.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


@[expose] public section

open Set
open scoped BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Resolved.BetaNatOperators

theorem ind_join {E : ℕ → Set ℕ} (hE : Pairwise fun i j ↦ Disjoint (E i) (E j)) (F : Finset ℕ) :
    ind (join E F) = ∑ j ∈ F, ind (E j) := by
  classical
  induction F using Finset.induction_on with
  | empty =>
    have : join E ((∅ : Finset ℕ) : Set ℕ) = ∅ := by simp [join]
    rw [this, ind_empty, Finset.sum_empty]
  | insert a s ha ih =>
    have h1 : join E ((insert a s : Finset ℕ) : Set ℕ) = E a ∪ join E s := by simp [join]
    have h2 : Disjoint (E a) (join E s) :=
      disjoint_iUnion₂_right.2 fun j hj ↦ hE fun h ↦ ha (h ▸ Finset.mem_coe.1 hj)
    rw [h1, ind_union h2, ih, Finset.sum_insert ha]

theorem abs_join_le {E : ℕ → Set ℕ} (hE : Pairwise fun i j ↦ Disjoint (E i) (E j)) (F : Finset ℕ)
    (ψ : (ℕ →ᵇ ℝ) →L[ℝ] ℝ) : |ψ (ind (join E F))| ≤ ∑ j ∈ F, |ψ (ind (E j))| := by
  rw [ind_join hE, map_sum]
  exact Finset.abs_sum_le_sum_abs _ _

/-- The values of the functionals at the subsets of `R` are unbounded. -/
def Unb (μ : ℕ → (ℕ →ᵇ ℝ) →L[ℝ] ℝ) (R : Set ℕ) : Prop :=
  ∀ K : ℝ, ∃ F ⊆ R, ∃ n, K < |μ n (ind F)|

theorem Unb.split {μ : ℕ → (ℕ →ᵇ ℝ) →L[ℝ] ℝ} {R : Set ℕ} (h : Unb μ R) (F : Set ℕ) :
    Unb μ (R ∩ F) ∨ Unb μ (R \ F) := by
  by_contra! hcon
  obtain ⟨h1, h2⟩ := hcon
  simp only [Unb, not_forall, not_exists, not_and, not_lt] at h1 h2
  obtain ⟨K₁, h1⟩ := h1
  obtain ⟨K₂, h2⟩ := h2
  obtain ⟨G, hG, n, hn⟩ := h (K₁ + K₂)
  have h3 : G = G ∩ F ∪ G \ F := (inter_union_sdiff G F).symm
  have h4 : Disjoint (G ∩ F) (G \ F) := disjoint_sdiff_inter.symm
  have h5 := h1 (G ∩ F) (inter_subset_inter_left _ hG) n
  have h6 := h2 (G \ F) (sdiff_subset_sdiff_left hG) n
  rw [h3, ind_union h4, map_add] at hn
  have := abs_add_le (μ n (ind (G ∩ F))) (μ n (ind (G \ F)))
  linarith

theorem Unb.exists_step {μ : ℕ → (ℕ →ᵇ ℝ) →L[ℝ] ℝ}
    (hμ : ∀ A, ∃ B, ∀ n, |μ n (ind A)| ≤ B) {R : Set ℕ} (h : Unb μ R) (K : ℝ) :
    ∃ E ⊆ R, ∃ n, K < |μ n (ind E)| ∧ Unb μ (R \ E) := by
  obtain ⟨S, hS⟩ := hμ R
  have hS0 : 0 ≤ S := (abs_nonneg _).trans (hS 0)
  obtain ⟨F, hF, n, hn⟩ := h (K + S)
  rcases h.split F with h1 | h1
  · refine ⟨R \ F, sdiff_subset, n, ?_, by rwa [sdiff_sdiff_right_self]⟩
    have h2 : ind R = ind F + ind (R \ F) := by
      rw [← ind_union disjoint_sdiff_right, union_sdiff_cancel hF]
    have h3 := hS n
    rw [h2, map_add] at h3
    have h4 := abs_sub_abs_le_abs_sub (μ n (ind F)) (-(μ n (ind (R \ F))))
    rw [abs_neg, sub_neg_eq_add] at h4
    linarith
  · exact ⟨F, hF, n, by linarith, h1⟩

/-- A sequence of functionals which is bounded at each set is uniformly bounded at the sets. -/
theorem exists_uniform_bound {μ : ℕ → (ℕ →ᵇ ℝ) →L[ℝ] ℝ}
    (hμ : ∀ A, ∃ B, ∀ n, |μ n (ind A)| ≤ B) : ∃ B, ∀ n A, |μ n (ind A)| ≤ B := by
  by_contra! hcon
  have h0 : Unb μ univ := fun K ↦ by
    obtain ⟨n, A, h⟩ := hcon K
    exact ⟨A, subset_univ _, n, h⟩
  let St := {p : Set ℕ × ℝ // Unb μ p.1}
  choose C hC using hμ
  choose e he n hn hu using fun p : St ↦ p.property.exists_step (fun A ↦ ⟨C A, hC A⟩) p.val.2
  let s : ℕ → St := fun k ↦ Nat.rec ⟨(univ, 0), h0⟩
    (fun _ p ↦ ⟨(p.val.1 \ e p, p.val.2 + 1 + C (e p)), hu p⟩) k
  have hs (k) : (s (k + 1)).val = ((s k).val.1 \ e (s k), (s k).val.2 + 1 + C (e (s k))) := rfl
  let E (k : ℕ) : Set ℕ := e (s k)
  have hanti : Antitone fun k ↦ (s k).val.1 := antitone_nat_of_succ_le fun k ↦ by
    rw [hs]
    exact sdiff_subset
  have hlt {i j : ℕ} (hij : i < j) : Disjoint (E i) (E j) := by
    refine disjoint_left.2 fun x hx hx' ↦ ?_
    have h1 : x ∈ (s (i + 1)).val.1 := hanti (Nat.succ_le_of_lt hij) (he _ hx')
    rw [hs] at h1
    exact h1.2 hx
  have hE : Pairwise fun i j ↦ Disjoint (E i) (E j) := fun i j hij ↦
    (lt_or_gt_of_ne hij).elim hlt fun h ↦ (hlt h).symm
  have hK (k : ℕ) : (s k).val.2 = k + ∑ j ∈ Finset.range k, C (E j) := by
    induction k with
    | zero => simp [s]
    | succ k ih =>
      rw [hs, Finset.sum_range_succ, ih]
      push_cast
      ring
  obtain ⟨A, hA⟩ := exists_hump (fun k ↦ μ (n (s k))) hE (fun k ↦ (k : ℝ)) one_pos fun F ↦ by
    refine ⟨F.sup id + 1, fun k hk ↦ ?_⟩
    have h1 := hn (s k)
    rw [hK] at h1
    have h2 : ∑ j ∈ F, |μ (n (s k)) (ind (E j))| ≤ ∑ j ∈ Finset.range k, C (E j) := by
      refine (Finset.sum_le_sum fun j _ ↦ hC (E j) (n (s k))).trans
        (Finset.sum_le_sum_of_subset_of_nonneg (fun j hj ↦ Finset.mem_range.2 ?_) fun j _ _ ↦
          (abs_nonneg _).trans (hC (E j) 0))
      exact (Nat.lt_succ_of_le (Finset.le_sup (f := id) hj)).trans_le hk
    have h3 := abs_join_le hE F (μ (n (s k)))
    change _ < |μ (n (s k)) (ind (E k))| at h1
    linarith
  obtain ⟨m, hm⟩ := exists_nat_gt (C A + 1)
  obtain ⟨k, hk, h1⟩ := hA m
  have h2 := hC A (n (s k))
  have h3 : (m : ℝ) ≤ k := Nat.cast_le.2 hk
  linarith

/-- A functional which is at most `B` at the sets is at most `3 * B` on the unit ball. -/
theorem abs_le_of_sets (ψ : (ℕ →ᵇ ℝ) →L[ℝ] ℝ) {B : ℝ} (hB : ∀ A, |ψ (ind A)| ≤ B)
    (f : ℕ →ᵇ ℝ) (hf : ∀ n, |f n| ≤ 1) : |ψ f| ≤ 3 * B := by
  have h1 (j : ℕ) : ∀ g : ℕ →ᵇ ℝ, (∀ n, 0 ≤ g n ∧ g n ≤ 1) → |ψ g| ≤ B + ‖ψ‖ / 2 ^ j := by
    induction j with
    | zero =>
      intro g hg
      have h2 : ‖g‖ ≤ 1 := (BoundedContinuousFunction.norm_le zero_le_one).2 fun n ↦ by
        rw [Real.norm_eq_abs, abs_of_nonneg (hg n).1]
        exact (hg n).2
      have h3 := (ψ.le_opNorm g).trans (mul_le_of_le_one_right (norm_nonneg _) h2)
      rw [Real.norm_eq_abs] at h3
      have := (abs_nonneg _).trans (hB ∅)
      rw [pow_zero, div_one]
      linarith
    | succ j ih =>
      intro g hg
      let A : Set ℕ := {n | 1 / 2 ≤ g n}
      let g' : ℕ →ᵇ ℝ := (2 : ℝ) • g - ind A
      have h2 := ih g' fun n ↦ by
        have h3 : g' n = 2 * g n - ind A n := rfl
        by_cases hn : n ∈ A
        · have : 1 / 2 ≤ g n := hn
          rw [h3, ind_of_mem hn]
          constructor <;> linarith [(hg n).2]
        · have : g n < 1 / 2 := not_le.1 hn
          rw [h3, ind_of_notMem hn]
          constructor <;> linarith [(hg n).1]
      have h3 : ψ g' = 2 * ψ g - ψ (ind A) := by simp [g']
      have h4 : ψ g = (ψ g' + ψ (ind A)) / 2 := by rw [h3]; ring
      have h5 := abs_add_le (ψ g') (ψ (ind A))
      have h6 := hB A
      rw [h4, abs_div, abs_two, pow_succ]
      have h7 : ‖ψ‖ / (2 ^ j * 2) = ‖ψ‖ / 2 ^ j / 2 := by rw [div_div]
      rw [h7]
      linarith
  have h2 (g : ℕ →ᵇ ℝ) (hg : ∀ n, 0 ≤ g n ∧ g n ≤ 1) : |ψ g| ≤ B := by
    refine le_of_forall_pos_le_add fun ε hε ↦ ?_
    obtain ⟨j, hj⟩ := exists_nat_gt (‖ψ‖ / ε)
    refine (h1 j g hg).trans (add_le_add_right ?_ _)
    rw [div_le_iff₀ (by positivity)]
    have h3 : (j : ℝ) ≤ 2 ^ j := by exact_mod_cast (Nat.lt_two_pow_self (n := j)).le
    rw [div_lt_iff₀ hε] at hj
    nlinarith
  let g : ℕ →ᵇ ℝ := (1 / 2 : ℝ) • (f + ind univ)
  have h3 := h2 g fun n ↦ by
    have h4 : g n = 1 / 2 * (f n + ind univ n) := rfl
    have := abs_le.1 (hf n)
    rw [h4, ind_of_mem (mem_univ n)]
    constructor <;> linarith [this.1, this.2]
  have h4 : ψ g = 1 / 2 * (ψ f + ψ (ind univ)) := by
    simp only [g, map_smul, map_add, smul_eq_mul]
  have h5 : ψ f = 2 * ψ g - ψ (ind univ) := by rw [h4]; ring
  have h6 := abs_sub (2 * ψ g) (ψ (ind univ))
  rw [abs_mul, abs_two] at h6
  rw [h5]
  linarith [hB univ]

/-- **Nikodým's theorem** for the algebra of all sets of natural numbers. -/
theorem nikodym {μ : ℕ → (ℕ →ᵇ ℝ) →L[ℝ] ℝ} (hμ : ∀ A, ∃ B, ∀ n, |μ n (ind A)| ≤ B) :
    ∃ M, ∀ n (f : ℕ →ᵇ ℝ), (∀ k, |f k| ≤ 1) → |μ n f| ≤ M := by
  obtain ⟨B, hB⟩ := exists_uniform_bound hμ
  exact ⟨3 * B, fun n f hf ↦ abs_le_of_sets (μ n) (hB n) f hf⟩

end TopologyByExample.OpenProblems.Resolved.BetaNatOperators

end
