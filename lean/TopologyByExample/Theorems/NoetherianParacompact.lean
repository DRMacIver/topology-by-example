/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.NoetherianSpace
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Hereditary paracompactness in hyperconnected spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- All subspaces of a Noetherian space are paracompact. -/
theorem hereditarilyParacompactSpace_of_noetherianSpace [NoetherianSpace X] :
    HereditarilyParacompactSpace X :=
  ⟨fun _ ↦ paracompactSpace_of_compactSpace⟩

/-- Hyperconnected hereditarily paracompact spaces are Noetherian. -/
theorem noetherianSpace_of_hereditarilyParacompactSpace_of_preirreducibleSpace
    [HereditarilyParacompactSpace X] [PreirreducibleSpace X] : NoetherianSpace X := by
  apply (noetherianSpace_iff_opens X).mpr
  intro U
  have : ParacompactSpace U := HereditarilyParacompactSpace.out (U : Set X)
  have : PreirreducibleSpace U := U.isOpen.isOpenEmbedding_subtypeVal.preirreducibleSpace
  have : CountablyCompactSpace U :=
    countablyCompactSpace_of_countablyParacompactSpace_of_preirreducibleSpace
  exact isCompact_iff_compactSpace.mpr compactSpace_of_paracompactSpace_of_countablyCompactSpace

end TopologyByExample
