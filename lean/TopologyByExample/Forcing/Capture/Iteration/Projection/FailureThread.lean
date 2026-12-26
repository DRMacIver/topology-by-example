/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Projection.AtStep

/-!
# Propagating failures of a closed approximation

If a layer fails at one cut then no matching witness for the next
layer exists there. Pure decision on that segment gives a matching
witness for failure at the next cut. This is the propagation needed
to fuse the entire sequence of failures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureEvents CapturePatterns CaptureIteration CaptureIteration.Plan

/-- Taking the opposite event at every cut preserves the thread structure. -/
theorem CaptureIteration.Plan.Thread.complements {V : Set ZFSet.{u}} [TransitiveModel V]
    {wide : Bool} {C : Plan V wide} {i δ f x T : ZFSet.{u}} {K : C.Iter f δ}
    {e : ZFSet.{u} → ZFSet.{u}} (h : Thread K i x T e) (ht : T ∈ V) :
    Thread K i x T fun n ↦ C.neg f (apply x n) T (e n) where
  cuts := h.cuts
  event_mem := fun _ hn ↦ C.neg_mem K.book (apply_mem h.cuts.mem hn) ht (h.event_mem _ hn)
  event_def := by
    have hx := h.cuts.mem
    unfold Definable2
    refine Def4.app (C.neg_def K.book) (.var 0) ?_ ?_ ?_ <;>
      zfdef [apply_def (V := V), apply_internal (V := V), h.event_def, h.event_mem]
  code := fun n hn ↦ by
    rw [(h.atCut hn).neg_eq]
    exact opposite_code _ ht (h.code n hn).mem

namespace CaptureProjection.Regular

open CaptureVertices CaptureTraces CaptureRecurrence

variable {M : CTM.{u}} {C : Plan M.carrier true}
  {i δ f X m H x s α t D : ZFSet.{u}} {K : C.Iter f δ} {c : Cuts M.carrier i δ x}
  {R : Step M.carrier}

/-- The layers at any countable stage form a thread. -/
theorem layers (h : Regular (orders K c) X m R H) (hα : α ∈ aleph1In M.carrier) :
    Thread K i x (tuples M.carrier X m)
      ((orders K c).layer (tuples M.carrier X m) (apply H α)) where
  cuts := c
  event_mem := (orders K c).layer_mem h.params _ (apply_mem h.mem (trans aleph1In_mem hα))
  event_def := by
    have hv := apply_mem h.mem (trans aleph1In_mem hα)
    zfdef [(orders K c).def_layer h.params]
  code := fun n hn ↦ (h.good hα n hn).toCode

/-- After closure the opposite event propagates at consecutive cuts. -/
theorem seeded_propagates {a : ZFSet.{u} → ZFSet.{u}} (h : Regular (orders K c) X m R H)
    (hr : Seeded K c (tuples M.carrier X m) R a)
    (hc : C.Sound f δ) (hs : C.Pattern i s)
    (ha : ∀ n, ∀ hn : n ∈ ZFSet.omega, Answers (K.stage _ (c.inside n hn))
      (K.stage _ (c.inside _ (next_nat hn))))
    (hα : α ∈ aleph1In M.carrier) (ht : t ∈ tuples M.carrier X m)
    (hclosed : ClosedAt K c X m R H s α t) :
    ((h.layers hα).complements h.params).Propagates s t := by
  intro n hn G hg hfail
  have I := K.stage _ (c.inside n hn)
  have J := K.stage _ (c.inside _ (next_nat hn))
  have hp := cut_pattern K c hs hn
  have hc' := hc.cut (K.ord.isTransitive _ (c.inside _ hn))
  have hn' := (h.good hα _ (next_nat hn)).toCode
  dsimp only at hfail ⊢
  rw [I.neg_eq, I.seen_opposite hg hp hc' h.params ht (h.good hα n hn).toCode] at hfail
  rw [J.neg_eq, I.seen_rho J (c.step n hn) hg hp hc' h.params ht
    (opposite_code _ h.params hn'.mem).mem]
  exact (ha n hn).of_not hp hg h.params ht hn' fun hw ↦
    hfail (hclosed _ hn _ hg ((h.seen_seeded hr hc hs hn hα ht hg).mpr (.inr hw)))

/-- At a closed stage failure propagates along the given assignment. -/
theorem propagates {hT : tuples M.carrier X m ∈ M.carrier} {hD : D ∈ M.carrier}
    (h : Regular (orders K c) X m (step K c hT hD) H)
    (hc : C.Sound f δ) (hs : C.Pattern i s)
    (ha : ∀ n, ∀ hn : n ∈ ZFSet.omega, Answers (K.stage _ (c.inside n hn))
      (K.stage _ (c.inside _ (next_nat hn))))
    (hα : α ∈ aleph1In M.carrier) (ht : t ∈ tuples M.carrier X m)
    (hclosed : ClosedAt K c X m (step K c hT hD) H s α t) :
    ((h.layers hα).complements hT).Propagates s t :=
  h.seeded_propagates (seeded_step K c hT hD) hc hs ha hα ht hclosed

end CaptureProjection.Regular

end TopologyByExample.Forcing
