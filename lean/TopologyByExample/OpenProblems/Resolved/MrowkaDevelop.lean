/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.LeafBundle001
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
public import TopologyByExample.Spaces.MrowkaDevelop
public import TopologyByExample.Theorems.FiniteOrderRefinements

/-!
# Shrinking covers of a locally compact Mrówka space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

open MrowkaDevelop SetTheory

/-- TBE-OP-11463. The Q-set space is shrinking but fails collectionwise normality. -/
theorem mrowkaShrinking
    (h : MartinsAxiomKappa (Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    FrontierMined.RankedTriple0844 := by
  obtain ⟨hma, hn⟩ := Forcing.martinsAxiom_and_not_ch_of_maAleph1_continuumEqAleph2 h
  have ma := martinsAxiomSigmaCentred_of_martinsAxiom hma
  have := completely_normal ma hn
  have := submetacompact ma hn
  refine ⟨Space ma hn, inferInstance, ?_, PiShrink.shrinking, inferInstance⟩
  intro _
  exact not_paracompact ma hn FiniteOrderRefinements.paracompact

end TopologyByExample.OpenProblems.Resolved
