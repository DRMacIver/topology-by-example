/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Reaching.SilverCohen
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.TreeNames
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.ThreeIterands
import TopologyByExample.Forcing.PartitionPromise.SouslinFree
import TopologyByExample.Forcing.Unpredictable.Relation
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.Dense
import all TopologyByExample.Forcing.TrivialGluing.Core
import all TopologyByExample.Theorems.Consolidated.OcaTrivial
import all TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Reaching.SilverCohen

/-!
# Automorphisms in the last model, for catching iterands

Consider a countable support iteration of length `ω₂` which uses Silver forcing at the stages in a
reaching set, and at the stages in another reaching set iterands which add a real catching the
partial functions copying it. In the last model each automorphism of the subsets of `ω` modulo
finite sets is induced by a relation with finite rows. The proofs are those for separable iterands.

* `exists_cover_of_catching`: a sequence containing all partial functions which induce the
  automorphism.
* `automorphismsInducedIn_of_silver_of_catching`: the theorem.
* `automorphismsInducedIn_silverMix_of_catching`: the theorem for the iteration with two further
  iterands.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.TrivialGluing

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.FilterMiller
open Forcing.TrivialInPowerRows Forcing.MillerReflect Forcing.ProperIteration
open Forcing.LaverHitting.Successor (stage)
open Forcing.PartitionPromise
open TrivialAutomorphisms (ReflectsTo below)
open Forcing.Silver (silverSpec supplies_silver supplies_silver_isPicIn
  supplies_silver_rowPreserving)

variable {M : CTM.{u}}

section Stages

