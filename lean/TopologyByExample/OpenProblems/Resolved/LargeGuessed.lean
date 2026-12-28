/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LargeFamily
public import Mathlib.Algebra.MvPolynomial.Cardinal
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Analysis.Real.Cardinality

/-!
# A ladder family which treats all sequences of polynomials

The ladders and codes are taken from a guessing sequence. The resulting ladder family has the
following property: for all polynomials pₙ whose truncations are pairwise disjoint, and for all
nonempty sets given by polynomials q(ξ, n) on which these truncations vanish, there is a member of
the family built from the functions pₙ and from coordinates ζₙ such that the open sets with the
polynomials q(ζₙ, n) for n ∈ M and for n ∉ M are not separated.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set unitInterval Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LargeIndecomposable

variable {Ω Λ : Type} [LinearOrder Ω]

omit [LinearOrder Ω] in
/-- Every sequence of disjoint functions and nonempty open sets is treated by some member. -/
def Guessing (g : Ω → (Ω → I) → ℝ) : Prop :=
  ∀ (p : ℕ → MvPolynomial (Ω × Bool) ℝ) (q : Ω → ℕ → MvPolynomial (Ω × Bool) ℝ) (ν : Ω → ℕ → Bool),
    (∀ n m, n ≠ m → ∀ x, cut (val g (p n) x) = 0 ∨ cut (val g (p m) x) = 0) →
    (∀ ξ n, (Pos g (q ξ n)).Nonempty) →
    (∀ ξ n m, ∀ x ∈ Pos g (q ξ n), cut (val g (p m) x) = 0) →
    ∃ (α : Ω) (ζ : ℕ → Ω) (M : Set ℕ),
      (∀ n ∈ M, ∀ x, cut (val g (p n) x) ≠ 0 →
        g α x = cut (val g (p n) x) * dir (ν (ζ n) n) (x (ζ n))) ∧
      (∀ x, (∀ n ∈ M, cut (val g (p n) x) = 0) → g α x = 0) ∧
      Near g univ (⋃ n ∈ M, Pos g (q (ζ n) n)) (⋃ n ∈ Mᶜ, Pos g (q (ζ n) n))

/-- There are few polynomials in the members with index in an initial segment. -/
theorem LongOrder.mk_poly_le (hΩ : LongOrder Ω Λ) (ξ : Ω) :
    #(MvPolynomial {i : Ω × Bool | i.1 ≤ ξ} ℝ) ≤ #Λ := by
  have h1 := hΩ.aleph0_le
  have h2 : #{i : Ω × Bool | i.1 ≤ ξ} ≤ #(Iic ξ × Bool) :=
    mk_le_of_injective (f := fun i => ((⟨i.val.1, i.property⟩ : Iic ξ), i.val.2)) fun i j hij =>
      Subtype.ext (Prod.ext (Subtype.ext_iff.mp (Prod.ext_iff.mp hij).1)
        (Prod.ext_iff.mp hij).2)
  refine MvPolynomial.cardinalMk_le_max.trans (max_le (max_le ?_ (h2.trans ?_)) h1)
  · rw [mk_real]
    exact hΩ.continuum_le
  · rw [mk_prod, lift_id, lift_id]
    exact mul_le_of_le h1 (hΩ.mk_Iic_le ξ) ((lt_aleph0_of_finite Bool).le.trans h1)

theorem LongOrder.mk_le (hΩ : LongOrder Ω Λ) : #Λ ≤ #Ω := by
  have := hΩ.nontrivial
  refine (cantor _).le.trans (le_trans ?_ hΩ.power)
  rw [← power_def]
  exact power_le_power_right (two_le_iff_one_lt.mpr (one_lt_iff_nontrivial.mpr this))

