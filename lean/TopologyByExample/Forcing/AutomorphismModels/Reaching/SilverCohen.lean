/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SilverModels.Models
public import TopologyByExample.Forcing.AutomorphismModels.Reaching.Last
import TopologyByExample.Forcing.AutomorphismModels.Silver.Dense

/-!
# A mixture of Silver and Cohen forcing

Over a model of CH and of the diamond principle for stationary systems, consider the countable
support iteration of length `ω₂` which uses Cohen forcing at the stages in a suitable set `T`, and
Silver forcing at the other stages. In its last model each automorphism of the subsets of `ω` modulo
finite sets is induced by a relation with finite rows.

* `automorphismsInducedIn_of_silver`: the theorem for iterations with Silver forcing at the stages
  in one reaching set and catching iterands at the stages in another.
* `exists_silver_cohen_automorphismsInducedIn`: the mixture.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.TrivialGluing

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.FilterMiller
open Forcing.TrivialInPowerRows Forcing.MillerReflect Forcing.ProperIteration
open Forcing.LaverHitting.Successor (stage)
open Forcing.Silver (silverSpec supplies_silver supplies_silver_isPicIn
  supplies_silver_rowPreserving)

variable {M : CTM.{u}}

/-- **Silver forcing on a reaching set and catching iterands on another.** In the last model each
automorphism of the subsets of `ω` modulo finite sets is induced by a relation with finite rows. -/
theorem automorphismsInducedIn_of_silver_of_chStages {S : CSIterSpec M (aleph2In M.carrier)}
    {G : Set ZFSet.{u}} {U U' : ZFSet.{u}} (hAll : CHStages S)
    (hrow : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K (hK : IsGeneric (stage S hγ) K),
      KeepsEscape (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hG : IsGeneric (last S) G)
    (hU : Reaching M.carrier U) (hU' : Reaching M.carrier U')
    (hQ : ∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ U →
      CountablyBounded (M.extend _ hG).carrier ξ →
        ∃ h : M.carrier ⊆ (At hξ hG).carrier,
          (csIterStageQ M S hξ).eval (part_generic hξ hG) = Silver.silver h)
    (hS : ∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ U' →
      CountablyBounded (M.extend _ hG).carrier ξ →
        Catching (At hξ hG) ((csIterStageQ M S hξ).eval (part_generic hξ hG))) :
    letI := (M.extend _ hG).model
    AutomorphismsInducedIn (M.extend _ hG).carrier := by
  have := (M.extend _ hG).model
  intro Φ hΦ hF hL
  obtain ⟨f, hf, hfn, rfl⟩ := id hΦ
  obtain ⟨h, h1, h2, h3⟩ := exists_cover_of_chStages hAll hrow hG
    (hU'.extend_of_chStages hAll hG) hS hf hfn hF hL
  refine exists_inducesMap_of_rows hΦ hF hL h1 h2 h3 fun c hc hci ↦ ?_
  obtain ⟨b, hbc, hb, hbi, g, hg, hgf, hi⟩ := exists_inducedOn_last_of_chStages hAll hrow hG
    (hU.extend_of_chStages hAll hG) hQ hΦ hF hL hc hci
  exact ⟨b, g, hb, hbc, hbi, hg, hgf, fun d hd hdb ↦ by
    rw [image_eq_img]
    exact hi d hd hdb⟩

@[inherit_doc automorphismsInducedIn_of_silver_of_chStages]
theorem automorphismsInducedIn_of_silver {S : CSIterSpec M (aleph2In M.carrier)}
    {G : Set ZFSet.{u}} {U U' : ZFSet.{u}} (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hrow : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K (hK : IsGeneric (stage S hγ) K),
      KeepsEscape (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hG : IsGeneric (last S) G)
    (hU : Reaching M.carrier U) (hU' : Reaching M.carrier U')
    (hQ : ∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ U →
      CountablyBounded (M.extend _ hG).carrier ξ →
        ∃ h : M.carrier ⊆ (At hξ hG).carrier,
          (csIterStageQ M S hξ).eval (part_generic hξ hG) = Silver.silver h)
    (hS : ∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ U' →
      CountablyBounded (M.extend _ hG).carrier ξ →
        Catching (At hξ hG) ((csIterStageQ M S hξ).eval (part_generic hξ hG))) :
    letI := (M.extend _ hG).model
    AutomorphismsInducedIn (M.extend _ hG).carrier :=
  automorphismsInducedIn_of_silver_of_chStages (hAll.chStages hCH) hrow hG hU hU' hQ hS

/-- **The mixture of Silver and Cohen forcing.** Over a model of CH and of the diamond principle for
stationary systems there is a set `T` of stages such that, in the last model of the iteration with
Cohen forcing at the stages in `T` and Silver forcing at the others, each automorphism of the
subsets of `ω` modulo finite sets is induced by a relation with finite rows. -/
theorem exists_silver_cohen_automorphismsInducedIn (hCH : CHIn M.carrier)
    (hD : DiamondStatIn M.carrier) :
    ∃ T, ∃ hT : T ∈ M.carrier, ∀ G, ∀ hG : IsGeneric
      (last (mix (cohenSpec M aleph2In_mem isOrdinal_aleph2In) (silverSpec M) hT)) G,
      letI := (M.extend _ hG).model
      AutomorphismsInducedIn (M.extend _ hG).carrier := by
  have := M.model
  obtain ⟨T, hT, h1, h2⟩ := exists_reaching_split hD
  have hAk := (supplies_cohen_rowPreserving M aleph2In_mem isOrdinal_aleph2In).mono
    fun _ _ h ↦ h.keepsEscape
  have hBk := (supplies_silver_rowPreserving (M := M)).mono fun _ _ h ↦ h.keepsEscape
  refine ⟨T, hT, fun G hG ↦ automorphismsInducedIn_of_silver
    (allPic_mix hT (supplies_cohen_isPicIn M _ _) supplies_silver_isPicIn) hCH
    (fun γ hγ K hK ↦ ?_) hG h2 h1
    (fun ξ hξ hξT _ ↦ mix_of_notMem hT supplies_silver hξ (ZFSet.mem_sdiff.mp hξT).2 _)
    fun ξ hξ hξT _ ↦ mix_of_mem hT
      (supplies_cohen_catching M _ _) hξ hξT _⟩
  by_cases h : γ ∈ T
  exacts [mix_of_mem hT hAk hγ h hK, mix_of_notMem hT hBk hγ h hK]

end TopologyByExample.TrivialGluing
