/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.AtPoint.Common

/-!
# Iterations of the point-family posets

Nontrivial stages occur only where the tower supplies two auxiliary models.
This suffices for the ordinary fusion argument and also for extending a good
trace at a successor stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel PPointLimit TreePoset NoNewReals PointProduct.Single

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {o c H J I K θ₀ θ X n : ZFSet.{u}}

/-- At a stage with two auxiliary models the iteration can select a point-family order.
All other stages have just the largest element. -/
structure PointChain (S : CSIterSpec M κ) (o : ZFSet.{u}) : Prop where
  top : TopName S o
  proper : CSIterAllProper M S
  stages : ∀ c (hc : c ∈ κ),
    (PairStage c ∧ ∀ G (hG : IsGeneric (before S hc) G),
      Eligible (M.extend _ hG) ((csIterStageQ M S hc).eval hG)) ∨
    ∀ G (hG : IsGeneric (before S hc) G), ∀ q ∈ ((csIterStageQ M S hc).eval hG).P, q = ∅

namespace PointChain

variable (h : PointChain S o)
include h

theorem chain : ChainIter S o := by
  refine ⟨h.top, h.proper, fun c hc G hG ↦ ChainMasters.withParams ?_⟩
  rcases h.stages c hc with ⟨-, ha⟩ | ht
  · exact (ha G hG).chainMasters
  exact (trivial_stage (ht G hG)).1

theorem filters (c) (hc : c ∈ κ) (θ K) : ExtendsAt S o θ K hc := by
  have h1 (G) (hG : IsGeneric (before S hc) G) := aleph1_stage h.proper _ hG
  rcases h.stages c hc with ⟨hp, ha⟩ | ht
  · exact .inr ⟨hp, extendsFiltersWith h.top hc h.proper (common h1 ha)⟩
  exact .inl (ExtendsFiltersWith.single
    (extendsFiltersWith h.top hc h.proper (AtSuccessor.empty_common h1 ht)))

theorem fusion : FusionIter S o := h.chain.fusion_of_steps h.filters

theorem step (hc : c ∈ κ) (hcK : c ∈ K) (hn : NoNew (before S hc))
    (hx : CtxWith S o θ₀ θ K X n (goodTraces M.carrier H J K))
    (s : AtSuccessor (before S hc) H J I (full S).P K) :
    StepWith S K n c (insert c c) (goodTraces M.carrier H J K) := by
  rcases h.stages c hc with ⟨hp, ha⟩ | ht
  · exact hx.step_succ hc hcK hn
      (extendsFiltersKeeping h.top hc (R := (· ∈ ·))
        (Y := fun _ hG ↦ SplittingLimit.Keeps H J K hG ((csIterStageQ M S hc).eval hG))
        h.proper (fun _ _ ↦ s.common ha)
        (transfers (θ := θ₀) (H := H) (K := K) h.top h.proper hc hn s.system.reg))
      (hx.tower.pair hcK hc hp)
  exact SplittingLimit.step_succ hx hc hcK hn s.system.reg (s.trivial ht)

end PointChain

end TopologyByExample.Forcing.SplittingLimit