theorem LongOrder.mk_codes_le (hΩ : LongOrder Ω Λ) : #(ℕ → Code Ω) ≤ #Ω := by
  have h0 := hΩ.aleph0_le_mk
  have h1 : #(MvPolynomial (Ω × Bool) ℝ) ≤ #Ω := by
    refine MvPolynomial.cardinalMk_le_max.trans (max_le (max_le ?_ ?_) h0)
    · rw [mk_real]
      exact hΩ.continuum_le.trans hΩ.mk_le
    · rw [mk_prod, lift_id, lift_id]
      exact mul_le_of_le h0 le_rfl ((lt_aleph0_of_finite Bool).le.trans h0)
  have h2 : #(Code Ω) ≤ #Ω := by
    rw [mk_prod, mk_prod]
    simp only [lift_id]
    exact mul_le_of_le h0 h1 (mul_le_of_le h0 h1 ((lt_aleph0_of_finite Bool).le.trans h0))
  obtain ⟨f⟩ : Nonempty (Code Ω ↪ Ω) := h2
  obtain ⟨e⟩ : Nonempty (ℕ ↪ Λ) := by
    rw [← Cardinal.le_def, mk_nat]
    exact hΩ.aleph0_le
  refine le_trans ?_ hΩ.power
  have := hΩ.nontrivial
  exact (mk_le_of_injective f.injective.comp_left).trans
    (mk_le_of_injective (Function.extend_injective e.injective
      (fun _ => Classical.arbitrary Ω)))

/-- There is a ladder family which treats every sequence of codes. -/
theorem LongOrder.exists_guessing [WellFoundedLT Ω] (hΩ : LongOrder Ω Λ) :
    ∃ (η : Ω → ℕ → Ω) (g : Ω → (Ω → I) → ℝ), LadderFam η g ∧ Guessing g := by
  classical
  have : Nonempty Ω := hΩ.nontrivial.to_nonempty
  obtain ⟨η, G, hG⟩ := hΩ.exists_guess hΩ.mk_codes_le
  obtain ⟨g, hg, hbuilt⟩ := exists_family η fun α n => G α (η α n) n
  refine ⟨η, g, hg, fun p q ν hp hq hpq => ?_⟩
  have hsmall (s : ℕ → Finset (Ω × Bool)) : #(Σ n, s n) ≤ #Λ :=
    (mk_le_aleph0 (α := Σ n, s n)).trans hΩ.aleph0_le
  choose h _ hh using fun ξ => hΩ.exists_bound (hsmall fun n => (q ξ n).vars) (fun i => i.2.val.1)
    (Classical.arbitrary Ω)
  obtain ⟨a, _, ha⟩ := hΩ.exists_bound (hsmall fun n => (p n).vars) (fun i => i.2.val.1)
    (Classical.arbitrary Ω)
  obtain ⟨α, haα, hα, hl, hW⟩ := hG (fun ξ n => (p n, q ξ n, ν ξ n)) h a
  have hc (n : ℕ) : G α (η α n) n = (p n, q (η α n) n, ν (η α n) n) :=
    congrFun (hW _ (hl.lt n)) n
  have hcond : Cond g α (η α) fun n => G α (η α n) n := by
    simp only [hc]
    exact {
      ladder := hl
      bound := ⟨a, haα, fun n i hi => ha ⟨n, i, hi⟩⟩
      disj := hp
      within := fun n i hi => (hh _ ⟨n, i, hi⟩).trans (hα _ (hl.lt n))
      nonempty := fun n => hq _ n
      zero := fun n m x hx => hpq _ n m x hx }
  obtain ⟨M, h1, h2⟩ := hbuilt α hcond
  refine ⟨α, η α, M, fun n hn x hx => ?_, fun x hx => ?_, ?_⟩
  · have h3 := h1.value n hn x
    simp only [bump, hc] at h3
    exact h3 hx
  · have h3 := h1.zero x
    simp only [bump, hc] at h3
    exact h3 hx
  · simpa only [Part, hc] using h2

end TopologyByExample.OpenProblems.Resolved.LargeIndecomposable
