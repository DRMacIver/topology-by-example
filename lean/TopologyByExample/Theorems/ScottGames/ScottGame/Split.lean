/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.LuzinExample
public import TopologyByExample.Axioms.Independence.TopologicalAlternatives

/-!
# Opposite conclusions with the same cardinal arithmetic

Use the two existing certificates in Topology by Example's
Axioms.Independence.TopologicalAlternatives. These certify the
consistency of the hypotheses. A SplitByConsistentHypotheses includes
the two topological implications in Lean. It does not formalise a
first-order translation of the topological statement into ZFC.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.ScottGame

open Forcing CardinalCharacteristics SetTheory
open scoped Cardinal

/-- Both hypotheses have continuum and 2^ℵ₁ equal to ℵ₂. -/
def split {P : Prop} (pos : MartinsAxiomKappa ℵ₁ → P)
    (neg : ExistsLuzinSet → ¬P) :
    SplitByConsistentHypotheses P where
  pos := ((𝔠 : Cardinal.{0}) = Cardinal.aleph 2 ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) ∧
    MartinsAxiomKappa ℵ₁
  neg := ((𝔠 : Cardinal.{0}) = Cardinal.aleph 2 ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) ∧
    dominatingNumber = ℵ₁ ∧ ExistsLuzinSet ∧ SuslinLine.ExistsBinarySouslinTree
  posConsistent := maTopologicalHypotheses
  negConsistent := sacksTopologicalHypotheses
  of_pos h := pos h.2
  not_of_neg h := neg h.2.2.1

/-- Sobriety in the language of the project. -/
def sobrietySplit : SplitByConsistentHypotheses Sobriety :=
  split (fun h ↦ (positive h).1) fun h ↦ (Luzin.negative_of_luzin h).1

/-- Sobriety of a partial order with Mathlib's Scott topology. -/
def orderSobrietySplit : SplitByConsistentHypotheses OrderSobriety :=
  split (fun h ↦ (positive h).2.1) fun h ↦ (Luzin.negative_of_luzin h).2.1

/-- Increasing choice for dense open sets. -/
def choiceSplit : SplitByConsistentHypotheses IncreasingChoice :=
  split (fun h ↦ (positive h).2.2.1) fun h ↦ (Luzin.negative_of_luzin h).2.2.1

/-- The Baire property. -/
def baireSplit : SplitByConsistentHypotheses Baire :=
  split (fun h ↦ (positive h).2.2.2.1) fun h ↦ (Luzin.negative_of_luzin h).2.2.2.1

/-- First countability at all points. -/
def countableCharacterSplit : SplitByConsistentHypotheses CountableCharacter :=
  split (fun h ↦ (positive h).2.2.2.2) fun h ↦ (Luzin.negative_of_luzin h).2.2.2.2

end TopologyByExample.ScottGame
