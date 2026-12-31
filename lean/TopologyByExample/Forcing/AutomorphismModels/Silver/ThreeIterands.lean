/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AutomorphismModels.Silver.Prepared
import TopologyByExample.Forcing.PartitionPromise.SouslinFree

/-!
# Silver forcing with three other iterands

Let `T` be a reaching set of ordinals below `ω₂` whose complement is reaching. Consider the
countable support iteration of length `ω₂` which uses at a limit stage an iterand which adds a real
catching the partial functions copying it, for example Cohen or random forcing for one real, if the
stage belongs to `T`, and Silver forcing if it does not. At the other even stages and at the odd
stages it uses two further iterands, which only have to satisfy the isomorphism condition and to
preserve the rows used for escaping pairs. In the last model each automorphism of the subsets of
`ω` modulo finite sets is induced by a relation with finite rows.

* `silverMix`: the iteration.
* `automorphismsInducedIn_silverMix`: the theorem.
* `cofinally_silverMix_left`, `cofinally_silverMix_right`: the iterands at the limit stages occur
  cofinally.

This file was written by Claude (Anthropic's AI model) and refactored by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialInPowerRows

open TransitiveModel ProperIteration PartitionPromise MillerReflect TrivialGluing Silver
open LaverHitting.Successor (stage)

variable {M : CTM.{u}} {A B C : CSIterSpec M (aleph2In M.carrier)} {T : ZFSet.{u}}
  {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}

/-- The iteration which uses at the limit stages the iterand of `A` in `T` and Silver forcing
outside `T`, at the other even stages the iterand of `B`, and at the odd stages the iterand of
`C`. -/
noncomputable abbrev silverMix (A B C : CSIterSpec M (aleph2In M.carrier)) (hT : T ∈ M.carrier) :
    CSIterSpec M (aleph2In M.carrier) :=
  alternate (limitMix (mix A (silverSpec M) hT) B) C

/-- A property which all four iterands have holds at each stage. -/
theorem silverMix_stage (hT : T ∈ M.carrier) (hA : Supplies A Φ) (hS : Supplies (silverSpec M) Φ)
    (hB : Supplies B Φ) (hC : Supplies C Φ) {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier)
    {K : Set ZFSet.{u}} (hK : IsGeneric (csIterPoset M (silverMix A B C hT)
      (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (silverMix A B C hT) hγ).eval hK) :=
  alternate_stage (supplies_limitMix (supplies_mix hT hA hS) hB) hC hγ hK

/-- The first iterand occurs cofinally. -/
theorem cofinally_silverMix_left (hT : T ∈ M.carrier) (hTr : letI := M.model
    Reaching M.carrier T) (h : Supplies A Φ) : Cofinally (silverMix A B C hT) Φ :=
  sameOnLimits_alternate.cofinally_left hTr h

/-- Silver forcing occurs cofinally. -/
theorem cofinally_silverMix_right (hT : T ∈ M.carrier) (hTr : letI := M.model
    Reaching M.carrier (aleph2In M.carrier \ T)) (h : Supplies (silverSpec M) Φ) :
    Cofinally (silverMix A B C hT) Φ :=
  sameOnLimits_alternate.cofinally_right hTr h

/-- **Automorphisms in the last model of the iteration** which uses at the limit stages a catching
iterand in `T` and Silver forcing outside `T`, and at the other stages two further iterands. -/
theorem automorphismsInducedIn_silverMix (hCH : CHIn M.carrier) (hT : T ∈ M.carrier)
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
  have hSk := (supplies_silver_rowPreserving (M := M)).mono fun _ _ h ↦ h.keepsEscape
  have hk := supplies_limitMix (Φ := fun N Q ↦ KeepsEscape N.carrier Q)
    (supplies_mix hT hAk hSk) hBk
  have hAll := allPic_alternate (supplies_limitMix (Φ := fun N Q ↦ IsPicIn N.carrier Q)
    (supplies_mix hT hA supplies_silver_isPicIn) hB) hC
  exact (BranchingTower.Prepared.of_limits hAll hCH
    (fun _ hγ _ hK ↦ alternate_stage (Φ := fun N Q ↦ KeepsEscape N.carrier Q) hk hCk hγ hK)
    hG h1 h2 sameOnLimits_alternate hAs).automorphismsInducedIn

end TopologyByExample.Forcing.TrivialInPowerRows
