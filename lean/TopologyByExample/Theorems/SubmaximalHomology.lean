/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubmaximalAspherical
public import TopologyByExample.Theorems.CurveTests
import Mathlib.Tactic.TypeStar

/-!
# Integral homology of submaximal spaces

Finite submaximal spaces have free integral homology concentrated in
degrees zero and one. Any positive-dimensional class and a prescribed
torsion relation can be lifted to a compact locally connected support,
then carried into a finite subspace by deforming the support map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SubmaximalSpace
variable {X : Type*} [TopologicalSpace X]

/-- The finite case follows by comparing each component to a bouquet of circles. -/
theorem finite_homology [Finite X] (h : SubmaximalSpace X) :
    (∀ n, Module.Free ℤ (SingularHomology ℤ X n)) ∧
      ∀ n, 2 ≤ n →
        Subsingleton (SingularHomology ℤ X n) ∧ Subsingleton (SingularHomology ℚ X n) := by
  have : TDSpace X := h.tHalf.td
  have : T0Space X := t0Space_of_tdSpace
  have := h.aspherical
  exact FinitePoset.homology_of_aspherical_free h.free_fundamentalGroup

/-- Integral homology is torsion-free and vanishes above degree one. -/
theorem homology (h : SubmaximalSpace X) : CurveHomology.Conclusion X := by
  have ht : CurveTests.Factors (fun Y _ ↦ Finite Y ∧ SubmaximalSpace Y) X := by
    intro A _ _ _ _ _ f
    obtain ⟨g, hg, he⟩ := h.finite_image_rel f isClosed_empty (by simp)
    refine ⟨range g, inferInstance, ⟨hg, h.of_isEmbedding IsEmbedding.subtypeVal⟩,
      ⟨_, g.continuous.rangeFactorization⟩, ContinuousMap.subtypeVal _, he.homotopic⟩
  apply ht.homology
  rintro Y s ⟨hf, hy⟩
  have hv := hy.finite_homology
  refine ⟨⟨fun n x k hk he ↦ ?_⟩, fun n ↦ (hv.2 (n + 2) (by omega)).1⟩
  have := hv.1 n
  have hz := (Nat.cast_smul_eq_nsmul ℤ k x).trans he
  exact (smul_eq_zero.mp hz).resolve_left (Int.natCast_ne_zero.mpr hk)

/-- Every integral singular homology group of a submaximal space is torsion-free. -/
theorem torsionFree_homology (h : SubmaximalSpace X) : TorsionFreeHomologySpace X :=
  h.homology.1

end TopologyByExample.SubmaximalSpace
