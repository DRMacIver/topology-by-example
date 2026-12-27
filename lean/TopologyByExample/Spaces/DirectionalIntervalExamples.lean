/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalFixed
public import TopologyByExample.Spaces.DirectionalIntervalHeredity
public import TopologyByExample.Spaces.DirectionalIntervalHomeomorphisms
public import TopologyByExample.Spaces.DirectionalIntervalProfiles
public import TopologyByExample.Spaces.DirectionalIntervalSizes
public import TopologyByExample.Spaces.DirectionalIntervalWeak

/-!
# Powers of the directional interval

Compare a single interval with its countable and uncountable powers.
Two factors already suffice for local arc connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Cardinal

/-- A product of directional intervals. -/
abbrev Power (ι : Type) := ι → Space

variable (ι : Type)

/-- Every power is nonempty. -/
theorem nonempty : Nonempty (Power ι) := inferInstance

/-- Distinct constant functions witness nondegeneracy. -/
theorem nontrivial [Nonempty ι] : Nontrivial (Power ι) := inferInstance

/-- The product retains the separation of singletons. -/
theorem t1 : T1Space (Power ι) := inferInstance

/-- The whole product, like its basic boxes, is compact. -/
theorem compact : CompactSpace (Power ι) := inferInstance

/-- Paths can be taken coordinatewise. -/
theorem pathConnected : PathPreconnectedSpace (Power ι) := inferInstance

/-- Local path connectedness holds for all powers. -/
theorem locallyPathConnected : LocallyPathConnectedSpace (Power ι) := inferInstance

/-- A countable power has countable neighbourhood bases. -/
theorem firstCountable [Countable ι] : FirstCountableTopology (Power ι) := inferInstance

/-- Uncountable powers are not Fréchet–Urysohn. -/
theorem not_frechet [Uncountable ι] : ¬FrechetUrysohnSpace (Power ι) :=
  fun h ↦ not_countable_iff.mpr ‹Uncountable ι› (frechet_iff.mp h)

/-- One-coordinate powers retain the hereditary properties but fail both
forms of injective path connectedness. -/
theorem single [Nonempty ι] [Subsingleton ι] :
    HereditarilyLindelofSpace (Power ι) ∧ HereditarilySeparableSpace (Power ι) ∧
      ¬InjectivelyPathConnectedSpace (Power ι) ∧
      ¬LocallyInjectivelyPathConnectedSpace (Power ι) := by
  let : Unique ι := uniqueOfSubsingleton (Classical.choice ‹Nonempty ι›)
  exact ⟨hereditarilyLindelof ι, hereditarilySeparable ι, not_injectivelyPathConnected ι,
    not_locallyInjectivelyPathConnected ι⟩

/-- A power with at least two factors is locally arc connected. -/
theorem localArcs [Nontrivial ι] : LocallyArcConnectedSpace (Power ι) := locallyArcConnected

/-- A power with at least two factors is arc connected. -/
theorem arcs [Nontrivial ι] : ArcConnectedSpace (Power ι) := arcConnected

/-- The centre is a dense retract homeomorphic to the usual closed cube. -/
theorem centralCube :
    IsEmbedding (sectionMap (ι := ι)) ∧ DenseRange (sectionMap (ι := ι)) ∧
      Continuous (cube (ι := ι)) ∧ Function.LeftInverse cube (sectionMap (ι := ι)) :=
  ⟨embedding_sectionMap, dense_sectionMap, continuous_cube, cube_sectionMap⟩

/-- Powers beyond the continuum are nonseparable. -/
theorem not_separable (h : 𝔠 < #ι) : ¬SeparableSpace (Power ι) :=
  fun hs ↦ h.not_ge ((separable_iff ι).mp hs)

end TopologyByExample.DirectionalInterval
