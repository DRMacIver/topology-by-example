/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Requests
public import TopologyByExample.Forcing.Capture.Steps.Wide.Orders
public import TopologyByExample.Forcing.Capture.Steps.Wide.FanVisit
public import TopologyByExample.Forcing.Capture.Steps.Wide.RequestDomain
public import TopologyByExample.Forcing.Capture.Steps.Wide.LocalPresent

/-!
# The meaning of a successful mixed stage

Separate the requirements on the next forcing from the recursion that
chooses a name for it. In particular the ordinary task is a property
of the actual system of filters. A marked task must be resolved in
every extension by the chosen order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CaptureIteration CaptureFrame CaptureTraces

/-- The information available after forcing through a proper initial segment. -/
structure Prefix (M V : CTM.{u}) (X S : ZFSet.{u}) : Prop
    extends CaptureModels.Present M.carrier V.carrier X S where
  /-- Includes the section property with fresh coordinates. -/
  full : Full V.carrier X
  /-- Localization over the original ground. -/
  localizes : Localizes M.carrier V.carrier X

/-- In a given intermediate model, one order realizes the proposed family
and supplies all the conclusions required for the request. -/
structure Response (M V : CTM.{u}) (X S W i Y : ZFSet.{u}) (R : FanTask.{u})
    (Q : ForcingPoset V.carrier) : Prop where
  /-- The guides have the right lists and the order preserves traces. -/
  guides : Guides M.carrier V X S W Q
  /-- On ordinary requests the filter system solves the fan task. -/
  fan : Y ⊆ Plan.requests M.carrier →
    ∃ F : CaptureFan.System V.carrier, Q = F.poset ∧ R i Y V F
  /-- A marked request adds a branch or destroys the chain condition. -/
  tree : ∀ T, T ⊆ CaptureBranch.slots (aleph1In M.carrier) → Y = insert (marker M.carrier) T →
    ∀ G, ∀ hg : IsGeneric Q G, CaptureBranch.Resolved V.carrier (V.extend _ hg).carrier T

variable {M V : CTM.{u}} {X S W i Y : ZFSet.{u}} {R : FanTask.{u}}
  {Q : ForcingPoset V.carrier}

theorem Response.ordinary (h : Guides M.carrier V X S W Q) (hn : marker M.carrier ∉ Y)
    (F : CaptureFan.System V.carrier) (he : Q = F.poset) (hr : R i Y V F) :
    Response M V X S W i Y R Q :=
  ⟨h, fun _ ↦ ⟨F, he, hr⟩, fun _ _ e ↦ (hn (e.symm ▸ ZFSet.mem_insert _ _)).elim⟩

theorem Response.marked (h : Guides M.carrier V X S W Q) (hm : marker M.carrier ∈ Y)
    (hr : ∀ G, ∀ hg : IsGeneric Q G,
      CaptureBranch.Resolved V.carrier (V.extend _ hg).carrier (Y \ {marker M.carrier})) :
    Response M V X S W i Y R Q := by
  refine ⟨h, fun hs ↦ (marker.not_requests (hs hm)).elim, ?_⟩
  intro T ht e G hg
  have he : Y \ {marker M.carrier} = T := by
    ext t
    rw [e, ZFSet.mem_sdiff, ZFSet.mem_singleton, ZFSet.mem_insert_iff]
    exact ⟨fun ⟨ha, hn⟩ ↦ ha.resolve_left hn,
      fun ha ↦ ⟨.inr ha, fun he ↦ marker.not_slots (ht (he ▸ ha))⟩⟩
  rw [← he]
  exact hr G hg

/-- The two local proof obligations for a uniform requirement. -/
structure Service (M : CTM.{u}) (X S Z : ZFSet.{u}) (A : Requirement.{u}) (R : FanTask.{u}) :
    Prop where
  /-- Ground parameters of the recipe. -/
  base : Base M.carrier X S
  /-- The coded task belongs to the original ground. -/
  parameter : Z ∈ M.carrier
  /-- At each prefix there is an admissible family. -/
  choose : ∀ {V : CTM.{u}}, Prefix M V X S → ∀ i ∈ M.carrier, ∀ Y ∈ V.carrier,
    ∃ W ∈ V.carrier, A.test V.carrier W Z i Y
  /-- Every admissible family serves the task, independently of how it was chosen. -/
  read : ∀ {V : CTM.{u}}, Prefix M V X S → ∀ i ∈ M.carrier, ∀ Y ∈ V.carrier, ∀ W ∈ V.carrier,
    A.test V.carrier W Z i Y → ∃ Q, Response M V X S W i Y R Q

end TopologyByExample.Forcing.CaptureWide
