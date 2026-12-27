/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Polynomial.Monic
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Algebra.Ring.GeomSum

/-!
# Leading terms of differences of powers

For monic polynomials of the same degree the geometric sum
appearing in a difference of powers has predictable leading term.
This controls the effect of repeated powering on a difference.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Polynomial Finset

namespace TopologyByExample

variable {R : Type*} [CommRing R] {P Q : R[X]} {d : ℕ}

/-- The polynomial factor multiplying the difference of the inputs
in a difference of powers. It is defined even for coincident inputs. -/
noncomputable def powerDifferenceFactor (P Q : R[X]) (d : ℕ) : R[X] :=
  ∑ i ∈ range d, P ^ i * Q ^ (d - 1 - i)

/-- The geometric sum identity in polynomial form. -/
theorem powerDifferenceFactor_mul (P Q : R[X]) (d : ℕ) :
    powerDifferenceFactor P Q d * (P - Q) = P ^ d - Q ^ d :=
  geom_sum₂_mul P Q d

/-- The difference factor has leading coefficient the exponent
and degree the original common degree times one less than the exponent. -/
theorem degree_powerDifferenceFactor
    (hp : P.Monic) (hq : Q.Monic) (he : P.natDegree = Q.natDegree) (hd : (d : R) ≠ 0) :
    (powerDifferenceFactor P Q d).natDegree = P.natDegree * (d - 1) ∧
      (powerDifferenceFactor P Q d).leadingCoeff = d := by
  let f (i : ℕ) := P ^ i * Q ^ (d - 1 - i)
  let D := P.natDegree * (d - 1)
  have hm (i : ℕ) : (f i).Monic := (hp.pow _).mul (hq.pow _)
  have hn (i : ℕ) (hi : i ∈ range d) : (f i).natDegree = D := by
    have hil := mem_range.mp hi
    unfold f D
    rw [(hp.pow i).natDegree_mul (hq.pow _), hp.natDegree_pow, hq.natDegree_pow, ← he]
    rw [← Nat.add_mul, show i + (d - 1 - i) = d - 1 by omega, Nat.mul_comm]
  have hc : (powerDifferenceFactor P Q d).coeff D = d := by
    change (∑ i ∈ range d, f i).coeff D = _
    rw [← lcoeff_apply, map_sum]
    calc
      _ = ∑ _i ∈ range d, (1 : R) := Finset.sum_congr rfl fun i hi ↦ by
        rw [lcoeff_apply, ← hn i hi]
        exact (hm i).leadingCoeff
      _ = _ := by simp
  have hb : (powerDifferenceFactor P Q d).natDegree ≤ D :=
    natDegree_sum_le_of_forall_le _ f (fun i hi ↦ (hn i hi).le)
  have hdeg := natDegree_eq_of_le_of_coeff_ne_zero hb (hc ▸ hd)
  exact ⟨hdeg, by rw [leadingCoeff, hdeg]; exact hc⟩

/-- The leading coefficient of the difference scales linearly
with the power whenever the exponent is nonzero in the ring. -/
theorem leadingCoeff_sub_pow_of_monic [IsDomain R]
    (hp : P.Monic) (hq : Q.Monic) (he : P.natDegree = Q.natDegree) (hd : (d : R) ≠ 0) :
    (P ^ d - Q ^ d).leadingCoeff = d * (P - Q).leadingCoeff := by
  rw [← powerDifferenceFactor_mul, leadingCoeff_mul, (degree_powerDifferenceFactor hp hq he hd).2]

end TopologyByExample
