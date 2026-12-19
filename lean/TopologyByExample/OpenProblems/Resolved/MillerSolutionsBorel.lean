/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MillerSolutions
public import TopologyByExample.Theorems.MillerConsequencesBorel
public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.OpenProblems.Resolved.SelectionAndReals
import TopologyByExample.Theorems.LeafBundle006

/-!
# Additivity for Borel ω-covers and open γ-covers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set
open scoped MeasureTheory

namespace TopologyByExample.OpenProblems.Solutions.Miller

open SelectionPrinciples SelectionAndReals CoverGames

variable {X : Type} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- Finite sets and finsets give the same selection principle. -/
theorem selectionSfin_iff_sFinite {A B : Set (Set (Set X))} :
    SelectionSfin A B ↔ SFinite A B := by
  constructor
  · intro h U hu
    obtain ⟨F, hf, hw⟩ := h U hu
    refine ⟨fun n ↦ (hf n).1.toFinset, ?_, ?_⟩
    · simpa only [Finite.coe_toFinset] using fun n ↦ (hf n).2
    simpa only [Finite.coe_toFinset] using hw
  intro h U hu
  obtain ⟨F, hf, hw⟩ := h U hu
  exact ⟨fun n ↦ F n, fun n ↦ ⟨(F n).finite_toSet, hf n⟩, hw⟩

private theorem borel_iff (u : Set X) :
    Opit2Ch01To17.IsBorelSet u ↔ MeasurableSet[borel X] u := by
  constructor
  · intro h
    exact h {v | MeasurableSet[borel X] v}
      (fun _ ho ↦ MeasurableSpace.GenerateMeasurable.basic _ ho)
      (fun _ hc ↦ MeasurableSpace.GenerateMeasurable.compl _ hc)
      (fun _ hi ↦ MeasurableSpace.GenerateMeasurable.iUnion _ hi)
  intro h S ho hc hi
  change MeasurableSpace.GenerateMeasurable {v : Set X | IsOpen v} u at h
  induction h with
  | basic v hv => exact ho v hv
  | empty => exact ho _ isOpen_empty
  | compl v _ ih => exact hc v ih
  | iUnion f _ ih => exact hi f ih

/-- The catalogue's inductive description gives precisely the countable Borel ω-covers. -/
theorem covers_eq (Y : Type) [TopologicalSpace Y] :
    Opit2Ch01To17.borelOmegaCovers Y = borelOmegaCovers Y := by
  ext U
  simp only [Opit2Ch01To17.borelOmegaCovers, borelOmegaCovers, mem_ofPred_eq, borel_iff]

/-- Finite Borel ω-selection is additive under Menger productivity. -/
theorem borel_additive_of_productive (hp : MengerProductive) :
    SfinBorelOmegaOmegaConsistentlyAdditive := by
  intro A B ha hb
  have hs (Y : Type) [TopologicalSpace Y] :
      SelectionSfin (Opit2Ch01To17.borelOmegaCovers Y) (Opit2Ch01To17.borelOmegaCovers Y) ↔
        SFinite (borelOmegaCovers Y) (borelOmegaCovers Y) := by
    rw [covers_eq, selectionSfin_iff_sFinite]
  exact (hs _).mpr (hp.borelOmega_union ((hs A).mp ha) ((hs B).mp hb))

/-- TBE-OP-4289, the positive direction for finite Borel ω-selection. -/
theorem borel_additive (h : MillerReaping ∧ MillerGrouping ∧ MillerApproximation) :
    SfinBorelOmegaOmegaConsistentlyAdditive :=
  borel_additive_of_productive (mengerProductive_of_miller h)

/-- Finite selection from γ-covers to ω-covers is additive under Menger productivity. -/
theorem gamma_additive_of_productive (hp : MengerProductive) :
    Opit2Ch01To17.TsabanSfinGammaOmegaConsistentlyAdditive := by
  intro A B ha hb
  have hw (Y : Set ℝ) (h : SelectionSfin (gammaCovers Y) (omegaCovers Y)) :
      Wins .omega .fin .sequence Y := by
    apply hp.omega_iff.mpr
    apply TbeOp0145.isMengerSpace_iff_wins.mp
    exact selectionSfin_iff_sFinite.mpr
      (menger_of_sFinite_gamma_omega (selectionSfin_iff_sFinite.mp h))
  have h := selectionSfin_omega_iff_wins.mpr (hp.omega_union (hw A ha) (hw B hb))
  exact fun U hu ↦ h U (fun n ↦ gammaCovers_subset_omegaCovers (hu n))

/-- TBE-OP-2608, the positive direction for finite selection from open γ-covers
to ω-covers. -/
theorem gamma_additive (h : MillerReaping ∧ MillerGrouping ∧ MillerApproximation) :
    Opit2Ch01To17.TsabanSfinGammaOmegaConsistentlyAdditive :=
  gamma_additive_of_productive (mengerProductive_of_miller h)

end TopologyByExample.OpenProblems.Solutions.Miller
