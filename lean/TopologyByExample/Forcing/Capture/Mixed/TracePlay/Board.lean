/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.TracePlay.Codes
public import TopologyByExample.Forcing.Capture.Mixed.Uniform.Advance

/-!
# The data for a countable construction

The orders at the model cuts embed completely into the thread
order. Only the model conditions for the final order and its dense
traces need be present here.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureNoNew

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open CaptureStages CaptureIteration

variable {O : ZFSet.{u}}

/-- The orders and model lists needed at cofinally many cuts. -/
structure Board (P : ForcingPoset V) (I U Z : ZFSet.{u}) where
  /-- The order at an earlier cut. -/
  old : ∀ a ∈ I, ForcingPoset V
  /-- The model over which a trace is prescribed. -/
  base : ∀ a ∈ I, ZFSet.{u}
  /-- The auxiliary model in which the trace must be chosen. -/
  aux : ∀ a ∈ I, ZFSet.{u}
  /-- The remaining auxiliary models. -/
  rest : ∀ a ∈ I, ZFSet.{u}
  /-- The set of cuts is internal. -/
  cuts : I ∈ V
  /-- The listed cuts are countable. -/
  count : IsCountableIn V I
  /-- The possible conditions form a set. -/
  points : U ∈ V
  /-- The conditions belong to the ambient order. -/
  sub : U ⊆ P.P
  /-- The set of dense traces is internal. -/
  duties : Z ∈ V
  /-- The set of dense traces is countable. -/
  small : IsCountableIn V Z
  /-- Some trace occurs. -/
  task : ∃ z, z ∈ Z
  /-- The earlier orders and three model tables are simultaneous. -/
  orders : Listed V I fun a ha ↦ record (old a ha)
  models : Listed V I base
  outers : Listed V I aux
  tower : Listed V I rest
  /-- Each order is separative up to equivalence. -/
  normal : ∀ a, ∀ ha : a ∈ I, Normal (old a ha)
  /-- Each earlier order embeds completely. -/
  cut : ∀ a, ∀ ha : a ∈ I, Cut (old a ha) P
  /-- The inclusions between earlier cuts are complete. -/
  between : ∀ a, ∀ ha : a ∈ I, ∀ b, ∀ hb : b ∈ I, a ∈ b → Cut (old a ha) (old b hb)

namespace Board

variable (s : Board P I U Z)

/-- A valid position, before specifying the exact Boolean piece. -/
structure Start {a : ZFSet.{u}} (ha : a ∈ I) (g p : ZFSet.{u}) : Prop where
  trace_mem : g ∈ s.aux a ha
  trace : Trace (s.old a ha) (s.base a ha) g
  point : p ∈ U
  ready : Ready (s.old a ha) P g p
  positive : Positive (s.old a ha) (s.rest a ha) g

/-- A position with the exact Boolean piece selected. -/
structure State {a : ZFSet.{u}} (ha : a ∈ I) (g p A : ZFSet.{u}) : Prop where
  trace_mem : g ∈ s.aux a ha
  trace : Trace (s.old a ha) (s.base a ha) g
  point : p ∈ U
  ready : Ready (s.old a ha) P g p
  mem : A ∈ V
  value : Value (s.old a ha) A
  positive : ∃ q, q ∈ A
  piece : A ⊆ event (s.old a ha) (s.rest a ha) g

/-- Meeting a duty while preserving the prescribed projections. -/
def CanMove :=
  ∀ a, ∀ ha : a ∈ I, ∀ g p, s.Start ha g p → ∀ j ∈ I, ∀ z ∈ Z,
    ∃ b, ∃ hb : b ∈ I, ∃ f q, s.Start hb f q ∧ a ∈ b ∧ j ∈ b ∧ q ∈ z ∧ P.Le q p ∧
      Advances (s.old a ha) (s.old b hb) (s.rest a ha) (s.rest b hb) g f

/-- The auxiliary model at any listed cut is in the universe. -/
theorem aux_mem (ha : a ∈ I) : s.aux a ha ∈ V := by
  obtain ⟨n, hn, he⟩ := s.outers
  rw [← he _ ha]
  exact apply_mem hn (trans s.cuts ha)

/-- The remaining list is in the universe. -/
theorem rest_mem (ha : a ∈ I) : s.rest a ha ∈ V := by
  obtain ⟨t, ht, he⟩ := s.tower
  rw [← he _ ha]
  exact apply_mem ht (trans s.cuts ha)

variable {s : Board P I U Z} {ha : a ∈ I}

/-- Pass from a position to its full event. -/
theorem Start.full (h : s.Start ha g p) :
    s.State ha g p (event (s.old a ha) (s.rest a ha) g) :=
  ⟨h.trace_mem, h.trace, h.point, h.ready, event_mem _ (s.rest_mem ha)
    (trans (s.aux_mem ha) h.trace_mem), event_value (s.normal _ ha) _ _, h.positive, fun _ h ↦ h⟩

/-- Forget the exact piece. -/
theorem State.start (h : s.State ha g p A) : s.Start ha g p := by
  obtain ⟨q, hq⟩ := h.positive
  exact ⟨h.trace_mem, h.trace, h.point, h.ready, _, h.piece hq⟩

/-- The chosen piece is below the projection of the current condition. -/
theorem State.below (h : s.State ha g p A) : A ⊆ shadow (s.old a ha) P p :=
  fun _ hx ↦ h.ready.sub (s.cut _ ha) _ (h.piece hx)

/-- All entries belong to the ambient universe. -/
theorem State.entry (h : s.State ha g p A) : a ∈ V ∧ g ∈ V ∧ p ∈ V ∧ A ∈ V :=
  ⟨trans s.cuts ha, trans (s.aux_mem ha) h.trace_mem, trans s.points h.point, h.mem⟩

end Board

end TopologyByExample.Forcing.CaptureNoNew
