/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Internal
public import TopologyByExample.Forcing.FilteredReals.Internal
public import TopologyByExample.Forcing.SplittingCompacta.Internal
public import TopologyByExample.Forcing.TreeNormality.UnpredictableModel
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.ConvergenceModels.Cohen
import TopologyByExample.Forcing.ConvergenceModels.LastStep
import TopologyByExample.Forcing.FilteredReals.CohenModels
import TopologyByExample.Forcing.TreeNormality.Reals

/-!
# A filtration and separation in the Cohen model

Add `ℵ₂` Cohen reals and then force with one of a pair of Souslin trees. The
last step gives separation and unpredictability. It keeps the filtration of
the reals by the initial Cohen extensions and, when `2^ℵ₁ = 𝔠`, the small
families of tests needed for splitting columns.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel CoherentNormality TopologyByExample.Forcing.SplittingColumns SplittingCompacta

/-- With a Souslin tree, separation, unpredictability and splitting reals with supports
hold together with a filtration with countable traces at either power of `ℵ₁`.
If `2^ℵ₁ = 𝔠` we also obtain splitting columns. -/
theorem exists_cohen_separation_filtration (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier ∧
      TracedFiltrationIn N.carrier ∧ (power = false → SplittingColumnsIn N.carrier) := by
  obtain ⟨M, _, hG, N, hM, hc, hN, h, hL⟩ := exists_cohen_treeExtension.{u} power
  have hlast := hN.treeStep.lastStep
  refine ⟨N, h, hN.continuumEqAleph2In hc, hL, hN.separationPrincipleIn,
    hN.unpredictabilityPrincipleIn,
    hlast.tracedFiltrationIn (tracedFiltrationIn_cohenAleph2 hM.ch hG), fun hp ↦ ?_⟩
  obtain ⟨-, he, hn, -⟩ := cohenPoset_aleph2_cardinal_axioms M (hM.gch hp) hG
  have hSC := splittingColumnsIn_cohen hM.ch aleph2In_mem hG hn (power_le_continuum hc he)
  exact hlast.splittingColumnsIn_of_holds hc ((splittingColumnsIn_iff hc).mp hSC).2 h hp

assert_standard_axioms exists_cohen_separation_filtration

end TopologyByExample.Forcing.UniverseProfile
