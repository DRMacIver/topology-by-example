/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Builds
public import TopologyByExample.Forcing.Cichon.Reflection.SameReals
public import TopologyByExample.Forcing.NoNewReals.Main
import TopologyByExample.Forcing.Cohen.ChainCondition
import TopologyByExample.Forcing.Cohen.ClubGuessing
import TopologyByExample.Forcing.Cohen.NSVTower
import TopologyByExample.Forcing.CountablyClosed.Diamond
import TopologyByExample.Forcing.CountablyClosed.DiamondNames
import TopologyByExample.Forcing.CountablyClosed.Models
import TopologyByExample.Forcing.Preservation.PowerOfAleph2

/-!
# Switching the two CH profiles without adding a real

The forcing adding one subset of ω₁ by countable conditions forces diamond
over any ground. This also supplies CH when the starting continuum is
larger. In the other direction Jensen's iteration over CH destroys all
binary Souslin trees.

The iteration step adapts the application of `iterSpec_spec` in
`Forcing.NoNewReals.Main` by Claude (Anthropic's AI model).

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Cichon

open Reflection TransitiveModel UniverseProfile

/-- All thirteen fields at the new model, with the original reals. -/
structure CHVisit (M : CTM.{u}) (sh : Bool) (N : CTM.{u}) : Prop where
  /-- The extension adds no real. -/
  same : SameReals M.carrier N.carrier
  /-- Whether Souslin's hypothesis holds is the only choice left by CH. -/
  profile : (continuumHypothesis sh).Holds N.carrier

namespace CHVisit

variable {M N K : CTM.{u}} {sh : Bool}

private theorem compose (h : SameReals M.carrier N.carrier)
    (g : SameReals N.carrier K.carrier) : SameReals M.carrier K.carrier :=
  ⟨h.subset.trans g.subset, fun f hf ↦ h.old f (g.space.symm ▸ hf)⟩

theorem here (h : (continuumHypothesis sh).Holds M.carrier) : CHVisit M sh M :=
  ⟨⟨Set.Subset.rfl, fun _ hf ↦ (mem_omegaFunsIn.mp hf).1⟩, h⟩

theorem addTree (hr : SameReals M.carrier N.carrier)
    (h : ¬ (continuumHypothesis false).Holds N.carrier) :
    N.Next (CHVisit M false) := by
  have ha : ({∅} : ZFSet.{u}) ∈ N.carrier := singleton_mem (empty_mem N.carrier)
  let P := addOmega1Poset N.carrier _ ha
  refine CTM.Next.of_change N P (fun hv ↦ h hv.profile) fun _ hg ↦ ?_
  have hd := addOmega1Poset_forces_diamondIn N ha (ZFSet.mem_singleton.mpr rfl) hg
  have hc := (isCountablyClosedIn_iff_isSigmaClosed P).mp (addOmega1Poset_isCountablyClosed ha)
  exact ⟨compose hr (.of_sigma_closed N hc hg), holds_continuumHypothesis
    (diamondIn_implies_chIn hd) false (iff_of_false Bool.false_ne_true
      (not_not_intro (diamondIn_implies_existsBinarySouslinTreeIn hd)))⟩

open NoNewReals ProperIteration TreePoset in
theorem killTrees (h : CHVisit M false N) : N.Next (CHVisit M true) := by
  have hk := aleph2In_mem (M := N.carrier)
  have ho := isOrdinal_aleph2In (M := N.carrier)
  let P := csIterPoset N (iterSpec N hk ho) (ZFSet.mem_insert _ _)
  refine CTM.Next.of_change N P (fun hv ↦ Bool.false_ne_true
    (h.profile.souslinHypothesis.mpr (hv.profile.souslinHypothesis.mp rfl))) fun G hg ↦ ?_
  obtain ⟨hn, hc, hs⟩ := iterSpec_spec (h.profile.ch.mp rfl) hk ho hg
  refine ⟨compose h.same ⟨subset_genericExtension P hg.one_mem, ?_⟩,
    holds_continuumHypothesis hc true (iff_of_true rfl hs)⟩
  intro f hf
  obtain ⟨hm, hfun⟩ := mem_omegaFunsIn.mp hf
  exact hn G hg _ (prod_mem omega_mem omega_mem) f hm hfun.1
    (isCountableIn_of_subset hm (prod_mem omega_mem omega_mem) hfun.1
      hasInjectionIn_omega_prod_omega)

/-- Each switch works for every generic and is strict because it changes the tree assertion. -/
theorem switch (h : CHVisit M sh N) : N.Next (CHVisit M (!sh)) := by
  cases sh
  · exact h.killTrees
  · exact addTree h.same fun hv ↦ Bool.false_ne_true
      (hv.souslinHypothesis.mpr (h.profile.souslinHypothesis.mp rfl))

end CHVisit

end TopologyByExample.Forcing.Cichon
