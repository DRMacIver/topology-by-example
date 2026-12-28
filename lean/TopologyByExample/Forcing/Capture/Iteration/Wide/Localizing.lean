/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Wide.EarlierRows
public import TopologyByExample.Forcing.Capture.Iteration.Wide.Localization
public import TopologyByExample.Forcing.Capture.Iteration.Wide.TraceInduction

/-!
# Simultaneous preservation and localization

The choice of a new row may depend on localization at the preceding
cut. Induct on the row index and use the preservation theorem for the
rows already treated. This makes localization on all earlier intervals
available at each step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CaptureTraces CapturePatterns CaptureIteration CaptureIteration.Plan
open CaptureWords CaptureStart

variable {M : CTM.{u}} {C : Plan M.carrier true} {D X f i δ : ZFSet.{u}}
  {I : C.Iter f i} {G : Set ZFSet.{u}}

/-- The induction data at a completed cut. -/
structure Localizing (_I : C.Iter f i) (X : ZFSet.{u}) : Prop where
  /-- Localization in the prepared ground model. -/
  ground : Localizes M.carrier M.carrier X
  /-- Preservation of the trace properties up to this cut. -/
  preserved : ∀ j, ∀ J : C.Iter f j, j ⊆ i → Preserved J X
  /-- The list estimate at each earlier row. -/
  estimates : ∀ j, ∀ J : C.Iter f (insert j j), insert j j ⊆ i → CaptureStep.LocalEstimate J X

namespace Localizing

variable (h : Localizing I X)
include h

/-- Restrict the induction data to an earlier cut. -/
theorem cut {j : ZFSet.{u}} (J : C.Iter f j) (hj : j ⊆ i) : Localizing J X :=
  ⟨h.ground, fun _ K hk ↦ h.preserved _ K (fun _ ha ↦ hj (hk ha)),
    fun _ K hk ↦ h.estimates _ K (fun _ ha ↦ hj (hk ha))⟩

/-- Preservation at this cut. -/
theorem here : Preserved I X := h.preserved _ I (fun _ h ↦ h)

/-- Preservation at every proper initial segment. -/
theorem previous : ∀ j, ∀ hj : j ∈ i, Preserved (I.stage _ hj) X :=
  fun _ hj ↦ h.preserved _ _ (I.ord.isTransitive _ hj)

/-- Exact comparisons along all intervals ending here. -/
theorem segments : Segments I X := h.here.segments h.previous h.estimates

/-- Localization in the extension at the completed cut. -/
theorem localizes (hg : IsGeneric I.poset G) : Localizes M.carrier (M.extend _ hg).carrier X :=
  h.here.localizes h.previous h.estimates h.ground hg

end Localizing

/-- The successor case may use the full localization conclusions for
the existing prefix before establishing the new one-step estimate. -/
theorem Localizing.of_steps (hx : Full M.carrier X) (hl : Localizes M.carrier M.carrier X)
    (hp : ∀ i, ∀ I : C.Iter f i, i ⊆ δ → Presentation I X)
    (hs : ∀ i, ∀ I : C.Iter f (insert i i), insert i i ⊆ δ → Presentation I X →
      Localizing I.prev X → Preserved I X ∧ CaptureStep.LocalEstimate I X) :
    ∀ i, ∀ I : C.Iter f i, i ⊆ δ → Localizing I X := by
  intro i
  induction i using ZFSet.inductionOn with
  | h i ih =>
    intro I hi
    have step (j) (J : C.Iter f (insert j j)) (hj : insert j j ⊆ i) :
        Preserved J X ∧ CaptureStep.LocalEstimate J X := by
      have hji := hj (ZFSet.mem_insert j j)
      have hδ : insert j j ⊆ δ := fun _ ha ↦ hi (hj ha)
      exact hs _ J hδ (hp _ J hδ)
        (ih _ hji J.prev fun _ ha ↦ hi (I.ord.isTransitive _ hji ha))
    exact ⟨hl, Preserved.of_steps hx (fun _ K hk ↦ hp _ K (fun _ ha ↦ hi (hk ha)))
      (fun _ K hk _ _ ↦ (step _ K hk).1), fun _ K hk ↦ (step _ K hk).2⟩

/-- A book available in each restricted preparation needs only the
ground properties and the argument for the individual successor rows. -/
theorem EarlierRows.localizing {hd : D ∈ M.carrier} {hg : IsGeneric (prep hd true) G}
    (h : EarlierRows hg f δ) (ho : D.IsOrdinal) (hx : X ∈ M.carrier)
    (ht : Full M.carrier X) (hl : Localizes M.carrier M.carrier X)
    (hs : ∀ i, ∀ I : (widePlan hg ho).Iter f (insert i i), insert i i ⊆ δ → Presentation I X →
      Localizing I.prev X → Preserved I X ∧ CaptureStep.LocalEstimate I X) :
    ∀ i, ∀ I : (widePlan hg ho).Iter f i, i ⊆ δ → Localizing I X := by
  have closed : ClosedOver M (M.extend _ hg) := ⟨_, chain_prep hd, _, hg, rfl⟩
  exact Localizing.of_steps (full_prepared ht hx hg) (closed.fixed.localizes_self hx hl)
    (fun _ I hi ↦ h.presentation I hi hx) hs

end TopologyByExample.Forcing.CaptureWide
