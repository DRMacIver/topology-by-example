/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KatetovPaths
import TopologyByExample.Theorems.BinaryHomology

/-!
# Singular homology of the Katětov extension

The singular complex cannot distinguish the extension from the
disjoint sum of the original space and its discrete remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.KatetovExtension

open CWComplexes

variable {X : Type*} [TopologicalSpace X] [T1Space X]

/-- Vanishing of first integral homology passes back to the original space. -/
theorem reflect_trivialFirst (h : TrivialFirstHomologySpace (KatetovExtension X)) :
    TrivialFirstHomologySpace X := by
  have := h.out
  have hs : TrivialFirstHomologySpace (Split X) :=
    ⟨((seqEquiv (X := X)).homEquiv ℤ 1).injective.subsingleton⟩
  exact (sum_trivialFirstHomology_iff.mp hs).1

/-- Torsion-freeness of integral homology passes back to the original space. -/
theorem reflect_torsionFreeHomology (h : TorsionFreeHomologySpace (KatetovExtension X)) :
    TorsionFreeHomologySpace X := by
  have hs : TorsionFreeHomologySpace (Split X) := by
    refine ⟨fun n x k hk hx ↦ ?_⟩
    apply ((seqEquiv (X := X)).homEquiv ℤ n).injective
    rw [map_zero]
    exact h.out n _ k hk (by rw [← map_nsmul, hx, map_zero])
  exact (sum_torsionFreeHomology_iff.mp hs).1

/-- Finite generation of total integral homology passes back to the original space. -/
theorem reflect_fgHomology (h : FinitelyGeneratedHomologySpace (KatetovExtension X)) :
    FinitelyGeneratedHomologySpace X := by
  have hs : FinitelyGeneratedHomologySpace (Split X) := by
    obtain ⟨N, hN⟩ := h.bounded
    refine ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
    · have := hN n hn
      exact ((seqEquiv (X := X)).homEquiv ℤ n).injective.subsingleton
    have := h.fg n
    exact Module.Finite.equiv ((seqEquiv (X := X)).homEquiv ℤ n).symm
  exact (sum_finitelyGeneratedHomology_iff.mp hs).1

end TopologyByExample.KatetovExtension
