/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.FiniteAbelian.Basic
public import TopologyByExample.Spaces.CWManifoldLandmarks

/-!
# Abelian fundamental groups of rationally acyclic spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.CWComplexes

variable {X : Type*} [TopologicalSpace X]

/-- Finite generation turns the torsion in positive degrees into finite groups. -/
theorem rationallyAcyclic_finite_homology [RationallyAcyclicSpace X]
    [h : FinitelyGeneratedHomologySpace X] (m : ℕ) :
    Finite (SingularHomology ℤ X (m + 1)) := by
  have hfg := h.fg (m + 1)
  have heq : (SingularHomology ℤ X (m + 1)).isModule =
      AddCommGroup.toIntModule _ := Subsingleton.elim _ _
  rw [heq] at hfg
  have := Module.Finite.iff_addGroup_fg.mp hfg
  exact AddCommGroup.finite_of_fg_isAddTorsion _ (rationallyAcyclic_homology_torsion m)

/-- In degree one this gives finiteness of the fundamental group when it is abelian. -/
theorem rationallyAcyclic_fgHomology_abelian_finiteFundamentalGroup
    [h : RationallyAcyclicSpace X] [FinitelyGeneratedHomologySpace X]
    [AbelianFundamentalGroupSpace X] : FiniteFundamentalGroupSpace X := by
  have := h.pathConnected
  have := rationallyAcyclic_finite_homology (X := X) 0
  refine ⟨fun x ↦ ?_⟩
  exact Finite.of_equiv _ (Multiplicative.ofAdd.trans
    (abelianFundamentalGroupMulEquivH1 x).symm.toEquiv)

end TopologyByExample.CWComplexes
