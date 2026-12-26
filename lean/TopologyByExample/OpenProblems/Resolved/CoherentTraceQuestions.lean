/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.SizeThreeGapResolutions
import TopologyByExample.Theorems.OmegaRothbergerProduct
import TopologyByExample.Spaces.CoherentTraceHausdorff
import TopologyByExample.Spaces.CoherentTraceSelection

/-!
# Two ω-Rothberger spaces with Gδ points

The space of coherent traces is uncountable but its zero-dimensional
subspaces are countable. Multiplying by the cofinite topology on the natural
numbers gives uncountably many disjoint connected fibres while preserving
the ω-Rothberger property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved

open FrontierMined CoherentTraces

/-- The coherent trace space has Gδ points and is ω-Rothberger, yet it is
not countable-dimensional. -/
public theorem op11323 : RankedTriple0280 := by
  refine ⟨Point, inferInstance, ?_, gdelta_points, omegaRothberger⟩
  intro h
  have := t1Space_of_gdeltaPoints gdelta_points
  obtain ⟨Z, hcov, hz⟩ := h.out
  apply not_countable_univ (α := Point)
  rw [← hcov]
  refine countable_iUnion fun n ↦ ?_
  have := hz n
  exact countable_of_t2 _

/-- The product of the coherent trace space with a countably infinite cofinite
space has Gδ points, has no countable dispersion set and is ω-Rothberger. -/
public theorem op11449 : RankedTriple0778 := by
  let Y := _root_.CofiniteTopology ℕ
  have : Countable Y := .of_equiv ℕ _root_.CofiniteTopology.of
  refine ⟨Point × Y, inferInstance, ?_, ?_, omegaRothberger.omegaRothberger_prod_countable⟩
  · intro p
    have he : ({p} : Set (Point × Y)) = Prod.fst ⁻¹' {p.1} ∩ Prod.snd ⁻¹' {p.2} := by
      ext q
      exact Prod.ext_iff
    rw [he]
    exact ((gdelta_points p.1).preimage continuous_fst).inter
      ((gdeltaPoints_of_gdeltaDiagonal gdeltaDiagonal_of_countable p.2).preimage continuous_snd)
  · refine SizeThreeGapResolutions.not_hasCountableDispersionSet_prod_left
      (not_countable (α := Point)) ?_
    intro _
    have : Nontrivial Y := (_root_.CofiniteTopology.of (X := ℕ)).symm.nontrivial
    exact not_subsingleton Y subsingleton_of_preconnected_totallyDisconnected

end TopologyByExample.OpenProblems.Resolved
