/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Theorems.UpperVietorisFiniteContractible

/-!
# Nonempty finite subsets of the free ultrafilter topology

The space of natural numbers whose nonempty open sets are the members of a free ultrafilter is
countable and `T₁` without isolated points, so it is not a Baire space, and its compact subsets are
finite. The finite upper Vietoris hyperspace inherits these properties and is locally contractible.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterFiniteSubsets

/-- The natural numbers with the sets in a free ultrafilter as nonempty open sets. -/
abbrev Base : Type := UltrafilterTopology (hyperfilter ℕ)

/-- The base space is not a Baire space. -/
theorem not_baireSpace_base : ¬ BaireSpace Base := by
  intro _
  have := UltrafilterTopology.t1Space_hyperfilter
  have hd (x : Base) : Dense ({x}ᶜ : Set Base) := by
    refine dense_compl_singleton_iff_not_open.mpr fun hx ↦ ?_
    exact UltrafilterTopology.notMem_filter_of_finite hyperfilter_le_cofinite (finite_singleton x)
      (UltrafilterTopology.mem_filter_of_isOpen hx (singleton_nonempty x))
  have := dense_iInter_of_isOpen (fun x : Base ↦ isOpen_compl_singleton (x := x)) hd
  obtain ⟨y, hy⟩ := this.nonempty_iff.mpr ⟨(UltrafilterTopology.equivNat _).symm 0⟩
  exact mem_iInter.mp hy y rfl

/-- The nonempty finite subsets of the base space. -/
abbrev Example : Type := FiniteUpper Base

instance : AnticompactSpace Example :=
  have := UltrafilterTopology.anticompactSpace_hyperfilter
  inferInstance

/-- The example is not a Baire space. -/
theorem not_baireSpace : ¬ BaireSpace Example := fun _ ↦
  not_baireSpace_base FiniteUpper.baireSpace_of_finiteUpper

instance : Nonempty Example :=
  ⟨FiniteUpper.one ((UltrafilterTopology.equivNat _).symm 0)⟩

end TopologyByExample.UltrafilterFiniteSubsets
