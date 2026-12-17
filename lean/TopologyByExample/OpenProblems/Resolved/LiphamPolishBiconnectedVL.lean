/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.Constructibility
public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.Spaces.LeafBundle021

/-!
# Lipham's Question (`TBE-OP-0169`) under `V = L`

This file proves that Gödel's axiom of constructibility
(`Satisfies (Set.univ : Set ZFSet.{0}) axL.{0}`, certified consistent with ZFC by
`TopologyByExample.Forcing.axLConsistentWithZFC`) implies a positive answer to Lipham's Question
(`TBE-OP-0169`: existence of a nondegenerate Polish biconnected space with no dispersion point),
combining `vidnyanszkyCoanalyticInduction_of_satisfies_axL` with Rodrigues's construction
`TopologyByExample.PolishBiconnectedVL.Space`.

This file was written by Antigravity (Google DeepMind's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.LiphamPolishBiconnectedVL

open TopologyByExample.Forcing
open TopologyByExample.DescriptiveSetTheory

/-- Half-award (`consistent`) for `TBE-OP-0169` (Lipham's Question) under `V = L`:
under `Satisfies (Set.univ : Set ZFSet.{0}) axL.{0}`, there exists a nondegenerate Polish
(separable completely metrizable) biconnected space with no dispersion point. -/
theorem tbe_op_0169 (hL : Satisfies (Set.univ : Set ZFSet.{0}) axL.{0}) :
    FrontierMined.LiphamPolishBiconnectedNoDispersion := by
  let hV : VidnyanszkyCoanalyticInduction := vidnyanszkyCoanalyticInduction_of_satisfies_axL hL
  exact ⟨PolishBiconnectedVL.Space hV, inferInstance,
    PolishBiconnectedVL.Space.nontrivial hV,
    PolishBiconnectedVL.Space.separableSpace hV,
    PolishBiconnectedVL.Space.isCompletelyMetrizableSpace hV,
    PolishBiconnectedVL.Space.biconnectedSpace hV,
    PolishBiconnectedVL.Space.not_hasDispersionPoint hV⟩

end TopologyByExample.OpenProblems.Resolved.LiphamPolishBiconnectedVL
