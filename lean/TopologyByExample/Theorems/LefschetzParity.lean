/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.LefschetzPart02
public import TopologyByExample.Theorems.SparseTwin029
import TopologyByExample.Theorems.FiniteComponentRange
import TopologyByExample.Theorems.IntegralBettiAction

/-!
# The parity of the Lefschetz number in small ranks

If all rational Betti numbers are at most one, the traces of a self-homotopy
equivalence agree with the ranks modulo two, provided integral homology is
finitely generated. On a compact CW complex of odd Euler characteristic every
such map has a fixed point. A homotopy left inverse already suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Filter Module

namespace TopologyByExample.CWComplexes

variable {X : Type*} [TopologicalSpace X] {z : ℤ}

/-- Rational homology of rank one in degree zero detects nonempty path connectedness. -/
theorem pathConnectedSpace_of_zeroth_betti_one
    (hd : finrank ℚ (SingularHomology ℚ X 0) = 1) : PathConnectedSpace X := by
  have hf := finite_of_finrank_pos (zero_lt_one.trans_eq hd.symm)
  have := FiniteComponentRange.finite_of_finiteH0 ℚ hf
  let : Fintype (ZerothHomotopy X) := Fintype.ofFinite _
  rw [(singularHomologyZeroEquivFinsupp ℚ X).finrank_eq, finrank_finsupp_self] at hd
  obtain ⟨p, hp⟩ := Fintype.card_eq_one_iff.mp hd
  exact pathConnectedSpace_iff_zerothHomotopy.mpr
    ⟨⟨p⟩, ⟨fun a b ↦ (hp a).trans (hp b).symm⟩⟩

private theorem trace_congr (f g : C(X, X)) (h : (g.comp f).Homotopic (ContinuousMap.id X))
    (n : ℕ) [Module.Finite ℤ (SingularHomology ℤ X n)] [Module.Finite ℚ (SingularHomology ℚ X n)]
    (hd : finrank ℚ (SingularHomology ℚ X n) ≤ 1) :
    ∃ k : ℤ, LinearMap.trace ℚ (SingularHomology ℚ X n) (singularHomologyMap ℚ f n).hom =
      (finrank ℚ (SingularHomology ℚ X n) : ℚ) + 2 * k := by
  have he : (singularHomologyMap ℚ f n).hom = LinearMap.id ∨
      (singularHomologyMap ℚ f n).hom = -LinearMap.id := by
    rcases subsingleton_or_nontrivial (SingularHomology ℚ X n) with hsub | hnt
    · exact Or.inl (LinearMap.ext fun _ ↦ Subsingleton.elim _ _)
    have h1 : finrank ℚ (SingularHomology ℚ X n) = 1 := le_antisymm hd finrank_pos
    cases n with
    | zero =>
      have := pathConnectedSpace_of_zeroth_betti_one h1
      let e := pathConnectedSingularHomologyZeroEquiv (X := X) ℚ
      exact Or.inl (LinearMap.ext fun x ↦ e.injective (singularHomologyZeroAug_naturality ℚ f x))
    | succ n => exact homology_eq_id_or_neg_id f g h n h1
  rcases he with he | he
  · exact ⟨0, by rw [he, LinearMap.trace_id]; simp⟩
  refine ⟨-(finrank ℚ (SingularHomology ℚ X n) : ℤ), ?_⟩
  rw [he, map_neg, LinearMap.trace_id, Int.cast_neg, Int.cast_natCast]
  ring

/-- The Lefschetz number of a self-map with a homotopy left inverse differs from
the Euler characteristic by an even integer when all Betti numbers are at most one. -/
theorem lefschetz_number_mod_two [hfg : FinitelyGeneratedHomologySpace X] (hz : HasEuler X z)
    (hd : ∀ n, finrank ℚ (SingularHomology ℚ X n) ≤ 1) (f g : C(X, X))
    (h : (g.comp f).Homotopic (ContinuousMap.id X)) :
    ∃ k : ℤ, Lefschetz.number f = (z : ℚ) + 2 * k := by
  obtain ⟨d, hv⟩ := eventually_atTop.mp hz.bounded
  obtain ⟨N, he, hn⟩ := (hz.value.and (eventually_ge_atTop d)).exists
  have := hfg.fg
  have := hz.finite
  choose k hk using fun n ↦ trace_congr f g h n (hd n)
  refine ⟨∑ n ∈ Finset.range (N + 1), (-1 : ℤ) ^ n * k n, ?_⟩
  rw [Lefschetz.number_eq_sum f N (fun n h ↦ hv n (hn.trans h.le)), ← he, partialEuler]
  push_cast
  rw [Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun n _ ↦ ?_
  rw [hk]
  ring

/-- A self-map with a homotopy left inverse on a compact CW complex of odd
Euler characteristic and Betti numbers at most one fixes a point. -/
theorem fixedPoint_of_odd_euler [CompactSpace X] [CWComplexSpace X] (hz : HasEuler X z)
    (ho : Odd z) (hd : ∀ n, finrank ℚ (SingularHomology ℚ X n) ≤ 1) (f g : C(X, X))
    (h : (g.comp f).Homotopic (ContinuousMap.id X)) : ∃ x, f x = x := by
  have := cw_compact_finitelyGeneratedHomology (X := X)
  apply Lefschetz.lefschetz
  obtain ⟨k, hk⟩ := lefschetz_number_mod_two hz hd f g h
  rw [hk]
  intro he
  have hzero : z + 2 * k = 0 := by exact_mod_cast he
  obtain ⟨m, hm⟩ := ho
  omega

/-- Compact CW complexes of odd Euler characteristic with at most one rational
generator in each degree have the homeomorphism fixed-point property. -/
theorem homeomorphismFixedPoint_of_odd_euler [CompactSpace X] [CWComplexSpace X]
    (hz : HasEuler X z) (ho : Odd z) (hd : ∀ n, finrank ℚ (SingularHomology ℚ X n) ≤ 1) :
    HomeomorphismFixedPointProperty X :=
  ⟨fun e ↦ fixedPoint_of_odd_euler hz ho hd e.toContinuousMap e.symm.toContinuousMap
    e.toHomotopyEquiv.left_inv⟩

end TopologyByExample.CWComplexes
