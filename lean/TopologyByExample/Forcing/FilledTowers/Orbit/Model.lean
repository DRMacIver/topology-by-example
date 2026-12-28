/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.TowerAutomorphisms.Principle
import TopologyByExample.Forcing.FilledTowers.Automorphism
import TopologyByExample.Forcing.FilledTowers.Keep
import TopologyByExample.Forcing.FilledTowers.Orbit.Book
import TopologyByExample.Forcing.FilledTowers.Orbit.Good
import TopologyByExample.Forcing.FilledTowers.Orbit.QSet
import TopologyByExample.Forcing.FilledTowers.Orbit.Schedule
import TopologyByExample.Forcing.FilledTowers.Orbit.Splitting
import TopologyByExample.Forcing.HechlerSouslin.Model
import TopologyByExample.Forcing.JointProfiles.Category
import TopologyByExample.Forcing.Preservation.Power
import TopologyByExample.Forcing.SouslinExtension.Models

/-!
# A nontrivial automorphism with a `Q`-set and small splitting number

A mixed permutation tower builds the automorphism. Its free stages add
single bits early and later alternate between Hechler orders and coding
orders. Each coding order handles a subfamily of the early points together
with its translates. This preserves enough symmetries to keep the splitting
number small. All the free orders are σ-centred, so a ground Souslin tree
survives.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

open UniverseProfile Hechler MixedTower

/-- **Cell 5 with a Souslin tree and an uncountable `Q`-set.** The continuum
is the second uncountable cardinal, and some automorphism of the subsets of
the natural numbers modulo finite sets is nontrivial. -/
theorem exists_nontrivialAutomorphism_hechler_qset_tree : ∃ N : CTM.{u},
    (withQSet true true true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier := by
  obtain ⟨M, hgch, T, ht, hst, -⟩ := exists_ctm_gch_souslinPair.{u}
  have hch := gchIn_implies_chIn hgch
  obtain ⟨c, hc, he⟩ := Orbit.exists_config M hch hgch
  obtain ⟨B, h⟩ := Orbit.exists_book hc
  obtain ⟨G, hg, -⟩ := exists_generic M _ (B.poset B.index_top).one_mem_P
  have htree : ExistsBinarySouslinTreeIn (M.extend _ hg).carrier :=
    ⟨T, subset_genericExtension _ hg.one_mem ht, MixedTower.keeps_souslin h.ok h.tower
      (fun _ hβ hn hp ↦ h.centred hβ hn hp.1) B.index_top ht hst hg⟩
  obtain ⟨X, hx, hs⟩ := Hechler.exists_eventuallySplits hch
  obtain ⟨hb, hcov⟩ := HechlerSouslin.not_bounding_and_not_meagreCovering
    M B.mem B.func hx hs (by
      intro α hα
      obtain ⟨β, hβ, hαβ, ht, ho, -, hq⟩ := h.late _ FSBook.empty_nice _ (zfNat_mem_omega 1) _ hα
      exact ⟨_, hβ, hαβ, h.always hβ ht ho (fun e ↦ empty_ne_zfNat_one (e.symm.trans hq))⟩) hg
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  obtain ⟨hcont, -⟩ := ccc_continuum_and_power (B.hasCCC B.index_top)
    hasInjectionIn_fsDomain_aleph2 hg hgch (mt chIn_implies_dominatingNumberEqAleph1In hd)
  have hsplit := h.splitting hg
  exact ⟨M.extend _ hg, (InvariantValues.of_hechler hsplit hb hcov).holds_withQSet hcont
    (h.qSet hg) (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hsplit)
    (iff_of_false Bool.false_ne_true (not_not_intro htree)),
    hcont, MixedTower.nontrivialAutomorphismIn hg he h.ok h.full h.tower⟩

assert_standard_axioms exists_nontrivialAutomorphism_hechler_qset_tree

end TopologyByExample.Forcing
