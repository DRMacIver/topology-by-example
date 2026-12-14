/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.UniformUltrafilterOmegaOne
public import TopologyByExample.Theorems.BiconnectedStrong
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Theorems.TriageBatch5Theorems

/-!
# Witnesses from the uniform ultrafilter topology on `ω₁ × ℕ`

The ultrafilter topology of a countably incomplete uniform ultrafilter on `ω₁ × ℕ` is $T_1$,
hyperconnected, locally connected, biconnected and homogeneous, but it is not separable, not
Lindelöf, not Baire and has no countable dispersion set. Being biconnected and locally connected
it is strongly connected; being hyperconnected it is extremally disconnected; a sober
hyperconnected space is Baire, so it is not sober; a space that is not separable is vacuously
countable dense homogeneous; and a hereditarily Lindelöf space is Lindelöf.

These facts settle TBE-OP-9183, 9505, 9642, 10007, 10200, 10414, 10598, 10675 and 10713 in ZFC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.UniformUltrafilterOmegaOne

open FrontierMined TopologyByExample.UniformUltrafilterOmegaOne

/-- The uniform ultrafilter topology on `ω₁ × ℕ`, as a carrier for the witnesses below. -/
abbrev X : Type := TopologyByExample.UniformUltrafilterOmegaOne

attribute [local instance] biconnectedSpace locallyConnectedSpace homogeneousSpace

private theorem stronglyConnected : StronglyConnectedSpace X :=
  stronglyConnectedSpace_of_locallyConnectedSpace_of_biconnectedSpace

private theorem not_soberSpace : ¬SoberSpace X := fun _ =>
  not_baireSpace SpecializationContractions.sober_hyperconnected_baire

private theorem not_hereditarilyLindelofSpace : ¬HereditarilyLindelofSpace X := fun _ =>
  not_lindelofSpace inferInstance

/-- TBE-OP-10007: a biconnected space that is neither separable nor sober. -/
theorem op10007 : Curated100Frontier10007 :=
  ⟨X, inferInstance, biconnectedSpace, not_separableSpace, not_soberSpace⟩

/-- TBE-OP-10200: a biconnected countable dense homogeneous space that is not sober. -/
theorem op10200 : Curated100Frontier10200 :=
  ⟨X, inferInstance, biconnectedSpace, not_separable_countableDenseHomogeneous not_separableSpace,
    not_soberSpace⟩

/-- TBE-OP-10414: a biconnected space with no countable dispersion set. -/
theorem op10414 : Curated100Frontier10414 :=
  ⟨X, inferInstance, biconnectedSpace, not_hasCountableDispersionSet⟩

/-- TBE-OP-10598: a homogeneous hyperconnected space that is not Lindelöf. -/
theorem op10598 : Curated100Frontier10598 :=
  ⟨X, inferInstance, homogeneousSpace, inferInstance, not_lindelofSpace⟩

/-- TBE-OP-10675: a homogeneous strongly connected space that is not Lindelöf. -/
theorem op10675 : Curated100Frontier10675 :=
  ⟨X, inferInstance, homogeneousSpace, stronglyConnected, not_lindelofSpace⟩

/-- TBE-OP-10713: a homogeneous hyperconnected space that is not hereditarily Lindelöf. -/
theorem op10713 : Curated100Frontier10713 :=
  ⟨X, inferInstance, homogeneousSpace, inferInstance, not_hereditarilyLindelofSpace⟩

/-- TBE-OP-9183: a biconnected extremally disconnected space that is not separable. -/
theorem op9183 : Curated100Frontier9183 :=
  ⟨X, inferInstance, biconnectedSpace, extremallyDisconnected_of_preirreducibleSpace,
    not_separableSpace⟩

/-- TBE-OP-9505: a homogeneous strongly connected space that is not hereditarily Lindelöf. -/
theorem op9505 : Curated100Frontier9505 :=
  ⟨X, inferInstance, homogeneousSpace, stronglyConnected, not_hereditarilyLindelofSpace⟩

/-- TBE-OP-9642: a biconnected homogeneous space that is not separable. -/
theorem op9642 : Curated100Frontier9642 :=
  ⟨X, inferInstance, biconnectedSpace, homogeneousSpace, not_separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.UniformUltrafilterOmegaOne
