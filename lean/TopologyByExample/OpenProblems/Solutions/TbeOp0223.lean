/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.BoolValued
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.NotRealcompact
public import TopologyByExample.Theorems.OnePointCompactlyGenerated

/-!
# Metacompactness of the pointwise function space on the compact ordinal interval

The finite cut tests give an open shrinking of each increasing open cover. Combined
with the σ-point-finite refinements for the ordinal space, they give metacompactness.
The initial segment indicators witness failure of the Lindelöf and realcompactness
conclusions, and also test the closed subspace of binary-valued functions.

The main result addresses Tkachuk's question on the ordinal interval. The mathematics is in
`TopologyByExample.Theorems.CpOmegaOnePlusOne`; this file applies it to the catalogue
statements. The proof uses the existing formalization of the Dow–Junnila–Pelant result.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
open TopologyByExample.CpOrdinal TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0223

open CpTheoryAndFunctionSpaces

/-- TBE-OP-0223. -/
theorem proved0223 : CpOmegaOnePlusOneMetacompact := metacompact_cp

/-- TBE-OP-3111. The identity is already the required embedding. -/
theorem proved3111 : OmegaOnePlusOneEmbedsInMetacompactCp :=
  ⟨OnePoint OmegaOne, inferInstance, id, inferInstance, IsEmbedding.id, metacompact_cp⟩

/-- TBE-OP-0111. The initial segment indicators form an uncountable closed discrete set. -/
theorem disproved0111 : ¬ CpMetacompactImpliesLindelof :=
  fun h => not_lindelofSpace_cpSpace (h _ inferInstance metacompact_cp)

/-- TBE-OP-0304. The same domain is compact Hausdorff. -/
theorem disproved0304 : ¬ CpMetacompactCompactImpliesLindelof :=
  fun h => not_lindelofSpace_cpSpace (h _ inferInstance inferInstance inferInstance metacompact_cp)

private theorem not_tight : ¬CountablyTightSpace (OnePoint OmegaOne) :=
  not_countablyTightSpace_onePoint_of_omegaBounded OmegaOne.omegaBounded OmegaOne.not_compactSpace

/-- TBE-OP-0628. No countable set of ordinals accumulates at the extra point. -/
theorem disproved0628 : ¬ CpMetacompactCompactImpliesCountableTightness :=
  fun h => not_tight (h _ inferInstance inferInstance inferInstance metacompact_cp)

/-- TBE-OP-1857. -/
theorem disproved1857 : ¬ CpMetacompactImpliesCountableTightness :=
  fun h => not_tight (h _ inferInstance metacompact_cp)

/-- TBE-OP-3196. Restrict to the closed subspace of binary-valued functions.
All the initial segment indicators remain in that subspace. -/
theorem disproved3196 : ¬ CompactZdCpBoolMetacompactImpliesLindelof := fun h =>
  not_lindelofSpace_cpBool (h (OnePoint OmegaOne) inferInstance inferInstance inferInstance
    inferInstance metacompactSpace_cpBool)

/-- TBE-OP-2718. -/
theorem disproved2718 : ¬ CpMetacompactImpliesRealcompact :=
  fun h => not_realcompactSpace_cpSpace (h _ inferInstance metacompact_cp)

/-- TBE-OP-2747. -/
theorem disproved2747 : ¬ CompactCpMetacompactImpliesRealcompact :=
  fun h => not_realcompactSpace_cpSpace
    (h _ inferInstance inferInstance inferInstance metacompact_cp)

end TopologyByExample.OpenProblems.Solutions.TbeOp0223
