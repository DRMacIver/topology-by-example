/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.Ground
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.TowerAutomorphisms.Principle
import TopologyByExample.Forcing.JointProfiles.Profiles
import TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.FilledTowers.Automorphism
import TopologyByExample.Forcing.FilledTowers.Martin

/-!
# The mixed tower and Martin iteration

Bookkeeping for all small ccc posets on the free stages of the iteration
gives the full axiom at ℵ₁ while the tower supplies a nontrivial
automorphism. Failure of CH proves strictness for every generic.

This adapts `FilledTowers.MartinRow` by Claude (Anthropic's AI model).
This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel

theorem builds_strong_martinAxiom_nontrivialAutomorphism :
    CTM.Builds Ground.{u} fun N ↦ MartinAxiomAleph1In N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier := by
  refine CTM.Builds.single fun M hg ↦ ?_
  obtain ⟨D, B, hT, ok, hD, ht, hMA⟩ := MixedTower.exists_martinAxiom_book M hg.1
  let P := B.poset B.index_top
  refine CTM.Next.of_change M P
    (fun h ↦ chIn_implies_not_martinAxiomAleph1In (gchIn_implies_chIn hg.1) h.1) fun G hG ↦ ?_
  have hCH : ¬ CHIn (M.extend P hG).carrier := fun h ↦
    chIn_implies_not_martinAxiomAleph1In h (hMA G hG)
  exact ⟨hMA G hG,
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hCH,
      (ccc_aleph2_poset_cardinal_bounds M _ (fsIter_hasCCC M B.mem B.func _ B.index_top)
        hasInjectionIn_fsDomain_aleph2 hg.1 hG).1⟩,
    MixedTower.nontrivialAutomorphismIn hG hT ok hD ht⟩

theorem exists_ctm_martinAxiom_nontrivialAutomorphism :
    CTM.ByRecipe fun N : CTM.{u} ↦ MartinAxiomAleph1In N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier :=
  byRecipe builds_strong_martinAxiom_nontrivialAutomorphism

theorem builds_martinAxiom_nontrivialAutomorphism :
    CTM.Builds Ground.{u} fun N ↦ UniverseProfile.martinAxiom.Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier :=
  builds_strong_martinAxiom_nontrivialAutomorphism.mono fun _ h ↦
    ⟨UniverseProfile.holds_martinAxiom h.1, h.2⟩

theorem exists_martinAxiom_nontrivialAutomorphism :
    CTM.ByRecipe fun N : CTM.{u} ↦ UniverseProfile.martinAxiom.Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier :=
  byRecipe builds_martinAxiom_nontrivialAutomorphism

end TopologyByExample.Forcing.Signed
