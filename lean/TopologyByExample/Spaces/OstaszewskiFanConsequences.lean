/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OstaszewskiFanProfile
public import TopologyByExample.Theorems.OstaszewskiFanGroups
public import TopologyByExample.Theorems.OstaszewskiFanNormalProducts
public import TopologyByExample.Theorems.OstaszewskiFanOrbits
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.OrderedOrbitCounts
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesOperators
import Mathlib.Analysis.Real.Cardinality

/-!
# The symmetries and dimension of the Ostaszewski fan

The half-open interval supplies many symmetries, but the base forces
infinitely many orbits. A countable network obstruction rules out
monotone normality.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OstaszewskiFan

open _root_.OnePoint PolishSpaces

variable {X : Type*} [TopologicalSpace X]

/-- Countable dimension passes to a compact fan. -/
theorem countable_dimension [CountableDimensionalSpace X] :
    CountableDimensionalSpace (Fan X) := by
  have : EmbeddableInRealLine Height := ⟨Subtype.val, IsEmbedding.subtypeVal⟩
  have : CountableDimensionalSpace Height := embeddableInRealLine_countableDimensional
  have : CountableDimensionalSpace (X × Height) := prod_countableDimensional
  exact onePoint_countableDimensional

private theorem height_witness : ¬CountableSetsClosed Height := by
  intro h
  obtain ⟨D, hd, hd'⟩ := exists_countable_dense Height
  have hu : D = univ := (h.out D hd).closure_eq.symm.trans hd'.closure_eq
  have : Countable Height := countable_univ_iff.mp (hu ▸ hd)
  exact Cardinal.aleph0_lt_continuum.not_ge
    ((Cardinal.mk_Ioc_real zero_lt_one).symm.trans_le Cardinal.mk_le_aleph0)

/-- A separable base of a monotonically normal compact fan
has a countable network. -/
theorem network_of_fan [SeparableSpace X] [MonotonicallyNormalSpace (Fan X)] :
    CountableNetwork X := by
  have : MonotonicallyNormalSpace (X × Height) :=
    monotoneNormal_of_embedding OnePoint.isOpenEmbedding_coe.isEmbedding
  exact network height_witness

open OrdinalCombinatorics Ostaszewski

variable (h : Diamond)

private theorem inhabited_base : Nonempty (OstaszewskiSpace h) := by
  by_contra! he
  exact base_uncountable h inferInstance

/-- The base is already zero-dimensional. -/
theorem countableDimensional : CountableDimensionalSpace (Space h) := by
  have : CountableDimensionalSpace (OstaszewskiSpace h) :=
    zeroDimensional_countableDimensional
  exact countable_dimension

/-- A countable network on the base would imply compactness. -/
theorem not_monotone : ¬MonotonicallyNormalSpace (Space h) := by
  intro hm
  have : SeparableSpace (OstaszewskiSpace h) := CompactHausdorff.hereditarilySeparable_separable
  have : CountableNetwork (OstaszewskiSpace h) := network_of_fan
  have : HereditarilyLindelofSpace (OstaszewskiSpace h) := CountableNetwork.hereditarilyLindelof
  exact not_compactSpace_ostaszewskiSpace h LindelofSpace.compactSpace

/-- Finite orbits would force the scattered base to have finite rank. -/
theorem infinite_orbits : ¬FinitelyManyOrbitsSpace (Space h) := by
  intro hf
  have : FinitelyManyOrbitsSpace (OstaszewskiSpace h) := finite_orbits fun _ ↦
    not_firstCountableTopology_ostaszewskiCompact h endpoints.isEmbedding.firstCountableTopology
  have : FiniteCantorBendixsonRankSpace (OstaszewskiSpace h) :=
    finiteCantorBendixsonRankSpace_of_scattered_finitelyManyOrbits
  have : LindelofSpace (OstaszewskiSpace h) := by
    refine lindelofSpace_of_finiteRank_countableExtent fun S hs ↦ ?_
    obtain ⟨x, -, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
      (subset_univ S) (fun h' ↦ hs h'.countable)
    exact ⟨x, hx⟩
  exact not_compactSpace_ostaszewskiSpace h LindelofSpace.compactSpace

/-- One can always change heights strictly below a specified positive height. -/
theorem nontrivial_stabilizers (p : Space h) :
    ∃ e : Space h ≃ₜ Space h, e p = p ∧ e ≠ Homeomorph.refl _ := by
  have := inhabited_base h
  exact stabilizers p

/-- Arbitrarily many distinct choices of height change are available. -/
theorem group_uncountable : ¬CountableHomeomorphismGroup (Space h) := by
  have := inhabited_base h
  exact uncountable_group

/-- Two height changes need not commute. -/
theorem group_nonabelian : ¬AbelianHomeomorphismGroup (Space h) := by
  have := inhabited_base h
  exact not_abelian

/-- Some height changes have infinite order. -/
theorem group_nontorsion : ¬TorsionHomeomorphismGroup (Space h) := by
  have := inhabited_base h
  exact not_torsion

end TopologyByExample.OstaszewskiFan
