/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import TopologyByExample.Operators.CocountableCoarsening
import TopologyByExample.Spaces.AntipodalSequences
import Mathlib.Topology.Metrizable.Urysohn

/-!
# A one-dimensional aspherical space with torsion

Coarsen the topology at a point of the quotient of punctured real sequence
space by the sign action. The quotient is metrizable, so the coarsening
preserves the homotopy groups and has covering dimension at most one.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CoarseSign

open AntipodalSequences

private theorem normal : NormalSpace Space := by
  have hp := quotient_covering.isOpenQuotientMap
  have hop : Continuous opposite := continuous_subtypeVal.neg.subtype_mk _
  have hm (x : Punctured) : project (opposite x) = project x := project_eq_iff.mpr (.inr rfl)
  constructor
  intro S T hs ht hd
  obtain ⟨U, V, hu, hv, hsu, htv, hd'⟩ :=
    normal_separation (hs.preimage hp.continuous) (ht.preimage hp.continuous)
      (hd.preimage project)
  refine ⟨project '' (U ∩ opposite ⁻¹' U), project '' V,
    hp.isOpenMap _ (hu.inter (hu.preimage hop)), hp.isOpenMap _ hv, ?_, ?_, ?_⟩
  · intro x hx
    obtain ⟨y, rfl⟩ := hp.surjective x
    exact ⟨y, ⟨hsu hx, hsu (show project (opposite y) ∈ S by rwa [hm])⟩, rfl⟩
  · intro x hx
    obtain ⟨y, rfl⟩ := hp.surjective x
    exact ⟨y, htv hx, rfl⟩
  · rw [disjoint_left]
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, e⟩
    apply disjoint_left.mp hd' _ hy
    rcases project_eq_iff.mp e with he | he
    · exact he.symm ▸ hx.1
    · exact he.symm ▸ (show opposite x ∈ U from hx.2)

/-- TBE-OP-11398 has an affirmative answer. -/
public theorem op11398 : FrontierMined.RankedTriple0616 := by
  have := hausdorff
  have := normal
  have := second_countable
  have : T4Space Space := ⟨⟩
  exact ⟨CocountableCoarsening Space, inferInstance,
    CocountableAt.aspherical_iff.mpr aspherical, CocountableAt.dimAtMostOne,
    fun h ↦ not_torsionFreeFundamentalGroup (CocountableAt.torsionFreeFundamental_iff.mp h)⟩

end TopologyByExample.OpenProblems.Resolved.CoarseSign
