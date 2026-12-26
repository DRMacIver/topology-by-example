/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.MoreRules
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TopologicalPrinciples
public import TopologyByExample.Theorems.UltrafilterTower.Tower
import TopologyByExample.Theorems.TowerSeparation.SmallCharacter
import TopologyByExample.Theorems.UltrafilterTower.Bounding

/-!
# Topological properties of universes: ultrafilters, towers and collectionwise Hausdorff spaces

The rules `Hu => ~PT`, `C2, NB => ~SU` and `DS => Fp`, for the lists in
`notes/forcing/universe-principles.yaml`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniversePrinciple

open UniverseProperty

/-- Rule `Hu => ~PT`. -/
theorem Hu_imp_not_PT (h : Hu) : ¬SetTheory.UltrafilterTower := fun hT ↦
  (Hu_iff.mp h).ne' hT.boundingNumber_eq

/-- Rule `C2, NB => ~SU`. -/
theorem C2_and_NB_imp_not_SU (hc : C2) (h : NB) : ¬SU := fun ⟨_, hU, _, hP⟩ ↦
  h (existsTowerOfLength_of_ultrafilter hc hU hP)

/-- Rule `DS => Fp`. -/
theorem DS_imp_Fp (h : DS) : Fp := fun _ _ _ _ hX _ hDc hDd hD ↦
  CompactHausdorff.diamondStat_aleph_one_normal_separated
    (h _ Cardinal.aleph0_lt_aleph_one Cardinal.isRegular_aleph_one) hX hDc hDd hD

end TopologyByExample.UniversePrinciple
