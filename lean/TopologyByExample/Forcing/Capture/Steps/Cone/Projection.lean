/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Cone.GuideValues
public import TopologyByExample.Forcing.Capture.Steps.Cone.Induction
public import TopologyByExample.Forcing.Capture.Steps.Cone.Panel
public import TopologyByExample.Forcing.Capture.Steps.Cone.Positive

/-!
# Pure decisions and positive projections on a cone

A single event is decided by every guide, using a Borel representative
of its Boolean value. For a Borel family the pure answers are themselves
Borel in the parameter. Some guide in the panel gives a positive
projection whenever the family can be positive in an extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureTraces CaptureStart CaptureVertices CaptureFrame CaptureEvents
open Capture.Trace (Large)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : CTM.{u}}
  {X m n E U T t Ω W : ZFSet.{u}} {C : PositiveCone V.carrier X n}

/-- At a single parameter, a pure decision needs no regularity of the event family. -/
theorem Guide.decide_code (h : C.Guide U) (hc : TraceCCC V.carrier X)
    (he : Code C.poset T E) (ht : t ∈ V.carrier) :
    ∃ p ∈ U, CaptureEvents.Forces C.poset E p t ∨ Refutes C.poset E p t := by
  obtain ⟨A, ha, hh⟩ := C.represent hc (he.value ht)
  by_cases hA : Large U (fun z ↦ z ∈ A)
  · obtain ⟨p, hp, hp'⟩ := hA
    refine ⟨_, hp, .inl ((CaptureEvents.forces_iff he ht).mpr fun G hg hpg ↦ ?_)⟩
    exact (he.point_value ht hg).mp ((hh G hg).mpr
      ((C.sets.eventually_mem hg hpg).mono hp'))
  have hr := Test.of_borel C.ground C.arity_mem ha
  obtain ⟨p, hp, hp'⟩ := (h.large_not hr).mpr hA
  refine ⟨_, hp, .inr fun q hq hle hat ↦ ?_⟩
  obtain ⟨G, hg, hqg⟩ := exists_generic V C.poset hq
  have hv := (hh G hg).mp ((he.point_value ht hg).mpr ⟨_, hqg, hat⟩)
  obtain ⟨z, hz, hz'⟩ := ((C.sets.eventually_mem hg hqg).and hv).exists
  exact hp' _ (C.sets.subset hle hz) hz'

/-- Project a Borel family of names at any prescribed guide. -/
theorem Guide.project (h : C.Guide U) (hc : TraceCCC V.carrier X)
    (hm : m ∈ ZFSet.omega) (he : Borel C.poset X m E) :
    Test V.carrier X m fun t ↦ ∃ p ∈ U, CaptureEvents.Forces C.poset E p t := by
  obtain ⟨_, hr⟩ := C.read hc hm he
  exact h.projected hm he.toCode hr

/-- If a name can be positive, some index gives a positive pure projection. -/
theorem Panel.positive_projection (h : C.Panel M Ω W) (hr : X ⊆ omegaFunsIn V.carrier)
    (hc : TraceCCC V.carrier X) (hs : Sections V.carrier X) (hf : FreshSections V.carrier X)
    (hm : m ∈ ZFSet.omega) (he : Borel C.poset X m E)
    (hp : ∃ G, ∃ hg : IsGeneric C.poset G,
      Positive (V.extend _ hg).carrier X m (CaptureEvents.eval (tuples V.carrier X m) E G)) :
    ∃ η ∈ Ω, Positive V.carrier X m
      (ZFSet.sep (fun t ↦ ∃ p ∈ apply W η, CaptureEvents.Forces C.poset E p t)
        (tuples V.carrier X m)) := by
  obtain ⟨R, hR⟩ := C.read hc hm he
  obtain ⟨η, hη, hpos⟩ := h.positive _ hm _ hR.joint
    ((hR.possible_positive hr hc hs hf hm he.toCode).mp hp)
  refine ⟨η, hη, positive_mono hpos fun t ht ↦ ?_⟩
  obtain ⟨ht, hh⟩ := ZFSet.mem_sep.mp ht
  exact ZFSet.mem_sep.mpr ⟨ht, ((h.guide _ hη).forces_iff hm he.toCode hR ht).mpr hh⟩

end TopologyByExample.Forcing.PositiveCone
