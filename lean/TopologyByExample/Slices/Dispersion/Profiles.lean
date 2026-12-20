/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Alpha
public import TopologyByExample.Slices.Dispersion.TailArcs
public import TopologyByExample.Slices.Dispersion.TailStructure
public import TopologyByExample.Slices.Dispersion.CornerAlpha
public import TopologyByExample.Slices.Dispersion.CornerArcs
public import TopologyByExample.Slices.Dispersion.CornerCover
public import TopologyByExample.Slices.Dispersion.CornerHomology
public import TopologyByExample.Slices.Dispersion.CornerProfile
public import TopologyByExample.Slices.Dispersion.CornerRigid

/-!
# Complete dispersion profiles of the finite-support and corner cubes

Six signs vary in this part of the experiment. The ten other signs are
spelled out, in the same order as the coordinates in the pilot.
The stronger input records simple connectedness and acyclicity so that
a homotopy equivalence can transport all three algebraic signs at once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Topology Set TopologicalSpace Cardinal

namespace TopologyByExample.Pilot

open CWComplexes LocalHomotopy

variable {X : Type} [TopologicalSpace X] {b l m c A C : Prop}

/-- All sixteen signs, with the six arguments in order Baire, locally arc connected,
semilocally contractible, subparacompact, arc connected, has a cut point. -/
def Row (X : Type) [TopologicalSpace X] (b l m c A C : Prop) : Prop :=
  AlphaOne X ∧ (BaireSpace X ↔ b) ∧ CountableDimensionalSpace X ∧ CountablePiWeight X ∧
    FinitelyGeneratedHomologySpace X ∧ ¬HasCountableDispersionSet X ∧
    (LocallyArcConnectedSpace X ↔ l) ∧ (SemiContractible X ↔ m) ∧
    StronglyParacompactSpace X ∧ (SubparacompactSpace X ↔ c) ∧
    TorsionFreeFundamentalGroupSpace X ∧ TrivialFirstHomologySpace X ∧
    WeightAtMostContinuum X ∧ (ArcConnectedSpace X ↔ A) ∧
    FixedPointProperty X ∧ (HasCutPoint X ↔ C)

/-- Stronger hypotheses for tracking the same profile through the operators. -/
def Piece (X : Type) [TopologicalSpace X] (b l m c A C : Prop) : Prop :=
  AlphaOne X ∧ (BaireSpace X ↔ b) ∧ CountableDimensionalSpace X ∧ CountablePiWeight X ∧
    ¬HasCountableDispersionSet X ∧ (LocallyArcConnectedSpace X ↔ l) ∧
    (SemiContractible X ↔ m) ∧ StronglyParacompactSpace X ∧ (SubparacompactSpace X ↔ c) ∧
    SimplyConnectedSpace X ∧ AcyclicSpace X ∧ WeightAtMostContinuum X ∧
    (ArcConnectedSpace X ↔ A) ∧ FixedPointProperty X ∧ (HasCutPoint X ↔ C)

/-- Read off the actual homology and fundamental group signs. -/
theorem Piece.row (h : Piece X b l m c A C) : Row X b l m c A C := by
  obtain ⟨ha, hb, hz, hp, hd, hl, hm, hs, hc, ht, hh, hw, hA, hf, hC⟩ := h
  exact ⟨ha, hb, hz, hp, acyclic_finitelyGeneratedHomology, hd, hl, hm, hs, hc,
    simplyConnected_torsionFreeFundamentalGroup, acyclic_trivialFirstHomology,
    hw, hA, hf, hC⟩

open PilotTail in
/-- The repaired non-Baire space is a contractible fixed-point space. -/
theorem tailPiece : Piece Space False True True True True False := by
  have := PilotTail.contractibleSpace
  exact ⟨alphaOne_of_firstCountable, iff_false_intro not_baireSpace, countableDimensionalSpace,
    CountablePiWeight.of_second, not_hasCountableDispersionSet,
    iff_true_intro locallyArcConnectedSpace, iff_true_intro (semi_of_weak weak_of_contractible),
    stronglyParacompact, iff_true_intro subparacompact, contractible_simplyConnected,
    contractible_acyclic, ⟨_, isBasis_countableBasis _,
      (le_aleph0_iff_set_countable.mpr (countable_countableBasis _)).trans
        aleph0_le_continuum⟩, iff_true_intro arcConnectedSpace, fixedPointProperty,
    iff_false_intro not_hasCutPoint⟩

open PilotCorner in
/-- Both subparacompactness and the global arc sign can fail in the corner family. -/
theorem cornerPiece (r : Rule) :
    Piece (Space r) True True False (r ≠ .double) (r ≠ .restricted) False := by
  refine ⟨alphaOne, iff_true_intro (baireSpace r), countableDimensionalSpace r,
    countablePiWeight r, not_hasCountableDispersionSet r,
    iff_true_intro (locallyArcConnectedSpace r), iff_false_intro (not_semiContractible r),
    stronglyParacompact r, ⟨?_, subparacompact⟩, simplyConnectedSpace r, acyclicSpace r,
    weightAtMostContinuum r, ⟨?_, arcConnectedSpace⟩, fixedPointProperty r,
    iff_false_intro (not_hasCutPoint r)⟩
  · rintro h rfl
    exact not_subparacompact h
  · rintro h rfl
    exact not_arcConnectedSpace h

/-- All signs of the finite-support construction. -/
theorem tailRow : Row PilotTail.Space False True True True True False := tailPiece.row

open PilotCorner in
/-- All signs of the three modified corner cubes. -/
theorem cornerRow (r : Rule) :
    Row (Space r) True True False (r ≠ .double) (r ≠ .restricted) False :=
  (cornerPiece r).row

end TopologyByExample.Pilot
