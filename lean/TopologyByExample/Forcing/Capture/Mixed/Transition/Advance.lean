/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Transition.Guides

/-!
# Successor preservation and transfer

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages CaptureLift

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q : ForcingPoset M.carrier} {R : ForcedPosetData M P} {G J H : Set ZFSet.{u}}
  {A B C D E F I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}
  {t₀ : Presented R i}

open CaptureMarks

namespace Layout

variable {L : Layout M}

namespace Guided

variable (h : L.Guided X)
include h

/-- The two preservation conclusions hold at the successor already
in the preceding universe. -/
theorem successor_forcing {hi : i ∈ L.δ} (hf : L.Preserved hi)
    (hg : IsGeneric (L.hor hi) G) :
    ∃ R : ForcedPosetData (L.world hg) (L.order hg),
      Uses L.recipe (L.patternsAt hg) R ∧
      Quiet (presentAt (L.live hg) R).poset ∧
      Keeps (presentAt (L.live hg) R).poset (L.patternsAt hg) := by
  obtain ⟨R, hr, hm⟩ := h.marked hf G hg
  have hv := L.live hg
  refine ⟨_, hr, marking_quiet _ hv.normal (hf.quiet hg) hm, ?_⟩
  rw [h.rule] at hr
  exact marking_step _ hv.normal hr hv.top (hf.quiet hg) (h.quiet_at hg) (hf.keeps hg)

/-- The new order has unchanged master conditions over the last
horizontal step. -/
theorem transfer_next {hi : i ∈ L.δ} (hj : insert i i ∈ L.δ) (hf : L.Preserved hi) :
    L.TransferNext X hi hj := by
  refine h.transferNext fun G hg ↦ ?_
  have hs : i ⊆ insert i i := fun _ hu ↦ ZFSet.mem_insert_of_mem _ hu
  have hg' := (L.cut hi hj hs).generic hg
  obtain ⟨R, hr, hq, hc⟩ := h.successor_forcing hf hg'
  exact ⟨_, (L.valid hi).successor (L.live hg') hr, preserves_one hq,
    (h.product hj hs hg' hc).left⟩

/-- Pass both conclusions through the last horizontal step. -/
theorem advance {hi : i ∈ L.δ} (hj : insert i i ∈ L.δ) (hf : L.Preserved hi) :
    L.Preserved hj := by
  have hs : i ⊆ insert i i := fun _ hu ↦ ZFSet.mem_insert_of_mem _ hu
  have c := L.cut hi hj hs
  constructor
  · intro G hg
    obtain ⟨R, hr, hq, hc⟩ := h.successor_forcing hf (c.generic hg)
    rw [CaptureNoNew.next_eq hg hi hs (c.generic hg) hr]
    exact quiet_across c hg hq (h.product hj hs (c.generic hg) hc).left
  intro G hg
  obtain ⟨R, hr, _, hc⟩ := h.successor_forcing hf (c.generic hg)
  rw [CaptureNoNew.next_eq hg hi hs (c.generic hg) hr]
  exact keeps_across c hg (h.product hj hs (c.generic hg) hc)

end Guided

end Layout

end TopologyByExample.Forcing.CaptureMixed