variable {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}} {f U U' : ZFSet.{u}}

/-- **One sequence contains all partial functions which induce the automorphism.** This holds in
the last model if the iterands at the stages in a reaching set are catching. -/
theorem exists_cover_of_catching (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hrow : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K (hK : IsGeneric (stage S hγ) K),
      KeepsEscape (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hG : IsGeneric (last S) G) (hU : letI := (M.extend _ hG).model
      Reaching (M.extend _ hG).carrier U)
    (hS : ∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ U →
      CountablyBounded (M.extend _ hG).carrier ξ →
        Catching (At hξ hG) ((csIterStageQ M S hξ).eval (part_generic hξ hG)))
    (hf : f ∈ M.carrier) (hfn : IsName (last S).P f)
    (hF : ZFSet.IsFunc (powersetIn (M.extend _ hG).carrier ZFSet.omega)
      (powersetIn (M.extend _ hG).carrier ZFSet.omega) (val G f))
    (hL : LiftsAut (powersetIn (M.extend _ hG).carrier ZFSet.omega) ZFSet.omega (val G f)) :
    ∃ h : ℕ → Set (ℕ × ℕ), Real (M.extend _ hG).carrier {q : ℕ × ℕ × ℕ | q.2 ∈ h q.1} ∧
      (∀ k, PartialInj (h k)) ∧ ∀ X, Real (M.extend _ hG).carrier X →
        InducesOn (M.extend _ hG).carrier (val G f) X → ∃ k, (X \ h k).Finite := by
  obtain ⟨ξ, hξ, hξU, -, hb, hR, hmiss⟩ := exists_stageReflects hAll hCH hG hU hf hfn hF hL
    aleph1In_mem_aleph2In
  have hξs := isOrdinal_aleph2In.isTransitive _ hξ
  obtain ⟨h, h1, h2, h3⟩ := exists_candidates_of_name_of_catching (α := aleph2In M.carrier) (f := f)
    (F := {X | Real (At hξ hG).carrier X ∧
      InducesOn (At hξ hG).carrier (below (At hξ hG).carrier (val G f)) X})
    hAll.proper isLimitOrdinal_aleph2In.2.2 hrow
    (fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (fun h ↦ h ▸ hξ) fun h ↦ hξs h)
    (part_generic hξ hG) (hS ξ hξ hξU hb) hG rfl hG.one_mem hf hfn (fun X hX ↦ hX.1)
    fun H hH _ hHK ↦ ⟨hR.func H hH hHK, hR.lifts H hH hHK, fun X hX ↦
      hR.induces X hX.1 hX.2 H hH hHK⟩
  refine ⟨h, Unpredictable.carrier_upTo hξs hG h1, h2, ?_⟩
  by_contra! hno
  obtain ⟨X, hX, hXi, hXh⟩ := hno
  obtain ⟨Y, hY, hYi, hYh⟩ := hmiss h h1 ⟨X, hX, hXi, hXh⟩
  obtain ⟨k, hk⟩ := h3 Y ⟨hY, hYi⟩
  exact hYh k hk

/-- **Silver forcing on a reaching set and catching iterands on another.** In the last model each
automorphism of the subsets of `ω` modulo finite sets is induced by a relation with finite rows. -/
theorem automorphismsInducedIn_of_silver_of_catching
    (hAll : AllPic S) (hCH : CHIn M.carrier)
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
  obtain ⟨h, h1, h2, h3⟩ := exists_cover_of_catching hAll hCH hrow hG (hU'.extend hAll hCH hG) hS
    hf hfn hF hL
  refine exists_inducesMap_of_rows hΦ hF hL h1 h2 h3 fun c hc hci ↦ ?_
  obtain ⟨b, hbc, hb, hbi, g, hg, hgf, hi⟩ := exists_inducedOn_last hAll hCH hrow hG
    (hU.extend hAll hCH hG) hQ hΦ hF hL hc hci
  exact ⟨b, g, hb, hbc, hbi, hg, hgf, fun d hd hdb ↦ by
    rw [image_eq_img]
    exact hi d hd hdb⟩

end Stages

variable {A B C : CSIterSpec M (aleph2In M.carrier)} {T : ZFSet.{u}}

/-- **Automorphisms in the last model of the iteration** which uses at the limit stages a catching
iterand in `T` and Silver forcing outside `T`, and at the other stages two further iterands. -/
theorem automorphismsInducedIn_silverMix_of_catching (hCH : CHIn M.carrier) (hT : T ∈ M.carrier)
    (h1 : letI := M.model
      Reaching M.carrier T)
    (h2 : letI := M.model
      Reaching M.carrier (aleph2In M.carrier \ T))
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hAk : Supplies A fun N Q ↦ KeepsEscape N.carrier Q) (hAs : Supplies A Catching)
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q)
    (hBk : Supplies B fun N Q ↦ KeepsEscape N.carrier Q)
    (hC : Supplies C fun N Q ↦ IsPicIn N.carrier Q)
    (hCk : Supplies C fun N Q ↦ KeepsEscape N.carrier Q)
    {G : Set ZFSet.{u}} (hG : IsGeneric (last (silverMix A B C hT)) G) :
    letI := (M.extend _ hG).model
    AutomorphismsInducedIn (M.extend _ hG).carrier := by
  have := M.model
  have := (M.extend _ hG).model
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hSk := (supplies_silver_rowPreserving (M := M)).mono fun _ _ h ↦ h.keepsEscape
  have hk := supplies_limitMix (Φ := fun N Q ↦ KeepsEscape N.carrier Q)
    (supplies_mix hT hAk hSk) hBk
  refine automorphismsInducedIn_of_silver_of_catching
    (allPic_alternate (supplies_limitMix (Φ := fun N Q ↦ IsPicIn N.carrier Q)
      (supplies_mix hT hA supplies_silver_isPicIn) hB) hC) hCH
    (fun γ hγ K hK ↦ alternate_stage (Φ := fun N Q ↦ KeepsEscape N.carrier Q) hk hCk hγ hK)
    hG h2 h1
    (fun ξ hξ hξT hb ↦ limit_stage_of_notMem hT supplies_silver hξ
      (limit_of_countablyBounded hMN hξ hb) (ZFSet.mem_sdiff.mp hξT).2 _)
    fun ξ hξ hξT hb ↦ limit_stage_of_mem hT hAs hξ (limit_of_countablyBounded hMN hξ hb) hξT _

end TopologyByExample.TrivialGluing
