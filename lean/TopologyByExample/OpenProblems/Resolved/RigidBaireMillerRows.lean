/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.ForbiddenTriples.SeparationUniform
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Spaces.RigidBaireMillerSet
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.TinyBundle061

/-!
# Two frontier rows witnessed by the rigid Baire Miller set under CH

Under CH the rigid Baire Miller set is a biconnected, rigid, separable metrizable space that is
not completely metrizable. It is not compact, since a compact metrizable space is completely
metrizable, so it is not pseudocompact, since a pseudocompact paracompact Hausdorff space is
compact. Being metrizable and nondegenerate, it is not strongly connected either, since a
nondegenerate normal `T₁` space carries a nonconstant real function.
This settles under CH the existence questions TBE-OP-8354 and TBE-OP-8403.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal TopologyByExample TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.RigidBaireMillerRows

open TopologyByExample.RigidBaireMillerSet

theorem not_compactSpace (hCH : continuum.{0} = aleph 1) : ¬CompactSpace Space := by
  intro h
  let := TopologicalSpace.metrizableSpaceMetric Space
  exact not_isCompletelyMetrizableSpace hCH inferInstance

theorem not_pseudocompactSpace (hCH : continuum.{0} = aleph 1) :
    ¬PseudocompactSpace Space := fun hp ↦
  ForbiddenTriples.f9_1 Space SatC.dieudonneComplete_of_paracompact_t2 hp (not_compactSpace hCH)

theorem not_stronglyConnectedSpace (hCH : continuum.{0} = aleph 1) :
    ¬StronglyConnectedSpace Space := by
  intro hs
  have hu := ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace (X := Space)
  have := nontrivial hCH
  obtain ⟨x, y, hxy⟩ := exists_pair_ne Space
  obtain ⟨z, hz⟩ := hu.closure_inter_closure_nonempty x y
  rw [closure_singleton, closure_singleton] at hz
  exact hxy (hz.1.symm.trans hz.2)

/-- CH implies TBE-OP-8354: a biconnected rigid space that is not pseudocompact exists. -/
theorem frontier8354_of_ch (hCH : continuum.{0} = aleph 1) : Curated100Frontier8354 :=
  ⟨Space, inferInstance, biconnectedSpace hCH, rigidSpace hCH, not_pseudocompactSpace hCH⟩

/-- CH implies TBE-OP-8403: a biconnected rigid space that is not strongly connected exists. -/
theorem frontier8403_of_ch (hCH : continuum.{0} = aleph 1) : Curated100Frontier8403 :=
  ⟨Space, inferInstance, biconnectedSpace hCH, rigidSpace hCH, not_stronglyConnectedSpace hCH⟩

/-- Certified consistency of CH (`𝔠 = ℵ₁`), the hypothesis of both existence results above. -/
def chConsistent : Forcing.ConsistentWithZFC (Cardinal.continuum.{0} = ℵ₁) :=
  Forcing.chIndependentOfZFC.toConsistentWithZFC

end TopologyByExample.OpenProblems.Solutions.RigidBaireMillerRows
