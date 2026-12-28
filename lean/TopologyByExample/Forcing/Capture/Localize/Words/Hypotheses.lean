/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Locate.Support
public import TopologyByExample.Forcing.Capture.Iteration.Projection.Operator
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Complement
public import TopologyByExample.Forcing.Capture.Iteration.Succ.Read

/-!
# Projection of ordinary Borel events along an interval

The required chain condition concerns the prefix alone. For the wider guides,
one reads a Borel event by first fixing the generic pattern and using the
chain condition that survives in that extension. For the countable guides
the reading uses countable support instead.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureTraces CaptureEvents
open CaptureIteration CaptureIteration.Plan CapturePatterns CaptureStart

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j k f s X m E b : ZFSet.{u}} {I : C.Iter f i} {J : C.Iter f j}

/-- Soundness includes the chain condition at every prefix. -/
theorem CaptureIteration.Plan.Sound.ccc (h : C.Sound f i) (I : C.Iter f i) :
    HasCCC M.carrier I.poset := by
  cases wide
  · exact I.ccc h
  obtain ⟨H, hh, -⟩ := exists_generic M _ (C.sys.tail I.mem).one_mem_P
  obtain ⟨hf, ht⟩ := h.stable rfl I _ hh
  exact CaptureWide.down_ccc (W := (M.extend _ hh).carrier) hf fun _ ha h ↦ ht _ ha h.1 h.2

/-- Supported truth at a prescribed pattern is ordinary forcing for a
Borel name, uniformly in the parameter and prefix condition. -/
theorem CaptureIteration.Plan.Sound.read_supported (h : C.Sound f i)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (he : Borel I.augmented X m E) (hs : C.Pattern i s) :
    ∃ F, Borel I.poset X m F ∧ ∀ t ∈ tuples M.carrier X m, ∀ p ∈ I.poset.P,
      I.Supported s E p t ↔ CaptureEvents.Forces I.poset F p t := by
  cases wide
  · obtain ⟨F, hf, hv⟩ := CaptureSucc.read_supported h hx hm he hs
    exact ⟨F, hf, fun t ht p _ ↦ hv t ht p⟩
  have hg := hs.generic rfl I.mem
  obtain ⟨hc, hthin⟩ := h.stable rfl I _ hg
  have hccc : HasCCC (M.extend _ hg).carrier (I.poset.lift hc.sub) :=
    fun _ ha h ↦ hthin _ ha h.1 h.2
  obtain ⟨y, ⟨hy, hys⟩, F, hf, hr⟩ := CaptureLocate.read_named hg hc hccc
    (cylinders_basis hx (trans omega_mem hm)) he
  exact ⟨F, hf, fun _ ht _ hp ↦ hr.support hy hs.fn hys hp ht⟩

namespace CaptureWords

/-- Only projections of events that ignore the upper pattern are needed. -/
def ProjectsBorel (I : C.Iter f i) (J : C.Iter f j) (X : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∀ E, Borel J.poset X m E →
    Borel I.augmented X m (CaptureProjection.projected J i (tuples M.carrier X m) E)

/-- It suffices to project all augmented events. -/
theorem projectsBorel_of_augmented (hx : X ∈ M.carrier)
    (h : ∀ m ∈ ZFSet.omega.{u}, ∀ E, Borel J.augmented X m E →
      Borel I.augmented X m (C.rho f i j (tuples M.carrier X m) E)) :
    ProjectsBorel I J X :=
  fun _ hm _ he ↦ h _ hm _ (CaptureLocate.plain_borel _ hx hm he)

/-- Hypotheses for localization on all segments in `[b,j]`.
The part of the iteration before `b` requires no pure decision theorem. -/
structure LocalizationHypotheses (J : C.Iter f j) (b X : ZFSet.{u}) : Prop where
  /-- Mixing of conditions at a fixed guide. -/
  mixing : Mixing J
  /-- Chain condition and preservation by the pattern forcing. -/
  sound : C.Sound f j
  /-- One-step pure decisions starting at the chosen lower cut. -/
  step : ∀ k, ∀ K : C.Iter f (insert k k), b ⊆ k → insert k k ⊆ j → Answers K.prev K
  /-- Borel readings on all subintervals. -/
  projects : ∀ k, ∀ K : C.Iter f k, k ⊆ j → ∀ i, ∀ I : C.Iter f i,
    b ⊆ i → i ⊆ k → ProjectsBorel I K X

/-- Restriction to a smaller upper cut. -/
theorem LocalizationHypotheses.cut (h : LocalizationHypotheses J b X)
    (K : C.Iter f k) (hk : k ⊆ j) : LocalizationHypotheses K b X where
  mixing := fun _ ha ↦ h.mixing _ (hk ha)
  sound := h.sound.cut hk
  step := fun _ L hl h' ↦ h.step _ L hl (fun _ ha ↦ hk (h' ha))
  projects := fun _ L h' ↦ h.projects _ L (fun _ ha ↦ hk (h' ha))

/-- Pure decisions from any intermediate cut to the top. -/
theorem LocalizationHypotheses.answers (h : LocalizationHypotheses J b X)
    (I : C.Iter f i) (hb : b ⊆ i) (hi : i ⊆ j) : Answers I J :=
  h.mixing.answers_from I hi h.sound fun _ K hk ↦ h.step _ K (fun _ ha ↦ hk (hb ha))

/-- Readings from the top at any intermediate cut. -/
theorem LocalizationHypotheses.borel (h : LocalizationHypotheses J b X)
    (I : C.Iter f i) (hb : b ⊆ i) (hi : i ⊆ j) : ProjectsBorel I J X :=
  h.projects _ J (fun _ ha ↦ ha) _ I hb hi

end CaptureWords

end TopologyByExample.Forcing
