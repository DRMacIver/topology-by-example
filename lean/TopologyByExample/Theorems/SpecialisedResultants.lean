/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Basic

/-!
# Specialising resultants with one monic input

When the first polynomial is monic, its degree survives any
specialisation to an algebraically closed field. The resultant
therefore detects common roots even when the second polynomial
loses degree or becomes identically zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Polynomial Set

namespace TopologyByExample

variable {R K : Type*} [CommRing R] [Field K] [IsAlgClosed K]

/-- The resultant detects a common root after any specialisation
with algebraically closed target, provided one input is monic. -/
theorem map_resultant_eq_zero_iff {f : R[X]} (hf : f.Monic) (g : R[X]) (φ : R →+* K) :
    φ (resultant f g) = 0 ↔ ∃ z, (f.map φ).eval z = 0 ∧ (g.map φ).eval z = 0 := by
  rw [← resultant_map_map f g f.natDegree g.natDegree φ, ← hf.natDegree_map φ,
    resultant_eq_prod_eval _ _ _ natDegree_map_le (IsAlgClosed.splits _),
    (hf.map φ).leadingCoeff, one_pow, one_mul, Multiset.prod_eq_zero_iff, Multiset.mem_map]
  simp only [mem_roots (hf.map φ).ne_zero, IsRoot.def]

/-- For polynomial coefficients in a parameter, a single fibre with
no common root forces the common-root locus to be finite. -/
theorem finite_parameters_of_no_common_root [Algebra R K]
    {f : R[X][X]} (hf : f.Monic) (g : R[X][X]) (a : K)
    (ha : ¬ ∃ z : K, (f.map (aeval a).toRingHom).eval z = 0 ∧
      (g.map (aeval a).toRingHom).eval z = 0) :
    {x : K | ∃ z, (f.map (aeval x).toRingHom).eval z = 0 ∧
      (g.map (aeval x).toRingHom).eval z = 0}.Finite := by
  have hn : aeval a (resultant f g) ≠ 0 :=
    mt (map_resultant_eq_zero_iff hf g (aeval a).toRingHom).mp ha
  have hne : (resultant f g).map (algebraMap R K) ≠ 0 := by
    intro he
    apply hn
    rw [← eval_map_algebraMap, he, eval_zero]
  classical
  refine ((resultant f g).map (algebraMap R K)).roots.toFinset.finite_toSet.subset ?_
  intro x hx
  rw [Finset.mem_coe, Multiset.mem_toFinset, mem_roots hne, IsRoot.def, eval_map_algebraMap]
  exact (map_resultant_eq_zero_iff hf g (aeval x).toRingHom).mpr hx

/-- When the coefficients are defined over a subring, each
exceptional parameter is algebraic over that subring. -/
theorem isAlgebraic_of_common_root [Algebra R K]
    {f : R[X][X]} (hf : f.Monic) (g : R[X][X]) (a : K)
    (ha : ¬ ∃ z : K, (f.map (aeval a).toRingHom).eval z = 0 ∧
      (g.map (aeval a).toRingHom).eval z = 0)
    {x : K} (hx : ∃ z, (f.map (aeval x).toRingHom).eval z = 0 ∧
      (g.map (aeval x).toRingHom).eval z = 0) :
    IsAlgebraic R x := by
  refine ⟨resultant f g, ?_, (map_resultant_eq_zero_iff hf g (aeval x).toRingHom).mpr hx⟩
  intro h
  apply ha
  apply (map_resultant_eq_zero_iff hf g (aeval a).toRingHom).mp
  rw [h, map_zero]

end TopologyByExample
