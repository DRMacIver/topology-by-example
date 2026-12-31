/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MillerModels.GroupingIterands
public import TopologyByExample.Forcing.MillerModels.StageGrouping
public import TopologyByExample.Forcing.Principles.Miller
public import TopologyByExample.Forcing.ProperModels.LimitStages

/-!
# The grouping principle after a countable support iteration

Consider a countable support iteration of length `ω₂` over a model of CH whose iterands satisfy
the isomorphism condition. If the iterands at limit stages are grouping, then the last model
satisfies the grouping principle: given at most `ℵ₁` families, some limit stage contains
subfamilies with the interval property for the functions of the stage, and the generic set of this
stage is almost contained in a member of each. This covers an iterand used at every stage, and one
which alternates with another iterand, since limit ordinals are even.

The argument is that for the Miller iteration written by Codex (OpenAI's AI model) under the
direction of David R. MacIver, stated for all iterations of this kind.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel MillerReflect StageReflect MillerGrouping

variable {M : CTM.{u}} {A B C S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- The iterands of the iteration at limit stages satisfy `Φ`. -/
@[expose] def AtLimits (S : CSIterSpec M (aleph2In M.carrier))
    (Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop) : Prop :=
  ∀ α (hα : α ∈ aleph2In M.carrier), IsLimitOrdinal α → ∀ K
    (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hα)) K),
      Φ (M.extend _ hK) ((csIterStageQ M S hα).eval hK)

variable {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}

/-- What an iterand supplies holds at the limit stages of the iteration which uses it at all
stages. -/
theorem Supplies.atLimits (h : Supplies S Φ) : AtLimits S Φ := by
  intro α hα _ K hK
  exact h α hα _ rfl _ (csIterStageQ_QP _ hα) (csIterStageQ_Qle _ hα) (csIterStageQ_Qone _ hα) K hK

/-- What an iterand supplies holds at the limit stages if it alternates with another iterand. -/
theorem Supplies.atLimits_alternate (h : Supplies A Φ) : AtLimits (alternate A B) Φ :=
  fun _ hα hl _ hK ↦ mix_of_mem _ h hα (mem_evens_of_isLimitOrdinal hα hl) hK

/-- What an iterand supplies holds at the limit stages if it is used at the limit stages and this
iteration alternates with another one. -/
theorem Supplies.atLimits_limitMix (h : Supplies A Φ) :
    AtLimits (alternate (limitMix A B) C) Φ := by
  intro β hβ hl K hK
  have hs : β ∈ limits (aleph2In M.carrier) := ZFSet.mem_sep.mpr ⟨hβ, hl⟩
  have he := mem_evens_of_isLimitOrdinal hβ hl
  exact SameStage.stage (.trans (.mix_left _ he) (.mix_left _ hs)) h hβ hK

/-- For every limit stage there is a stage satisfying `Φ` whose model extends that
of the limit with the same functions and sequences of sets of natural numbers. -/
@[expose] def AfterLimits (hG : IsGeneric (full S) G)
    (Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop) : Prop :=
  ∀ α (hα : α ∈ aleph2In M.carrier), IsLimitOrdinal α →
    ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, (stage hG hα).carrier ⊆ (stage hG hβ).carrier ∧
      omegaFunsIn (stage hG hβ).carrier = omegaFunsIn (stage hG hα).carrier ∧
      funsIn (stage hG hβ).carrier ZFSet.omega (powersetIn (stage hG hβ).carrier ZFSet.omega) =
        funsIn (stage hG hα).carrier ZFSet.omega (powersetIn (stage hG hα).carrier ZFSet.omega) ∧
      ∀ K (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K),
        Φ (M.extend _ hK) ((csIterStageQ M S hβ).eval hK)

/-- The property is allowed to hold already at the limit. -/
theorem AtLimits.afterLimits (hS : AtLimits S Φ) (hG : IsGeneric (full S) G) : AfterLimits hG Φ :=
  fun α hα hl ↦ ⟨α, hα, fun _ h ↦ h, rfl, rfl, hS α hα hl⟩

/-- **Grouping after limit stages gives the grouping principle.** -/
theorem CHStages.millerGroupingIn (hAll : CHStages S) (hG : IsGeneric (full S) G)
    (hS : AfterLimits hG AddsGrouping) :
    MillerGroupingIn (M.extend _ hG).carrier := by
  intro D hD hsmall h
  obtain ⟨α, hα, hcb, href⟩ := reflect_grouping hG hAll hD hsmall h
  have hl := isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hα)
    (ground_subset hG (trans aleph2In_mem hα)) hcb
  obtain ⟨β, hβ, hαβ, he, -, hβS⟩ := hS α hα hl
  obtain ⟨H, hH, hsub⟩ := exists_step hG hβ
  obtain ⟨b, hb, hbi, hbE⟩ := hβS _ (generic_upTo hG hβ) H hH
  refine ⟨b, hsub hb, hbi, fun d hd ↦ ?_⟩
  obtain ⟨E, hE, hEd, hEω, hi⟩ := href d hd
  obtain ⟨a, ha, hba⟩ := hbE E (hαβ hE)
    (fun a ha ↦ ((mem_powersetIn omega_mem).mp (hEω ha)).2) (he.symm ▸ hi)
  exact ⟨a, hEd ha, hba⟩

/-- **Grouping at limit stages gives the grouping principle.** -/
theorem AllPic.millerGroupingIn (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hS : AtLimits S AddsGrouping)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    MillerGroupingIn (M.extend _ hG).carrier :=
  (hAll.chStages hCH).millerGroupingIn hG (hS.afterLimits hG)

end TopologyByExample.Forcing.ProperIteration
