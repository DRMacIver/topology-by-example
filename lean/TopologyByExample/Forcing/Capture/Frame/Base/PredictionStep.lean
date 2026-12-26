/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.PredictionGuide
public import TopologyByExample.Forcing.Capture.Frame.Base.FanLists
public import TopologyByExample.Forcing.Capture.Steps.Fan.Localize
public import TopologyByExample.Forcing.Capture.Steps.Fan.Centred
public import TopologyByExample.Forcing.Capture.Steps.Fan.Reals

/-!
# A prediction step

At any prescribed speed there is a σ-centred ultrafilter Laver forcing
which provides a predictor at that speed. It adds a dominating real and
an unsplit set, preserves binary Souslin trees, and localizes bounded
functions. We record the stronger uniform properties of its filter for
the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y : ZFSet.{u}}

open CreatureQSet ProperIteration
open PartitionForcing.Different

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {X C U e f : ZFSet.{u}}

/-- The requirements on the ultrafilter at a node of a Laver tree. -/
structure NodeFilter (M V : Set ZFSet.{u}) [TransitiveModel M] [TransitiveModel V]
    (S B U : ZFSet.{u}) : Prop where
  /-- The filter belongs to the current model. -/
  mem : U ∈ V
  /-- A free ultrafilter. -/
  ultra : Narrow.IsUltra V U
  /-- Measurability of the limits. -/
  limits : Measurable S B U
  /-- Uniform lists for all parameters. -/
  lists : Lists M V S B U

/-- At each speed we can take a fixed ultrafilter satisfying all the requirements. -/
theorem node_predicting (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (hl : Localizes M V S B) (hc : Recoding V X C) (hf : f ∈ omegaFunsIn V) :
    ∃ U e, NodeFilter M V S B U ∧ e ∈ V ∧ IsInjection (finSeqs ZFSet.omega) ZFSet.omega e ∧
      Predicting U e f (ran C) := by
  obtain ⟨e, he, hi⟩ := isCountableIn_finSeqs_omega (M := V)
  obtain ⟨U, hu, hu', hm, hl, hp, -⟩ := prediction_guide hmv F hs hl hc he hi hf
    (decision_tasks F hs)
  exact ⟨U, e, ⟨hu, hu', hm, hl⟩, he, hi, hp⟩

/-- The branch captures the nested family whenever all fans respect the requests. -/
theorem capture {D : CaptureFan.System V} {G : Set ZFSet.{u}} (hG : IsGeneric D.poset G)
    (hp : ∀ t ∈ finSeqs ZFSet.omega, Predicting (D.fan t) e f X) :
    Captures e f X (CaptureFan.branch G) := by
  intro x hx k hk
  have h := hp _ empty_mem_finSeqs_omega x hx k hk
  have hv := trans (D.mem _ (empty_mem V)) h
  exact CaptureFan.System.eventually hG (R := fun _ l ↦ l ∈ request e f x k) (by zfdef)
    fun t ht ↦ ⟨_, hp t ht x hx k hk, fun _ h ↦ h⟩

/-- A prediction step with all its one-step preservation properties. -/
theorem prediction_step {N : CTM.{u}} (hmn : M ⊆ N.carrier) (F : Frame N.carrier S X B)
    (hs : Stored N.carrier S B) (hl : Localizes M N.carrier S B)
    (hc : Recoding N.carrier X C) (hf : f ∈ omegaFunsIn N.carrier) :
    ∃ U, ∃ hu : NodeFilter M N.carrier S B U, let Q := CaptureFan.poset hu.mem hu.ultra
      IsSigmaCentredIn N.carrier Q ∧ AddsDominating N Q ∧ AddsUnsplit N Q ∧
      PreservesSouslin N Q ∧ ∀ G, ∀ hG : IsGeneric Q G,
        LocalizesIn (widths M) (Bound M) N.carrier (N.extend Q hG).carrier ∧
        ∃ g ∈ omegaFunsIn (N.extend Q hG).carrier, Predicts f (ran C) g := by
  obtain ⟨U, e, hu, he, hi, hp⟩ := node_predicting hmn F hs hl hc hf
  refine ⟨U, hu, CaptureFan.isSigmaCentred hu.mem hu.ultra, CaptureFan.addsDominating _ _,
    CaptureFan.addsUnsplit _ _, CaptureFan.preservesSouslin _ _, ?_⟩
  intro G hG
  have hsub : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hcap := capture (D := CaptureFan.const hu.mem hu.ultra) hG (e := e) (f := f)
    (X := ran C) (fun _ _ ↦ hp)
  refine ⟨CaptureFan.localizesIn _ _ hmn (hu.lists.hasLists hmn F.alg hs hu.ultra) hG,
    hcap.predicts (hsub he) hi (CaptureFan.branch_mem hG) (mem_omegaFunsIn.mp hf).2 ?_⟩
  intro x hx
  obtain ⟨hx, hh⟩ := mem_omegaFunsIn.mp (hc.candidate.reals hx)
  exact mem_omegaFunsIn.mpr ⟨hsub hx, hh⟩

end Trace

end TopologyByExample.Forcing.Capture
