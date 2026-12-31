/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AutomorphismModels.Reaching.SilverCohen
public import TopologyByExample.Forcing.Iteration.Iterand.Stages
public import TopologyByExample.Forcing.ProperModels.ReachingMix

/-!
# A criterion for trivial automorphisms at the limit of an iteration

Silver forcing and a catching iterand alternate according to a partition into reaching sets.
Only the limit stages are prescribed. The same criterion therefore applies with bookkeeping
for coding or destroying trees at the other stages.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BranchingTower

open TransitiveModel ProperIteration TrivialGluing TrivialInPowerRows MillerReflect Silver

variable {M : CTM.{u}} {S A : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {T : ZFSet.{u}} {hT : T ∈ M.carrier}

/-- An iteration of length `ω₂` over a model of CH whose iterands satisfy the isomorphism condition
and preserve the rows used for escaping pairs, with Silver forcing at the stages of uncountable
cofinality in one reaching set and catching iterands at those in another. -/
structure Prepared (S : CSIterSpec M (aleph2In M.carrier)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (last S) G) : Prop where
  /-- All iterands satisfy the isomorphism condition. -/
  pic : AllPic S
  /-- The ground model satisfies the continuum hypothesis. -/
  ch : CHIn M.carrier
  /-- All iterands preserve the rows used for escaping pairs. -/
  escape : AtStages S fun N Q ↦ KeepsEscape N.carrier Q
  /-- The stages with Silver forcing and with catching iterands. -/
  stages : ∃ U U', Reaching M.carrier U ∧ Reaching M.carrier U' ∧
    (∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ U → CountablyBounded (M.extend _ hG).carrier ξ →
      ∃ h : M.carrier ⊆ (At hξ hG).carrier,
        (csIterStageQ M S hξ).eval (part_generic hξ hG) = Silver.silver h) ∧
    ∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ U' → CountablyBounded (M.extend _ hG).carrier ξ →
      Catching (At hξ hG) ((csIterStageQ M S hξ).eval (part_generic hξ hG))

/-- Agreement at limit stages suffices, since the relevant stages have uncountable cofinality. -/
theorem Prepared.of_reaching {U V : ZFSet.{u}} (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hk : AtStages S fun N Q ↦ KeepsEscape N.carrier Q)
    (hG : IsGeneric (last S) G) (h1 : Reaching M.carrier U) (h2 : Reaching M.carrier V)
    (hs : SameAtLimits S (silverSpec M) U) (ha : SameAtLimits S A V) (hc : Supplies A Catching) :
    Prepared S hG := by
  have := (M.extend _ hG).model
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hl {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph2In M.carrier)
      (h : CountablyBounded (M.extend _ hG).carrier ξ) : IsLimitOrdinal ξ :=
    isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hξ)
      (hsub (TransitiveModel.trans aleph2In_mem hξ)) h
  exact ⟨hAll, hCH, hk, _, _, h1, h2,
    fun ξ hξ ht hb ↦ (hs ξ hξ (hl hξ hb) ht).stage supplies_silver hξ _,
    fun ξ hξ ht hb ↦ (ha ξ hξ (hl hξ hb) ht).stage hc hξ _⟩

/-- The two reaching sets may be complementary, prescribing one mix at all limits. -/
theorem Prepared.of_limits (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hk : AtStages S fun N Q ↦ KeepsEscape N.carrier Q)
    (hG : IsGeneric (last S) G) (h1 : Reaching M.carrier T)
    (h2 : Reaching M.carrier (aleph2In M.carrier \ T))
    (hs : SameOnLimits S (mix A (silverSpec M) hT)) (ha : Supplies A Catching) :
    Prepared S hG :=
  .of_reaching hAll hCH hk hG h2 h1
    (fun ξ hξ hl ht ↦ (hs ξ hξ hl).trans (.mix_right _ (ZFSet.mem_sdiff.mp ht).2))
    (fun ξ hξ hl ht ↦ (hs ξ hξ hl).trans (.mix_left _ ht)) ha

/-- Every automorphism in the last model has an inducing relation with finite rows. -/
theorem Prepared.automorphismsInducedIn {hG : IsGeneric (last S) G} (h : Prepared S hG) :
    letI := (M.extend _ hG).model
    AutomorphismsInducedIn (M.extend _ hG).carrier := by
  obtain ⟨U, U', h1, h2, h3, h4⟩ := h.stages
  exact automorphismsInducedIn_of_silver h.pic h.ch h.escape hG h1 h2 h3 h4

end TopologyByExample.Forcing.BranchingTower
