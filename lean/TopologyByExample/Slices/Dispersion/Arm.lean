/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Profiles
public import TopologyByExample.Slices.Dispersion.AttachTransfers
public import TopologyByExample.Slices.Dispersion.BridgeAlpha
public import TopologyByExample.Slices.Dispersion.BridgeArcs
public import TopologyByExample.Slices.Dispersion.BridgeBases
public import TopologyByExample.Slices.Dispersion.BridgeCollars
public import TopologyByExample.Slices.Dispersion.BridgeCover
public import TopologyByExample.Slices.Dispersion.BridgeFixed
public import TopologyByExample.Slices.Dispersion.BridgePi
public import TopologyByExample.Slices.Dispersion.BridgeTransfers
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.TinyBundle007

/-!
# Adding the last interval

An interval attached at a closed point creates a cut point. On the pieces
considered here it preserves all the other signs in the pilot.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Cardinal TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.Pilot

open CWComplexes LocalHomotopy PilotBridge PolishSpaces WedgeAt Refinements

variable {X : Type} [TopologicalSpace X] {b l m c A C : Prop} {x : X}

/-- In particular, every piece is nontrivial. -/
theorem uncountable_of_no_dispersion (hd : ¬HasCountableDispersionSet X) : ¬ Countable X := by
  intro h
  apply hd
  refine ⟨univ, countable_univ, ?_⟩
  rw [compl_univ]
  exact isTotallyDisconnected_empty

/-- Transfer all signs to the arm and create a cut point. -/
theorem Piece.withInterval (h : Piece X b l m c A C) (hx : IsClosed ({x} : Set X))
    : Piece (Arm x) b l m c A True := by
  obtain ⟨ha, hb, hz, hp, hd, hl, hm, hs, hc, ht, hh, hw, hA, hf, _⟩ := h
  have hi : IsClosed ({0} : Set I) := isClosed_singleton
  have hI : WeightAtMostContinuum I :=
    ⟨_, isBasis_countableBasis I,
      (le_aleph0_iff_set_countable.mpr (countable_countableBasis I)).trans
        aleph0_le_continuum⟩
  have := unitInterval_embeddableInRealLine
  have := injectivelyPathConnectedSpace_unitInterval
  have := locallyInjectivelyPathConnectedSpace_unitInterval
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp fun _ ↦
    uncountable_of_no_dispersion hd inferInstance
  have hem : SemiContractible (Arm x) ↔ SemiContractible X :=
    ⟨semiContractible_of_homotopyEquiv (armEquiv x).symm,
      semiContractible_of_homotopyEquiv (armEquiv x)⟩
  refine ⟨(wedge_alpha_iff hx hi).mpr ⟨ha, alphaOne_of_firstCountable⟩,
    (wedge_baire_iff hx hi).trans
      ((and_iff_left (inferInstance : BaireSpace I)).trans hb),
    (wedge_countableDimensional_iff hx hi).mpr
      ⟨hz, embeddableInRealLine_countableDimensional⟩,
    (wedge_pi_iff hx hi).mpr ⟨hp, CountablePiWeight.of_second⟩,
    fun h' ↦ hd ((wedgeAt_hasCountableDispersionSet_iff hx hi).mp h').1,
    (wedge_local_iff hx hi).trans
      ((and_iff_left (inferInstance : LocallyArcConnectedSpace I)).trans hl), hem.trans hm,
    (wedge_strong_iff hx hi).mpr ⟨hs, strong_of_paracompact⟩,
    (wedge_subpara_iff hx hi).trans ((and_iff_left interval_subpara).trans hc),
    (armEquiv x).simplyConnectedSpace_iff.mpr ht,
    (acyclicSpace_iff_of_homotopyEquiv (armEquiv x)).mpr hh,
    (wedge_weight_iff hx hi).mpr ⟨hw, hI⟩,
    (wedge_arc_iff hx hi).trans
      ((and_iff_left (inferInstance : ArcConnectedSpace I)).trans hA),
    wedgeAt_fixedPointProperty_iff.mpr ⟨hf, unitInterval_fixedPointProperty⟩,
    iff_true_intro ?_⟩
  exact { toPreconnectedSpace := preconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩
          exists_point := ⟨glue, not_isPreconnected_compl_glue hx hi⟩ }

end TopologyByExample.Pilot
