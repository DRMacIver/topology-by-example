/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Restrictions
public import TopologyByExample.Theorems.CoreCube.OriginalMarks
public import TopologyByExample.Theorems.CoreCube.SiteOriginal
public import TopologyByExample.Theorems.CoreCube.SiteLocal
import TopologyByExample.Theorems.CoreCube.GridConsequences
import TopologyByExample.Theorems.CoreCube.GridFlags
import TopologyByExample.Theorems.CoreCube.GridTopology
import TopologyByExample.Theorems.CoreCube.LocalContractibility
import TopologyByExample.Theorems.CoreCube.SiteCuts
import TopologyByExample.Theorems.CoreBase.LocalContractibility
import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Restrictions for arbitrary attachments to the original time grid

The general statement needs only a second countable path connected
vertex space. A countable Alexandrov vertex also gives local
contractibility and the converse test at zero. This includes the
original four base parameters and either cutoff convention.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CoreCube

open CoreBase LocalHomotopy

/-- The extra restrictions for the original vertex spaces. -/
structure OriginalRestrictions (X : Type) [TopologicalSpace X] : Prop
    extends RootRestrictions X where
  /-- The vertex has a contractible open basis. -/
  local_contractible : LocalContractible X
  /-- The tagged layer has a countable open neighbourhood at a mark. -/
  cozero : InjectivelyPathConnectedSpace X ∨ LocallyInjectivelyPathConnectedSpace X →
    CozeroComplementedSpace X

namespace GridMarks

variable {F X : Type} [TopologicalSpace F] [PathConnectedSpace F] [TopologicalSpace X]
  {v : F × Grid} {P C Q u : Bool} {M : GridMarks v P C Q} (L : SiteExtension (M.design u) X)

include L

/-- All sites may carry arbitrary attachments. No countability or separation
hypothesis is imposed on the attachments. -/
theorem restrictions [SecondCountableTopology F] : RootRestrictions X := by
  have : SecondCountableTopology (CoreBase.Space v P C Q) :=
    CoreBase.Space.second_of_secondCountable
  have : PathConnectedSpace (CoreBase.Space v P C Q) :=
    pathConnectedSpace_of_homotopyEquiv (CoreBase.Space.equivalence v P C Q)
  have : PathConnectedSpace X := L.pathConnectedSpace
  have hc (h : CozeroComplementedSpace X) : C = true :=
    CoreBase.Space.no_extra_of_cozero (v := v) (P := P) (Q := Q) (L.cozero_iff.mp h)
  refine ⟨L.restrictions (M.pattern u) (fun b _ ↦ CoreBase.Space.branching b)
    (not_dSpace (M := M) (u := u))
    (CoreBase.Space.not_wellFiltered_of_retract L.continuous_sectionMap L.continuous_proj
      L.left_proj)
    (not_hasCountableDispersionSet (M := M) (u := u))
    (not_hasIsolatedPoint (M := M) (u := u)) (site_not_baire L)
    (site_category L) (final_of_cut L) (site_cut L) (q_of_injective_paths L) ?_, ?_⟩
  · intro _ h hq
    exact ⟨(injective_paths L (hc h) hq).1 inferInstance,
      locallyInjective_of_locallyPathConnected L (hc h) hq⟩
  · intro h hn
    have hq := Bool.eq_false_iff.mpr fun hq ↦ (site_category L).mpr hq hn
    exact (injective_paths L (hc h) hq).1 inferInstance

/-- Countable Alexandrov vertex, still with an arbitrary choice of sites. -/
theorem original_restrictions [Countable F] [AlexandrovDiscrete F] :
    OriginalRestrictions X := by
  have : SecondCountableTopology F := by infer_instance
  refine ⟨restrictions L, L.localContractible (Space.localContractible_iff.mpr
    (CoreBase.Space.localContractible (v := v) (P := P) (C := C) (Q := Q))), fun h ↦ ?_⟩
  exact L.cozero_iff.mpr ((CoreBase.Space.cozero (v := v) (P := P) (Q := Q)).mpr
    (c_of_injective_paths L h))

end GridMarks

/-- Specialization to the exact original design and its two attachments.
In particular, no rigidity assumption on either attachment is required. -/
theorem original_restrictions {F S T : Type} [TopologicalSpace F] [Countable F] [T0Space F]
    [PathConnectedSpace F] [AlexandrovDiscrete F] [TopologicalSpace S] [TopologicalSpace T]
    (v : F × Grid) (P C Q N u : Bool) :
    OriginalRestrictions (Space (design (CoreBase.Space.data v P C Q N) u) S T) :=
  GridMarks.original_restrictions (M := originalMarks v P C Q N) (u := u)
    Space.asSiteExtension

end TopologyByExample.CoreCube
