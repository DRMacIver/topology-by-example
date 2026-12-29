/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Ladders.MovingOne
public import TopologyByExample.OpenProblems.Resolved.Ladders.MovingTwo
public import TopologyByExample.OpenProblems.Resolved.Ladders.MovingNormal
public import TopologyByExample.Axioms.BinarySouslinTree

/-!
# An undetermined moving-off game under MA for σ-centred orders and failure of CH

Choose two disjoint stationary sets of countable limit ordinals. Attach ladders
at the first set to defeat TWO. The initial segments below the second set are
closed, defeating ONE. A labelling from a Q-set ensures normality.

The construction is a variant of the ladder system spaces of G. Gruenhage and
D. K. Ma, Topology Appl. 80 (1997), 131–139.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.MovingLadders

open OrdinalCombinatorics Opit2Ch01To17 Order
open MrowkaQSetConstruction SetTheory SuslinLine

local notation "Ω" => OrdinalCombinatorics.OmegaOne

theorem of_ma (hma : MartinsAxiomSigmaCentredFull) (hch : continuum.{0} ≠ ℵ₁) :
    GruenhageMaUndeterminedMovingOffGameZfc := by
  classical
  have hn := MrowkaQSet.completelyNormalSpace hma hch cantorQ_card.le
  obtain ⟨T, ht, hd⟩ := exists_stationary_sequence
    (isClub_limitStages.isStationary omegaOne_cof_ne_aleph0)
  let E := T 0
  let L : ∀ d : E, OrdinalCombinatorics.Ladder d.val := fun d ↦
    Classical.choice (exists_ladder ⟨d.val, (ht 0).2 d.property⟩)
  have hle : #E ≤ #cantorQ := (mk_set_le E).trans (ConeSpaces.mk_ladderIndex.trans
    cantorQ_card.symm).le
  obtain ⟨e⟩ := hle
  let := normal L e inferInstance
  let := t1 L e
  let := weaklyLocallyCompact L e
  refine ⟨Y L e, inferInstance, inferInstance, noncompact L e, inferInstance, inferInstance,
    not_one (rank_small L e) (rank_compact L e) (ht 1).1 ?_,
    not_two (rank_small L e) (rank_compact L e) (rank_unbounded L e) (ht 0).1 ?_⟩
  · exact fun _ h ↦ rank_closed L e (disjoint_left.mp (hd one_ne_zero) h)
  · intro d h
    let p : E := ⟨d, h⟩
    exact ⟨L p, _, _, fun _ ↦ rfl, seq_tendsto L e p⟩

/-- TBE-OP-0570 holds in Model 7a. -/
theorem undetermined
    (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
      ¬ (continuum.{0} = aleph 1) ∧ continuum.{0} = aleph 2) :
    GruenhageMaUndeterminedMovingOffGameZfc :=
  of_ma h.2.1 h.2.2.1

end TopologyByExample.OpenProblems.Resolved.MovingLadders
