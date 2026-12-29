/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Diagonal.Result
public import TopologyByExample.Forcing.DiagonalQ.Preserve
public import TopologyByExample.Forcing.DiagonalQ.QSet
public import TopologyByExample.Forcing.TightnessKept.QSets
public import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.DiagonalCoin.Result
import TopologyByExample.Forcing.DiagonalQ.Flip
import TopologyByExample.Forcing.JointProfiles.Category
import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Preservation.Power

/-!
# A nontrivial automorphism with a Q-set and small nonmeagre family

First add ℵ₁ Cohen reals over a model with a Souslin tree coding a Souslin pair.
The second iteration preserves the tree and a nonmeagre family while making the
Cantor reals of the first ground into a Q-set. Apply the diagonal construction
to the action on this second iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiagonalQ

open TransitiveModel UniverseProfile

variable {M₀ M : CTM.{u}} {d : EscapeData.{u}} {p : Plan M₀ M d}
  {B : Book M} {G : Set ZFSet.{u}}

theorem Follows.automorphism (h : Follows p B) (hg : IsGeneric (B.poset B.index_top) G) :
    NontrivialAutomorphismIn (M.extend _ hg).carrier := by
  obtain ⟨D, hd, hf⟩ := h.flip hg
  exact Diagonal.nontrivialAutomorphismIn hg h.action (fun _ hp ↦ p.table.fixed_singletons hp)
    (h.nonmeagre hg) hd hf

theorem Follows.steps (h : Follows p B) (hg : IsGeneric (B.poset B.index_top) G) :
    InseparableStepsIn (M.extend _ hg).carrier := by
  have hkeeps := h.tame.keepsSteps p.start.data p.start.index p.start.isCountableIn_finite
  refine hkeeps.inseparableStepsIn
    (prod_mem rndBinSeqs_mem p.start.data.F) ?_ (gchIn_implies_chIn p.start.gch) hg
  rw [p.start.finite]
  exact omega_injects_neighbourhoods.in_larger_model p.start.sub

/-- A Q-set and a nontrivial automorphism with `non(ℳ) = ℵ₁ < cov(ℳ)`.
The model also has inseparable steps and a pair of Souslin trees with ccc product. -/
theorem exists_joint : ∃ N : CTM.{u},
    (withQSet true false true true false false false false).Holds N.carrier ∧
    ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier ∧
    InseparableStepsIn N.carrier ∧ SouslinPairIn N.carrier := by
  obtain ⟨M₀, hGCH, T, hT, hs, hpair⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨M, d, h, htree⟩ := exists_cohenStart M₀ hGCH
  obtain ⟨R, ρ, b, hc, hcov⟩ := exists_cohen h
  obtain ⟨p, rfl⟩ := exists_plan h hc
  obtain ⟨B, hB⟩ := p.exists_book
  obtain ⟨G, hg, _⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  have hN : ¬ MeagreCoveringEqAleph1In (M.extend _ hg).carrier := by
    refine hcov B (fun _ hβ ↦ hB.good hβ) (fun α hα ↦ ?_) G hg
    obtain ⟨β, hβ, hαβ, hj⟩ := p.lists.coins α hα
    exact ⟨β, hβ, hαβ, hB.coin _ hβ hj⟩
  have hmn := hB.uniformity hg
  have ht := hB.tree hg (h.sub hT) (htree _ hT hs)
  have hsub : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hh := h.sub.trans hsub
  have hw := ccc_aleph1In_eq M _ (B.hasCCC B.index_top) hg
  obtain ⟨hcont, _⟩ := ccc_continuum_and_power (B.hasCCC B.index_top)
    hasInjectionIn_fsDomain_aleph2 hg h.gch (mt chIn_implies_meagreCoveringEqAleph1In hN)
  refine ⟨_, (InvariantValues.of_small_uniformity hmn hN).holds_withQSet hcont (hB.qSet hg)
    ?_ (iff_of_false Bool.false_ne_true (not_not_intro ⟨T, hh hT, ht⟩)), hcont,
    hB.automorphism hg, hB.steps hg, hpair _ hh (hw.trans h.aleph1) ht⟩
  exact boundingNumberEqAleph1In_implies_towerNumberEqAleph1In
    (meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hmn)

/-- The profile with a nontrivial automorphism. -/
theorem exists_model : ∃ N : CTM.{u},
    (withQSet true false true true false false false false).Holds N.carrier ∧
    ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier := by
  obtain ⟨N, h, hc, ha, _⟩ := exists_joint.{u}
  exact ⟨N, h, hc, ha⟩

assert_standard_axioms exists_joint
assert_standard_axioms exists_model

end TopologyByExample.Forcing.DiagonalQ
