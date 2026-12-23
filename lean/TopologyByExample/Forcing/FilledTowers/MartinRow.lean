/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.TowerAutomorphisms.Principle
import TopologyByExample.Forcing.JointProfiles.Profiles
import TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.FilledTowers.Automorphism
import TopologyByExample.Forcing.FilledTowers.Martin

/-!
# Martin's axiom with a nontrivial automorphism of `P(ω)` modulo finite sets

There is a model of `MA(ℵ₁)` with `𝔠 = ℵ₂` in which some automorphism of the subsets of `ω` modulo
finite sets is not given by a self-map of `ω`. It is the last model of a finite support iteration
of length `ω₂` over the constructible universe of a countable transitive model. Tower forcings are
used at the stages which are not successors, and all ccc posets of size `ℵ₁` at the others.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile

/-- There is a model of `MA(ℵ₁)` and `𝔠 = ℵ₂` in which some automorphism of the subsets of `ω`
modulo finite sets is not given by a self-map of `ω`. -/
theorem exists_ctm_martinAxiom_nontrivialAutomorphism : ∃ N : CTM.{u},
    MartinAxiomAleph1In N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      NontrivialAutomorphismIn N.carrier := by
  obtain ⟨M, -, hGCH, -, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨D, B, hT, ok, hD, ht, hMA⟩ := MixedTower.exists_martinAxiom_book M hGCH
  let P := B.poset B.index_top
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  have hCH : ¬ CHIn (M.extend P hG).carrier := fun h ↦
    chIn_implies_not_martinAxiomAleph1In h (hMA G hG)
  exact ⟨M.extend P hG, hMA G hG,
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hCH,
      (ccc_aleph2_poset_cardinal_bounds M _ (fsIter_hasCCC M B.mem B.func _ B.index_top)
        hasInjectionIn_fsDomain_aleph2 hGCH hG).1⟩,
    MixedTower.nontrivialAutomorphismIn hG hT ok hD ht⟩

/-- The profile of `MA(ℵ₁)`, together with `𝔠 = ℵ₂` and an automorphism of the subsets of `ω`
modulo finite sets which is not given by a self-map of `ω`. -/
theorem UniverseProfile.exists_martinAxiom_nontrivialAutomorphism : ∃ N : CTM.{u},
    martinAxiom.Holds N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      NontrivialAutomorphismIn N.carrier :=
  let ⟨N, h, h'⟩ := exists_ctm_martinAxiom_nontrivialAutomorphism.{u}
  ⟨N, holds_martinAxiom h, h'⟩

assert_standard_axioms UniverseProfile.exists_martinAxiom_nontrivialAutomorphism

end TopologyByExample.Forcing
