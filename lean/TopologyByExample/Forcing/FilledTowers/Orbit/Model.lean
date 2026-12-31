/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.FreeTower.Canjar
public import TopologyByExample.Forcing.FreeTower.Large
public import TopologyByExample.Forcing.FreeTower.Orbit
public import TopologyByExample.Forcing.FreeTower.Small
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.TowerAutomorphisms.Principle
import TopologyByExample.Forcing.FilledTowers.Automorphism
import TopologyByExample.Forcing.FilledTowers.Keep
import TopologyByExample.Forcing.FilledTowers.Orbit.Book
import TopologyByExample.Forcing.FilledTowers.Orbit.Good
import TopologyByExample.Forcing.FilledTowers.Orbit.NoQ
import TopologyByExample.Forcing.FilledTowers.Orbit.NoTree
import TopologyByExample.Forcing.FilledTowers.Orbit.QSet
import TopologyByExample.Forcing.FilledTowers.Orbit.Schedule
import TopologyByExample.Forcing.FilledTowers.Orbit.Splitting
import TopologyByExample.Forcing.HechlerSouslin.Model
import TopologyByExample.Forcing.JointProfiles.Category
import TopologyByExample.Forcing.Preservation.Power
import TopologyByExample.Forcing.SouslinExtension.Models

/-!
# A nontrivial automorphism with small splitting number

A mixed permutation tower builds the automorphism. Its free stages add
single bits early and later alternate between Hechler orders and tasks
on translated relations. Coding orders give an uncountable `Q`-set
while preserving enough symmetries to keep the splitting number small.
With only these free stages a ground Souslin tree survives. Specialising
at some tasks eliminates every Souslin tree. Specialising at all tasks
also rules out uncountable `Q`-sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

open UniverseProfile Hechler MixedTower

private theorem orbit_values {M : CTM.{u}} {c : Orbit.Config.{u}} {B : Book M}
    {G : Set ZFSet.{u}} (hgch : GCHIn M.carrier) (h : Orbit.Follows c B)
    (hlists : c.Lists M)
    (hg : IsGeneric (B.poset B.index_top) G) :
    InvariantValues (M.extend _ hg).carrier true true true true true false false ∧
      ContinuumEqAleph2In (M.extend _ hg).carrier ∧
      PowerAleph1EqContinuumIn (M.extend _ hg).carrier := by
  have hch := gchIn_implies_chIn hgch
  obtain ⟨X, hx, hs⟩ := Hechler.exists_eventuallySplits hch
  obtain ⟨hb, hcov⟩ := HechlerSouslin.not_bounding_and_not_meagreCovering
    M B.mem B.func hx hs (by
      intro α hα
      obtain ⟨β, hβ, hαβ, ht, ho, -, hq⟩ := hlists _ FSBook.empty_nice _ (zfNat_mem_omega 1) _ hα
      exact ⟨_, hβ, hαβ, h.always hβ ht ho (fun e ↦ e hq)⟩) hg
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  refine ⟨.of_hechler (h.splitting hg) hb hcov, ?_⟩
  exact ccc_continuum_and_power (B.hasCCC B.index_top)
    hasInjectionIn_fsDomain_aleph2 hg hgch (mt chIn_implies_dominatingNumberEqAleph1In hd)

/-- **Cell 5 with an uncountable `Q`-set, with either choice of Souslin's
hypothesis.** The continuum is the second uncountable cardinal, and there
is a nontrivial automorphism of the subsets of the natural numbers modulo
finite sets. -/
theorem exists_nontrivialAutomorphism_hechler_qset (sh : Bool) : ∃ N : CTM.{u},
    (withQSet true true true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier := by
  obtain ⟨M, hgch, T, ht, hst, -⟩ := exists_ctm_gch_souslinPair.{u}
  have hch := gchIn_implies_chIn hgch
  obtain ⟨c, hc, hlists, he, hs, hq⟩ := Orbit.exists_config_with M hch hgch sh
  obtain ⟨B, h⟩ := Orbit.exists_book hc
  obtain ⟨G, hg, -⟩ := exists_generic M _ (B.poset B.index_top).one_mem_P
  have htree : sh = true ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hg).carrier := by
    refine ⟨fun h' ↦ h.noTree hlists (hs.mpr h') hg, fun hn ↦ ?_⟩
    by_contra he'
    exact hn ⟨T, subset_genericExtension _ hg.one_mem ht, MixedTower.keeps_souslin h.ok h.tower
      (fun _ hβ hn hp ↦ h.centred (fun h ↦ he' (hs.mp h.1)) hβ hn hp.1)
      B.index_top ht hst hg⟩
  obtain ⟨hv, hcont, -⟩ := orbit_values hgch h hlists hg
  exact ⟨M.extend _ hg, hv.holds_withQSet hcont (h.qSet hlists hq hg)
    (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In (hv.splitting.mp rfl)) htree,
    hcont, MixedTower.nontrivialAutomorphismIn hg he h.ok h.full h.tower⟩

assert_standard_axioms exists_nontrivialAutomorphism_hechler_qset

/-- **Cell 5 with a Souslin tree and an uncountable `Q`-set.** The continuum
is the second uncountable cardinal, and some automorphism of the subsets of
the natural numbers modulo finite sets is nontrivial. -/
theorem exists_nontrivialAutomorphism_hechler_qset_tree : ∃ N : CTM.{u},
    (withQSet true true true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier :=
  exists_nontrivialAutomorphism_hechler_qset false

assert_standard_axioms exists_nontrivialAutomorphism_hechler_qset_tree

/-- **Cell 5 without a Souslin tree or an uncountable `Q`-set.** The continuum
and the power of the first uncountable cardinal are both ℵ₂, and some
automorphism of the subsets of the natural numbers modulo finite sets
is nontrivial. -/
theorem exists_nontrivialAutomorphism_hechler_noTree : ∃ N : CTM.{u},
    (withoutTree false true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier := by
  obtain ⟨M, hgch, -⟩ := exists_ctm_gch_souslinPair.{u}
  have hch := gchIn_implies_chIn hgch
  obtain ⟨c, hc, hlists, he, hs⟩ := Orbit.exists_config_of_switch M hch hgch
    (trans omega_mem (zfNat_mem_omega 2))
  have h0 : c.switch ≠ ∅ := fun h ↦ (by decide : 2 ≠ 0)
    (zfNat_injective (show zfNat 2 = zfNat 0 from hs.symm.trans h))
  have h1 : c.switch ≠ insert ∅ ∅ := fun h ↦ (by decide : 2 ≠ 1)
    (zfNat_injective (show zfNat 2 = zfNat 1 from hs.symm.trans h))
  obtain ⟨B, h⟩ := Orbit.exists_book hc
  obtain ⟨G, hg, -⟩ := exists_generic M _ (B.poset B.index_top).one_mem_P
  obtain ⟨hv, hcont, hp⟩ := orbit_values hgch h hlists hg
  exact ⟨M.extend _ hg, hv.holds_withoutTree (continuumEqAleph2In_implies_not_chIn hcont)
    (iff_of_false Bool.false_ne_true (not_not_intro hp)) (h.noTree hlists h0 hg)
    (h.noQ (fun _ ↦ ⟨h0, .inr h1⟩) hg),
    hcont, MixedTower.nontrivialAutomorphismIn hg he h.ok h.full h.tower⟩

assert_standard_axioms exists_nontrivialAutomorphism_hechler_noTree

end TopologyByExample.Forcing
