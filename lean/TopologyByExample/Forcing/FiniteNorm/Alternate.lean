/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureModel.Iteration
public import TopologyByExample.Forcing.FiniteNorm.AlternateBounding
import TopologyByExample.Forcing.FiniteNorm.Unbounded

/-!
# The iteration of splitting posets with almost bounding posets

We iterate `ω₂` times with countable support, and use splitting posets at the stages with a task and
the iterands of an almost bounding iteration which localizes functions at the others. As in the
case where the iterands preserve sets of intervals, the graphs of the family form an uncountable
`Q`-set in the last model, and `cov(ℳ) = ℵ₁`. The functions of the first model are unbounded in the
last one, so `𝔟 = ℵ₁`. If unsplit reals are added at arbitrarily late stages, then `𝔰 = 𝔠 = ℵ₂`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FiniteNorm

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration
open CreatureModel
open CreatureQSet hiding Avoiding

variable {M : CTM.{u}} (F : SplittingPoset M)

/-- The iteration `T` consists of almost bounding posets and can be used at the stages without a
task. -/
structure IsCompanion (T : CSIterSpec M (aleph2In M.carrier)) : Prop extends F.IsLocalizing T where
  almostBounding : Supplies T fun N Q ↦ AlmostBounding N.carrier Q

variable {F} in
/-- In the presence of splitting tasks, almost bounding iterands preserve an unbounded
family of size `ℵ₁`. Cofinally many unsplit reals defeat every splitting family of that size.
Neither assertion requires localization by the other iterands. -/
theorem bounding_and_not_splitting {T : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
    {b : ZFSet.{u}} (hb : b ∈ M.carrier) (hAll : AllPic (F.withSplitting hb T))
    (ha : Supplies T fun N Q ↦ AlmostBounding N.carrier Q) (hCH : CHIn M.carrier)
    (hr : Cofinally (F.withSplitting hb T) AddsUnsplit)
    (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G) :
    BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  have hprop := hAll.proper
  have hs := hAll.not_splitting hCH hG fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, h⟩ := hr α hα
    exact ⟨β, hβ, hαβ, fun hβ K hK ↦ (h hβ K hK).not_split⟩
  have hbd := boundingNumberEqAleph1In_iteration hCH hprop (fun γ hγ K hK ↦
    F.withSplitting_stage hb (Φ := fun N Q ↦ AlmostBounding N.carrier Q)
      (F.E.supplies_spec hb fun N hN _ _ hd hg ↦ .of_givesBounding (F.bounding N hN hd hg))
      ha hγ hK) (ZFSet.mem_insert _ _) hG
  exact ⟨hbd, hs⟩

variable {F} in
/-- **The last model.** Suppose that unsplit reals are added at arbitrarily late stages. Over a
model of GCH there is an uncountable `Q`-set, `𝔟 = cov(ℳ) = ℵ₁ < 𝔰` and `2^ℵ₁ = 𝔠 = ℵ₂`. -/
theorem IsCompanion.last_model {T : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
    (hT : IsCompanion F T) {b : ZFSet.{u}} (hb : b ∈ M.carrier)
    (hGCH : GCHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b)
    (hr : Cofinally (F.withSplitting hb T) AddsUnsplit)
    (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G) :
    ExistsQSetIn (M.extend _ hG).carrier ∧ MeagreCoveringEqAleph1In (M.extend _ hG).carrier ∧
      BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier := by
  obtain ⟨hbd, hs⟩ := bounding_and_not_splitting hb (hT.allPic hb) hT.almostBounding
    (gchIn_implies_chIn hGCH) hr hG
  obtain ⟨hQ, hcov, hc, hp⟩ := hT.last_model_of_not_ch hb hGCH hbf hbs hG
    fun h ↦ hs (chIn_implies_splittingNumberEqAleph1In h)
  exact ⟨hQ, hcov, hbd, hs, hc, hp⟩

end TopologyByExample.Forcing.FiniteNorm
