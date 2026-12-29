/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceAut.Result
public import TopologyByExample.Forcing.TraceAut.FiniteSupport
public import TopologyByExample.Forcing.SouslinFree.Model
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.GenericLSpace.Traces
import TopologyByExample.Forcing.JointProfiles.Category

/-!
# A nontrivial automorphism without a Souslin tree

The finite support iteration for `non(ℳ) < cov(ℳ)` uses iterands with a
countable colouring, or iterands which decide a whole real at once. The
resulting filtration and the large covering number suffice to build the
automorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

open UniverseProfile

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}

theorem of_iteration (hCH : CHIn M.carrier) (hG : IsGeneric (B.poset B.index_top) G)
    (h : TraceSteps B) (hc : ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier) :
    NontrivialAutomorphismIn (M.extend _ hG).carrier := by
  obtain ⟨_, hf⟩ := filtration_of_fs hCH hG h
  exact hf.nontrivialAutomorphismIn hc

theorem traceSteps_of_mild (h : B.Mild rndBinSeqs) : TraceSteps B := by
  intro β hβ hg K hk
  rcases h _ hβ hg _ hk with ⟨c, hc, hcol⟩ | hset
  · left
    have htr := ((fsIter_isPreorder_iff M B.mem B.func (B.index_lt hβ)
      (Book.name_mem hβ)).mp hg.1 _ hk).2.2
    have hw := ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hβ)) hk
    rw [← hw] at hcol ⊢
    exact hcol.countableTraces hc htr
  exact .inr hset

/-- The category profile with small uniformity and large covering number,
equal powers of `ℵ₀` and `ℵ₁`, no uncountable `Q`-set and Souslin's hypothesis. -/
theorem exists_noTree : ∃ N : CTM.{u},
    (withoutTree false true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier := by
  obtain ⟨M, hCH, B, hm, G, hG, ht, hq, hn, hcov, hc, hp⟩ :=
    exists_mild_noSouslin_noQSet_cohen.{u}
  have hv := InvariantValues.of_small_uniformity hn hcov
  exact ⟨_, hv.holds_withoutTree (continuumEqAleph2In_implies_not_chIn hc)
    (iff_of_false Bool.false_ne_true (not_not_intro hp)) ht hq, hc,
    of_iteration hCH hG (traceSteps_of_mild hm) hcov⟩

assert_standard_axioms exists_noTree

end TopologyByExample.Forcing.TraceAut
