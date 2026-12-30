/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExtremalTreeTightness
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems

/-!
# Compactness consequences for F-spaces

For a functionally Hausdorff F-space, countable spread or countable tightness
forces every compact subset to be finite. The corresponding conclusion for
countably compact subsets holds under countable spread, under countable
tightness together with normality, or under complete normality alone.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ExtremalTree

variable {X : Type*} [TopologicalSpace X] [FSpace X]

section Tightness

variable [CountablyTightSpace X]

/-- The normality needed in the countable tightness argument holds automatically
on a compact Hausdorff subspace. -/
theorem anticompact_tight [FunctionallyHausdorffSpace X] : AnticompactSpace X := by
  constructor
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : CountablyTightSpace K :=
    CompactHausdorff.countablyTight_of_isEmbedding IsEmbedding.subtypeVal
  exact finite_of_tight_subspace hk.isCountablyCompact

variable [T2Space X] [NormalSpace X]

/-- Countable compactness and countable tightness force finiteness under normality. -/
theorem finite_tight [CountablyCompactSpace X] : Finite X :=
  finite_univ_iff.mp (finite_of_tight isClosed_univ.isCountablyCompact)

/-- Every countably compact subset is closed under normality and countable tightness. -/
theorem stronglyKC_tight : StronglyKCSpace X :=
  ⟨fun _ h ↦ (finite_of_tight h).isClosed⟩

end Tightness

section Spread

variable [FunctionallyHausdorffSpace X] [CountableSpread X]

/-- Countable compactness and countable spread force finiteness. -/
theorem finite_spread [CountablyCompactSpace X] : Finite X :=
  finite_univ_iff.mp (finite_of_spread isClosed_univ.isCountablyCompact)

/-- Under countable spread all compact subsets are finite. -/
theorem anticompact_spread : AnticompactSpace X :=
  ⟨fun _ h ↦ finite_of_spread h.isCountablyCompact⟩

/-- Under countable spread all countably compact subsets are closed. -/
theorem stronglyKC_spread : StronglyKCSpace X :=
  ⟨fun _ h ↦ (finite_of_spread h).isClosed⟩

end Spread

section CompletelyNormal

variable [T2Space X] [CompletelyNormalSpace X]

/-- Countable compactness and complete normality force finiteness. -/
theorem finite_completelyNormal [CountablyCompactSpace X] : Finite X :=
  finite_univ_iff.mp (finite_of_completelyNormal isClosed_univ.isCountablyCompact)

/-- Under complete normality all compact subsets are finite. -/
theorem anticompact_completelyNormal : AnticompactSpace X :=
  ⟨fun _ h ↦ finite_of_completelyNormal h.isCountablyCompact⟩

/-- Under complete normality all countably compact subsets are closed. -/
theorem stronglyKC_completelyNormal : StronglyKCSpace X :=
  ⟨fun _ h ↦ (finite_of_completelyNormal h).isClosed⟩

end CompletelyNormal

end TopologyByExample.ExtremalTree
