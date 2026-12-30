/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Restrictions
public import TopologyByExample.Theorems.CoreCube.GridTopology
public import TopologyByExample.Theorems.CoreCube.SiteLocal
public import TopologyByExample.Theorems.CoreBase.TimeContraction
import TopologyByExample.Theorems.CoreCube.TimeSigns
import TopologyByExample.Theorems.CoreCube.TimeFlags
import TopologyByExample.Theorems.CoreCube.LocalContractibility
import TopologyByExample.Theorems.CoreCube.SiteCuts
import TopologyByExample.Theorems.CoreBase.Homotopy
import TopologyByExample.Theorems.CoreBase.LocalContractibility
import TopologyByExample.Theorems.CoreBase.TimeLayer
import TopologyByExample.Theorems.CoreBase.TimeComb
import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Restrictions after changing the time coordinate

Before the final interval the fibres in an auxiliary Hausdorff space
can be chosen freely, as long as each contains the common root and the
resulting base remains path connected. A contraction preserving each
fibre is one way to guarantee this and preserve weak local contractibility.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CoreCube.TimeMarks

open CoreBase LocalHomotopy

variable {F Z X : Type} [TopologicalSpace F] [TopologicalSpace Z] [TopologicalSpace X]
  {v : F × Grid} {P C Q u : Bool} {M : GridMarks v P C Q}
  {E : TimeExtension Z} {N : TimeMarks E M} (L : SiteExtension (N.design u) X)

include L

/-- If the time-zero fibre is enlarged, local path connectedness suffices to
lift paths across the extra layer. -/
theorem both_paths [T2Space Z] [PathConnectedSpace X] [LocallyPathConnectedSpace X]
    (h : CozeroComplementedSpace X) (hq : Q = false) :
    InjectivelyPathConnectedSpace X ∧ LocallyInjectivelyPathConnectedSpace X := by
  cases C with
  | true =>
    have hp := injective_paths L rfl hq
    exact ⟨hp.1, hp.2 inferInstance⟩
  | false =>
    subst Q
    exact E.injective_paths_over_layer (v := v) (P := P) (L.cozero_iff.mp h)
      L.proj L.sectionMap L.continuous_proj L.continuous_sectionMap L.left_proj
      L.specializes_proj

section

variable [T2Space Z] [SecondCountableTopology F] [SecondCountableTopology Z]
  [PathConnectedSpace (E.Space v P C Q)]

/-- The enlarged time grid under either rule for the cutoffs, with arbitrary
attachments at arbitrary sites. -/
theorem restrictions : GridRestrictions X := by
  have : SecondCountableTopology (CoreBase.Space v P C Q) :=
    CoreBase.Space.second_of_secondCountable
  have : SecondCountableTopology (E.Space v P C Q) :=
    secondCountableTopology_induced _ _ Subtype.val
  have : PathConnectedSpace X := L.pathConnectedSpace
  exact L.restrictions (N.pattern u) (fun b _ ↦ E.branching b)
    (not_dSpace (N := N) (u := u))
    (CoreBase.Space.not_wellFiltered_of_retract (L.continuous_sectionMap.comp E.continuous_incl)
      (E.continuous_proj.comp L.continuous_proj) fun x ↦ congrArg
        (fun y : E.Space v P C Q ↦ y.val.1) (L.left_proj (E.incl x)))
    (not_hasCountableDispersionSet (N := N) (u := u))
    (not_hasIsolatedPoint (N := N) (u := u)) (site_not_baire L)
    (site_category L) (final_of_cut L) (site_cut L) (q_of_injective_paths L) fun _ ↦ both_paths L

/-- The stronger path test when the extra layer has its original time-zero fibre. -/
theorem root_restrictions (h₀ : C = false → ∀ z ∈ E.fibre 0, z = E.root) :
    RootRestrictions X := by
  have : PathConnectedSpace X := L.pathConnectedSpace
  refine ⟨restrictions L, fun h hn ↦ ?_⟩
  have hq := Bool.eq_false_iff.mpr fun hq ↦ (site_category L).mpr hq hn
  exact (injective_paths L (c_of_cozero L h₀ h) hq).1

end

/-- A simultaneous contraction of the time fibres suffices for path connectedness. -/
theorem path_of_contraction [PathConnectedSpace F] (h : E.Contracts) :
    PathConnectedSpace X := by
  obtain ⟨e⟩ := h.equivalence (v := v) (P := P) (C := C) (Q := Q)
  exact pathConnectedSpace_of_homotopyEquiv
    ((L.equivalence.trans e).trans (CoreBase.Space.equivalence v P C Q))

/-- An open basis of contractible sets in the vertex space yields contractible
neighbourhoods even if the new time coordinate spoils local connectedness. -/
theorem weak_of_contraction (h : E.Contracts) (hf : LocalContractible F) :
    WeakLocalContractible X :=
  L.weakLocalContractible (Space.weakLocalContractible (h.weakLocalContractible
    (weak_of_local (CoreBase.Space.localContractible_of_vertex hf))))

omit L in
/-- A comb attached at a single time prevents local connectedness, even
after attaching further spaces. -/
theorem comb_not_locallyConnected {t : ℝ} (h₀ : 0 ≤ t) (ht : t ≤ 3)
    {R : TimeMarks (TimeExtension.atTime CombSpace.origin t ht) M}
    (L : SiteExtension (R.design u) X) : ¬LocallyConnectedSpace X := by
  intro _
  have hq := IsQuotientMap.of_inverse L.continuous_sectionMap L.continuous_proj L.left_proj
  exact TimeExtension.comb_not_locallyConnected (v := v) (P := P) (C := C) (Q := Q) h₀ ht
    hq.locallyConnectedSpace

end TopologyByExample.CoreCube.TimeMarks
