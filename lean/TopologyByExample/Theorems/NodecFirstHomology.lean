/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecFundamental
public import TopologyByExample.Theorems.SubmaximalFree

/-!
# First homology and fundamental groups of nodec spaces

The fundamental groups of a nodec space are free. Their abelianizations
therefore detect finite generation and triviality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X]

/-- All fundamental groups of a nodec space are torsion-free. -/
theorem torsionFree_fundamentalGroup (h : NodecSpace X) :
    TorsionFreeFundamentalGroupSpace X :=
  FinitePoset.torsionFreeFundamentalGroup_of_freeFundamentalGroup h.free_fundamentalGroup

/-- In a nodec space, trivial first homology forces the fundamental groups to be finite. -/
theorem finite_pi1 [TrivialFirstHomologySpace X] (h : NodecSpace X) :
    FiniteFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have := trivial_pi1_of_free_of_trivialFirstHomology h.free_fundamentalGroup x
  infer_instance

/-- Finite generation of homology forces all fundamental groups to be finitely generated. -/
theorem fg_pi1_of_homology [hf : FinitelyGeneratedHomologySpace X] (h : NodecSpace X) :
    FinitelyGeneratedFundamentalGroupSpace X := by
  have := hf.fg 1
  exact ⟨fg_pi1_of_free_of_fg_homology h.free_fundamentalGroup⟩

/-- Abelian fundamental groups in a nodec space are finitely generated. -/
theorem fg_pi1_of_abelian [AbelianFundamentalGroupSpace X] (h : NodecSpace X) :
    FinitelyGeneratedFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have := cyclic_pi1_of_free_of_abelian h.free_fundamentalGroup x
  obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := FundamentalGroup X x)
  rw [Group.fg_iff]
  exact ⟨{g}, by rw [← Subgroup.zpowers_eq_closure, eq_top_iff]; exact fun y _ ↦ hg y,
    Set.finite_singleton _⟩

end TopologyByExample.NodecSpace
