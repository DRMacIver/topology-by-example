/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Basic.Cofinality
public import TopologyByExample.Forcing.Capture.Mixed.TraceLimit.Board
public import TopologyByExample.Forcing.Capture.Mixed.TracePlay.Fusion

/-!
# The order at the supremum realizes the choices

The supremum is short in its horizontal universe. The limit rule
therefore gives all threads through the old orders. The projections
in the two horizontal universes agree on these orders.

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
  {A B C D E F H K L N T X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open NoNewReals (Tower)
open NoNewReals.Tower (seg mem_seg)

variable {Λ : Layout M}

open CaptureStages CaptureIteration

variable {O : ZFSet.{u}}

namespace Site

variable (s : Site Λ X)

/-- All prescribed threads through the board occur in the ambient order. -/
theorem realizes : ∃ Q : ForcingPoset s.world.carrier, ∃ D, s.board.Realizes Q D := by
  have hp := fun j hj ↦ Λ.valid (Λ.ord.mem_trans (show j ∈ s.σ from hj) s.hσ)
  let t := Layout.earlier s.here hp
  have he : s.ambient = t.result s.limit.1 (Layout.cut_mem s.here) :=
    record_inj ((Λ.live s.here).code.symm.trans (Layout.at_limit s.here s.limit hp).code)
  have hu : Short s.world.carrier s.σ :=
    (short_iff (s.data.base.ccc s.hσ) s.here (trans Λ.mem s.hσ) (Λ.ord.mem s.hσ)).mpr s.short
  have ho (j) (hj : j ∈ s.I) : s.board.old j hj = t.order (s.cuts hj) :=
    record_inj ((Λ.old_live s.here (s.indices hj) (s.inside hj)).code.symm.trans
      ((Λ.previous_value (Λ.empty s.here) (s.cuts hj)).symm.trans (t.code (s.cuts hj))))
  refine ⟨t.direct s.limit.1, dom (ran (val (part (Λ.hor s.hσ) s.G) (Λ.previousNames s.σ))),
    ⟨?_, ?_, ?_⟩⟩
  · rw [he]
    exact t.inverse _ _ hu
  · intro j hj
    rw [ho j hj]
    exact t.earlier _ _
  intro R hR
  obtain ⟨k, hk, he'⟩ := t.carriers.mp hR.index
  obtain ⟨a, ha, hka⟩ := s.cofinal hk
  refine ⟨_, ha, fun j hj haj ↦ ?_⟩
  rw [ho j hj]
  have hkj := (t.ord.mem (s.cuts hj)).mem_trans hka haj
  refine nested hR.toCut (t.toDirect s.limit.1 (s.cuts hj)) ?_
  rw [he']
  exact (t.cut hk (s.cuts hj) ((t.ord.mem (s.cuts hj)).subset_of_mem hkj)).sub

/-- The smaller and larger readings of a listed order give the same trace test. -/
theorem trace_iff (ha : a ∈ s.I) (K g : ZFSet.{u}) :
    Trace (s.old ha) K g ↔ Trace (Λ.order (s.local_gen ha)) K g := by
  have ht (V : Set ZFSet.{u}) [TransitiveModel V] (P : ForcingPoset V)
      (hw : V ⊆ (Λ.world s.hg).carrier) : Trace (later P hw) K g ↔ Trace P K g :=
    ⟨fun h ↦ ⟨h.sub, h.up, h.meets⟩, fun h ↦ h.later hw⟩
  rw [← ht _ (s.old ha) ((Λ.cut s.hσ s.hi s.le).extension s.G), ← s.unchanged ha]
  unfold far
  rw [Λ.old_eq]
  exact ht _ _ _

/-- The event is computed identically in each reading. -/
theorem event_eq (ha : a ∈ s.I) (T g : ZFSet.{u}) :
    event (s.old ha) T g = event (Λ.order (s.local_gen ha)) T g := by
  change event (later (V := s.world.carrier) (W := (Λ.world s.hg).carrier) (s.old ha)
    ((Λ.cut s.hσ s.hi s.le).extension s.G)) T g = _
  rw [← s.unchanged ha]
  unfold far
  rw [Λ.old_eq]
  rfl

/-- The trace in a state gives the precise input of the induction hypothesis. -/
theorem seed (ha : a ∈ s.I) (h : s.board.Start ha g p) :
    Seed (s.local_gen ha) s.K s.n s.i g := by
  refine ⟨h.trace_mem, (s.trace_iff ha _ _).mp h.trace, ?_⟩
  unfold Positive
  rw [← s.event_eq ha]
  exact h.positive

/-- Conversely a possible trace and a suitable model condition form a position. -/
theorem start (ha : a ∈ s.I) (h : Seed (s.local_gen ha) s.K s.n s.i g)
    (hp : p ∈ s.U) (hr : Ready (s.old ha) s.ambient g p) : s.board.Start ha g p := by
  refine ⟨h.mem, (s.trace_iff ha _ _).mpr h.trace, hp, hr, ?_⟩
  change Positive (s.old ha) (s.board.rest a ha) g
  unfold Positive
  rw [s.event_eq ha]
  exact h.positive

end Site

end TopologyByExample.Forcing.CaptureNoNew
