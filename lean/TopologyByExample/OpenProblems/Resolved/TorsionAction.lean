/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.AffineProfile
public import TopologyByExample.OpenProblems.Resolved.ProjectiveAction
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.AlgebraicCard
import Mathlib.RingTheory.IntegralClosure.IsIntegral.Basic
import Mathlib.RingTheory.Finiteness.Cardinality
import Mathlib.Tactic.Ring

/-!
# Torsion actions on the affine and projective lines

Work over the algebraic closure of the field with three elements. A matrix
representing a projective permutation has coefficients in a finite subalgebra.
All positive powers still have representatives over that same algebra, so the
permutation has finite order. This is the finite-subalgebra argument used for
general linear groups in HomeomorphismProfilesPart05, applied here directly
to projective graphs. Affine permutations inherit periodicity by fixing infinity.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.TorsionAction

open ProjectiveAction

/-- Characteristic three lets the quadratic formula handle fixed points. -/
abbrev F := AlgebraicClosure (ZMod 3)

theorem countable_field : Countable F := by
  apply countable_univ_iff.mp
  exact (Algebraic.countable (ZMod 3) _).mono fun x _ ↦ Algebra.IsAlgebraic.isAlgebraic x

theorem two_ne : NeZero (2 : F) := by
  have h : (2 : ZMod 3) ≠ 0 := by decide
  constructor
  intro he
  apply h
  apply (algebraMap (ZMod 3) F).injective
  rw [map_ofNat, map_zero, he]

private theorem period_of_eq {G : Type} [Group G] {g : G} {m n : ℕ} (hlt : m < n)
    (h : g ^ m = g ^ n) : ∃ k : ℕ, 0 < k ∧ g ^ k = 1 := by
  refine ⟨n - m, Nat.sub_pos_of_lt hlt, mul_left_cancel (a := g ^ m) ?_⟩
  rw [← pow_add, Nat.add_sub_of_le hlt.le, mul_one, h]

/-- Every projective permutation is periodic. -/
theorem projective_period (g : projective F) : ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := by
  classical
  obtain ⟨a, b, c, d, hd, he⟩ := g.property
  let s : Finset F := {a, b, c, d}
  let R := Algebra.adjoin (ZMod 3) (s : Set F)
  have : Module.Finite (ZMod 3) R := by
    have hint : ∀ x ∈ s, IsIntegral (ZMod 3) x := fun x _ ↦
      (Algebra.IsAlgebraic.isAlgebraic (R := ZMod 3) x).isIntegral
    have : IsNoetherian (ZMod 3) R := isNoetherian_adjoin_finset s hint
    exact Module.IsNoetherian.finite (ZMod 3) R
  have : Finite R := Module.finite_of_finite (ZMod 3)
  let a' : R := ⟨a, Algebra.subset_adjoin (by simp [s])⟩
  let b' : R := ⟨b, Algebra.subset_adjoin (by simp [s])⟩
  let c' : R := ⟨c, Algebra.subset_adjoin (by simp [s])⟩
  let d' : R := ⟨d, Algebra.subset_adjoin (by simp [s])⟩
  have h (n : ℕ) : ∃ A B C D : R, A.val * D.val - B.val * C.val ≠ 0 ∧
      ∀ x, graph A.val B.val C.val D.val x ((g ^ n).val x) := by
    induction n with
    | zero =>
      rw [pow_zero]
      refine ⟨1, 0, 0, 1, ?_, fun x ↦ ?_⟩
      · change (1 : F) * 1 - 0 * 0 ≠ 0
        simp
      · change graph 1 0 0 1 x x
        simp [graph, mul_comm]
    | succ n ih =>
      obtain ⟨A, B, C, D, hn, hn'⟩ := ih
      rw [pow_succ']
      refine ⟨a' * A + b' * C, a' * B + b' * D, c' * A + d' * C, c' * B + d' * D,
        ?_, fun x ↦ compose (hn' x) (he _)⟩
      change (a * A.val + b * C.val) * (c * B.val + d * D.val) -
        (a * B.val + b * D.val) * (c * A.val + d * C.val) ≠ 0
      convert mul_ne_zero hd hn using 1
      ring
  choose A B C D hdet hp using h
  obtain ⟨m, n, hmn, h⟩ := Finite.exists_ne_map_eq_of_infinite
    (fun n ↦ (A n, B n, C n, D n))
  have heq : g ^ m = g ^ n := by
    simp only [Prod.mk.injEq] at h
    refine Subtype.ext (Equiv.ext fun x ↦ graph_unique (hdet m) (hp m x) ?_)
    rw [h.1, h.2.1, h.2.2.1, h.2.2.2]
    exact hp n x
  rcases lt_or_gt_of_ne hmn with hlt | hlt
  · exact period_of_eq hlt heq
  · exact period_of_eq hlt heq.symm

/-- An affine permutation inherits a period from its projective extension. -/
theorem affine_period (g : AffineProfile.affine F) : ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := by
  obtain ⟨a, b, ha, he⟩ := g.property
  let p := lin a b ha
  obtain ⟨n, hn, hp⟩ := projective_period p
  have h (m : ℕ) (x : F) : p ^ m • some x = some ((g ^ m).val x) := by
    induction m with
    | zero => rw [pow_zero, pow_zero, one_smul]; rfl
    | succ m ih =>
      rw [pow_succ', pow_succ', mul_smul, ih]
      change some (a * (g ^ m).val x + b) = some (g.val ((g ^ m).val x))
      rw [he]
  refine ⟨n, hn, Subtype.ext (Equiv.ext fun x ↦ Option.some.inj ?_)⟩
  change some ((g ^ n).val x) = some x
  rw [← h, hp, one_smul]

end TopologyByExample.OpenProblems.Resolved.TorsionAction
