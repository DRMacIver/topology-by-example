/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWWedgeBase
public import TopologyByExample.Theorems.FiniteSumMarker
public import TopologyByExample.Theorems.ProjectionEuler
import TopologyByExample.Theorems.HSpaceEulerCharacteristic

/-!
# Prescribing Euler characteristic by repeating summands

A figure-eight and a point contribute opposite units to the Euler characteristic.
Include at least one of each so that changing their multiplicities has no effect on
properties governed by conjunction or disjunction under disjoint sums. Interchanging
two copies of the result gives a fixed-point-free homeomorphism while preserving
vanishing of the Euler characteristic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.IndependentProjection

open CWComplexes

universe u

/-- Finite generation of total integral homology gives finite-dimensional total
rational homology. -/
theorem finiteRationalHomology_of_fg {X : Type*} [TopologicalSpace X]
    (h : FinitelyGeneratedHomologySpace X) : FiniteRationalHomology X := by
  obtain ⟨_, he⟩ := hasEulerOver_of_fg (X := X)
  exact ⟨Filter.eventually_atTop.mp he.bounded, he.finite⟩

/-- The figure-eight has Betti numbers one and two in degrees zero and one. -/
theorem hasEuler_figureEight : HasEuler FigureEight (-1) := by
  have hf := finiteRationalHomology_of_fg (X := FigureEight) Bouquet.finitelyGeneratedHomologySpace
  refine ⟨2, fun _ hn ↦ Bouquet.singularHomology_ge_two_subsingleton ℚ hn, hf.2, ?_⟩
  rw [Finset.sum_range_succ, Finset.sum_range_one,
    (pathConnectedSingularHomologyZeroEquiv ℚ (X := FigureEight)).finrank_eq,
    Module.finrank_self, Bouquet.finrank_singularHomology_rat_one_figureEight]
  norm_num

/-- A point contributes one to the Euler characteristic. -/
theorem hasEuler_unit : HasEuler Unit 1 := by
  have := contractible_acyclic (X := Unit)
  have hf := finiteRationalHomology_of_fg (X := Unit) acyclic_finitelyGeneratedHomology
  refine ⟨1, fun _ hn ↦ contractible_singularHomology_subsingleton ℚ hn, hf.2, ?_⟩
  rw [Finset.sum_range_one, (pathConnectedSingularHomologyZeroEquiv ℚ (X := Unit)).finrank_eq,
    Module.finrank_self, pow_zero, Nat.cast_one, one_mul]

/-- The disjoint sum of `n + 1` copies of `X`, formed by binary sums starting from `X`. -/
@[expose] def positiveCopies (X : Type u) [TopologicalSpace X] : ℕ → TopCat.{u}
  | 0 => TopCat.of X
  | n + 1 => TopCat.of (positiveCopies X n ⊕ X)

/-- Euler characteristic counts the summand with its multiplicity. -/
theorem HasEuler.copies {X : Type*} [TopologicalSpace X] {z : ℤ} (h : HasEuler X z) (n : ℕ) :
    HasEuler (positiveCopies X n) (((n : ℤ) + 1) * z) := by
  induction n with
  | zero =>
    rw [Nat.cast_zero, zero_add, one_mul]
    exact h
  | succ n ih =>
    rw [Nat.cast_succ, add_mul, one_mul]
    exact ih.sum h

variable {X : Type} [TopologicalSpace X]

/-- Adjoining positive numbers of figure-eights and points realises any integer
as Euler characteristic, even when the initial space is empty. -/
theorem exists_euler_correction (h : FinitelyGeneratedHomologySpace X) (z : ℤ) :
    ∃ m n : ℕ, HasEuler (X ⊕ (positiveCopies FigureEight m ⊕ positiveCopies Unit n)) z := by
  obtain ⟨a, ha⟩ := exists_hasEuler_iff.mpr (finiteRationalHomology_of_fg h)
  refine ⟨(a - z).toNat, (z - a).toNat, ?_⟩
  have he := ha.sum ((hasEuler_figureEight.copies (a - z).toNat).sum
    (hasEuler_unit.copies (z - a).toNat))
  rw [mul_neg_one, mul_one] at he
  convert he using 1
  omega

namespace SumCoordinates

variable {ι : Type*} (p : SumCoordinates ι) [Nonempty X]

/-- A positive number of copies leaves every disjunctive property unchanged. -/
theorem copies (hx : p.admissible X) (n : ℕ) :
    Nonempty (positiveCopies X n) ∧ p.admissible (positiveCopies X n) ∧
      ∀ i, p.changed (positiveCopies X n) i ↔ p.changed X i := by
  induction n with
  | zero => exact ⟨‹Nonempty X›, hx, fun _ ↦ Iff.rfl⟩
  | succ n ih =>
    obtain ⟨ne, ha, hc⟩ := ih
    refine ⟨ne.map (Sum.inl (β := X)), p.closed _ _ ha hx, fun i ↦ ?_⟩
    exact (p.sum_iff _ _ ha hx i).trans (by rw [hc i, or_self])

/-- The disjunctive properties of the enlarged space depend only on the three
summands, independently of the two positive multiplicities. -/
theorem euler_correction (hx : p.admissible X) (hf : p.admissible FigureEight)
    (hu : p.admissible Unit) (m n : ℕ) :
    p.admissible (X ⊕ (positiveCopies FigureEight m ⊕ positiveCopies Unit n)) ∧
      ∀ i, p.changed (X ⊕ (positiveCopies FigureEight m ⊕ positiveCopies Unit n)) i ↔
        p.changed X i ∨ p.changed FigureEight i ∨ p.changed Unit i := by
  obtain ⟨nf, af, cf⟩ := p.copies hf m
  obtain ⟨nu, au, cu⟩ := p.copies hu n
  have ha := p.closed _ _ af au
  refine ⟨p.closed _ _ hx ha, fun i ↦ ?_⟩
  rw [p.sum_iff _ _ hx ha, p.sum_iff _ _ af au, cf, cu]

/-- Choose either truth value for vanishing Euler characteristic while excluding
the homeomorphism fixed point property and keeping all the disjunctive properties
of the sum of one copy of each space. -/
theorem realise_euler_without_hfpp (hx : p.admissible X) (hf : p.admissible FigureEight)
    (hu : p.admissible Unit) (h : FinitelyGeneratedHomologySpace X) (Q : Prop) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), p.admissible Y ∧
      ¬ HomeomorphismFixedPointProperty Y ∧ (EulerCharacteristicZeroSpace Y ↔ Q) ∧
      ∀ i, p.changed Y i ↔ p.changed X i ∨ p.changed FigureEight i ∨ p.changed Unit i := by
  classical
  obtain ⟨m, n, he⟩ := exists_euler_correction h (if Q then 0 else 1)
  obtain ⟨ha, hc⟩ := p.euler_correction hx hf hu m n
  let Z := X ⊕ (positiveCopies FigureEight m ⊕ positiveCopies Unit n)
  refine ⟨Z ⊕ Z, inferInstance, p.closed Z Z ha ha, not_hfpp_double Z, ?_, fun i ↦ ?_⟩
  · rw [euler_double_iff, ← hasEuler_zero_iff]
    constructor
    · intro hz
      by_contra hn
      exact one_ne_zero ((ite_eq_right hn).symm.trans (he.unique hz))
    · intro hq
      rwa [ite_eq_left hq] at he
  · rw [p.sum_iff Z Z ha ha, or_self]
    exact hc i

end SumCoordinates

end TopologyByExample.IndependentProjection
