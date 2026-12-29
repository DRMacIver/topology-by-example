/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Edges
public import TopologyByExample.Forcing.TreeNormality.UnpredictableModel
import TopologyByExample.Forcing.VariableLadders.Diamond
import TopologyByExample.Forcing.VariableLadders.Unpredictable
import TopologyByExample.Forcing.VariableLadders.Witness
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Separate cuts without simultaneous separation under GCH

Start in a constructible model. Use diamond to choose the heights
and build the ladders and GCH for the enumeration of names. The
extension satisfies diamond and the unpredictability principle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open CoherentNormality

/-- Separate every cut of one ladder system but not all its edges
simultaneously, with GCH, unpredictability and diamond. -/
theorem exists_gch_unpredictable :
    ∃ N : CTM.{u}, GCHIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier ∧
      WitnessIn N.carrier ∧ DiamondIn N.carrier := by
  obtain ⟨M, -, hg, -, hd⟩ := exists_ctm_constructible.{u}
  obtain ⟨d, b, π, h⟩ := exists_guide hd
  obtain ⟨F, D, hD⟩ := h.decode
  obtain ⟨B, hB⟩ := hD.valid.book hg
  have hu : Run M D B := ⟨hg, hD.valid, hB, by rw [hD.domain]; exact h.outside⟩
  obtain ⟨G, hG, -⟩ := exists_generic M hu.order (ForcingPoset.one_mem_P _)
  exact ⟨M.extend _ hG, hu.last_gch hG, hu.unpredictable hG, hD.witness h hG,
    hu.diamond hG⟩

assert_standard_axioms exists_gch_unpredictable

end TopologyByExample.Forcing.VariableLadders
