/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.OpenProblems.Resolved.FrontierMinedPolish
import TopologyByExample.Operators.Product
import TopologyByExample.Spaces.LeafBundle025
import TopologyByExample.Theorems.PolishSpacesClassic2
import Mathlib.Tactic.FinCases

/-!
# Products of Kinoshita's compactum with the comb

The comb obstructs local connectedness. A square or a Hilbert cube supplies the
lower bound on dimension, while the Kinoshita factor gives a fixed-point-free map.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.KinoshitaCombProducts

open PolishSpaces Solutions.TbeOp5386

private theorem not_local (K T : Type) [TopologicalSpace K] [TopologicalSpace T]
    [Nonempty K] [Nonempty T] :
    ¬LocallyConnectedSpace ((K × CombSpace) × T) := by
  intro h
  exact CombSpace.not_locallyConnectedSpace
    (locallyConnectedSpace_prod_iff.mp (locallyConnectedSpace_prod_iff.mp h).1).2

private theorem finite_product (S : Set (ℝ × ℝ × ℝ)) [CompactSpace S] :
    FiniteDimensionalSpace ((S × CombSpace) × (I × I)) := by
  let f : (S × CombSpace) × (I × I) → Fin 7 → ℝ := fun p ↦
    ![p.1.1.val.1, p.1.1.val.2.1, p.1.1.val.2.2, p.1.2.val.1, p.1.2.val.2,
      p.2.1.val, p.2.2.val]
  have hf : Continuous f := by
    apply continuous_pi
    intro i
    fin_cases i <;> simp only [f] <;> fun_prop
  have hi : Function.Injective f := by
    intro p q h
    exact Prod.ext (Prod.ext (Subtype.ext (Prod.ext (congrFun h 0)
      (Prod.ext (congrFun h 1) (congrFun h 2))))
      (Subtype.ext (Prod.ext (congrFun h 3) (congrFun h 4))))
      (Prod.ext (Subtype.ext (congrFun h 5)) (Subtype.ext (congrFun h 6)))
  have := SumOfEuclideanSpaces.finiteDimensional_fin_real 7
  exact finiteDimensionalSpace_of_isClosedEmbedding (hf.isClosedEmbedding hi)

/-- A product embedded in seven-space with a square as a closed subspace. -/
public theorem op11634 : FrontierMined.PolishObstructionRowMUA11634 := by
  obtain ⟨S, hS, hC, hf⟩ := exists_subspace
  have := unitInterval_contractible
  exact ⟨(S × CombSpace) × (I × I), inferInstance,
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace,
    inferInstance, inferInstance, inferInstance,
    prod_not_fixedPointProperty_of_left (prod_not_fixedPointProperty_of_left hf),
    not_local S (I × I), prod_not_dimAtMostOne_of_right not_dimAtMostOneSpace_unitInterval_sq,
    finite_product S⟩

/-- A product containing a closed copy of the Hilbert cube. -/
public theorem op11635 : FrontierMined.PolishObstructionRowMUA11635 := by
  obtain ⟨K, t, hc, hm, hC, hf, hs⟩ := solution
  have := hilbertCube_contractible
  exact ⟨(K × CombSpace) × (ℕ → I), inferInstance,
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace,
    inferInstance, inferInstance, inferInstance,
    prod_not_fixedPointProperty_of_left (prod_not_fixedPointProperty_of_left hf),
    not_local K (ℕ → I), prod_not_finiteDimensional_of_right not_finiteDimensionalSpace_hilbertCube⟩

end TopologyByExample.OpenProblems.Resolved.KinoshitaCombProducts
