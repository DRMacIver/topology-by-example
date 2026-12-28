/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Theorems.CdhQuasicomponents
import TopologyByExample.Theorems.HomogeneousCutBlocks
import TopologyByExample.Theorems.LeafBundle028
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.SeparableCdhOrbits

/-!
# A reduction to the local connectedness question of Fitzpatrick and Zhou

If local connectedness holds for connected Polish CDH spaces, apply it to
each component using the component theorem of Fitzpatrick and Lauer. Without
nonconstant paths, these components are singletons, which suffices for
total separation in a separable CDH space.

Conversely, a connected Polish CDH counterexample to local connectedness
is homogeneous. It cannot contain a nondegenerate continuum, by the
local connectedness criterion in `LeafBundle028`. Hence it has no
nonconstant paths and itself witnesses the other question.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CdhWithoutPaths

open PolishSpaces CompactaAndHomogeneity

/-- A Polish CDH example with no paths and without total separation exists
exactly when Problem 3 of Fitzpatrick and Zhou has a negative answer. -/
public theorem op11597_iff_not_op2637 :
    FrontierMined.PolishObstructionRowMUA11597 ↔
      ¬ FitzpatrickZhouCompleteMetricCdhLocallyConnected := by
  constructor
  · rintro ⟨X, t, hm, hs, ht, hn, hd⟩ h
    let _ := upgradeIsCompletelyMetrizable X
    apply hn
    suffices TotallyDisconnectedSpace X from CdhStabilizer.totallySeparatedSpace
    refine totallyDisconnectedSpace_iff_connectedComponent_subsingleton.mpr fun x ↦ ?_
    have : IsCompletelyMetrizableSpace (connectedComponent x) :=
      isClosed_connectedComponent.isCompletelyMetrizableSpace
    have : ConnectedSpace (connectedComponent x) :=
      isConnected_iff_connectedSpace.mp isConnected_connectedComponent
    have : TotallyPathDisconnectedSpace (connectedComponent x) :=
      TotallyPathDisconnectedSpace.of_injective Subtype.val_injective continuous_subtypeVal
    have : LocallyConnectedSpace (connectedComponent x) :=
      h _ inferInstance inferInstance ⟨inferInstance, (HomogeneousCut.cdh_component x).out⟩
    have : DiscreteTopology (connectedComponent x) :=
      locallyConnected_completelyMetrizable_totallyPathDisconnected_discrete
    have : Subsingleton (connectedComponent x) := subsingleton_of_preconnected_totallyDisconnected
    exact fun a ha b hb ↦ congrArg Subtype.val
      (Subsingleton.elim (⟨a, ha⟩ : connectedComponent x) ⟨b, hb⟩)
  · intro h
    by_contra hn
    apply h
    rintro X t hm hc ⟨hs, hd⟩
    let _ := upgradeIsCompletelyMetrizable X
    have hcdh : CountableDenseHomogeneousSpace X := ⟨hd⟩
    have : HomogeneousSpace X := SeparableCdhOrbits.homogeneousSpace
    by_contra hl
    have : PunctiformSpace X := by_contra fun hp ↦
      hl (homogeneous_cdh_not_punctiform_locallyConnected hp)
    refine hn ⟨X, t, hm, hs, punctiform_totallyPathDisconnected, ?_, hcdh⟩
    intro hts
    have : Subsingleton X := subsingleton_of_preconnected_totallyDisconnected
    exact hl inferInstance

end TopologyByExample.OpenProblems.Resolved.CdhWithoutPaths
