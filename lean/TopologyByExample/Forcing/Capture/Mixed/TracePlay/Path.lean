/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Basic.Ladder
public import TopologyByExample.Forcing.Capture.Mixed.TracePlay.States

/-!
# A path through the simultaneous choices

Requiring every pair of a cut and a dense trace to occur gives
both cofinality and a generic trace. The internal graph is needed
only for forming sets from the resulting sequence.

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

namespace Board

variable {s : Board P I U Z} {ha : a ∈ I}

/-- A sequence of states cofinal in the cuts and meeting the dense traces. -/
structure Path (s : Board P I U Z) where
  /-- The increasing sequence of cuts. -/
  idx : ℕ → ZFSet.{u}
  /-- Each cut belongs to the given list. -/
  mark : ∀ m, idx m ∈ I
  /-- The trace at each cut. -/
  trace : ℕ → ZFSet.{u}
  /-- The decreasing sequence of limit conditions. -/
  point : ℕ → ZFSet.{u}
  /-- The exact projections to be realized. -/
  piece : ℕ → ZFSet.{u}
  /-- All choices are internal to the universe of the construction. -/
  series : Series V fun m ↦ slot (idx m) (trace m) (point m) (piece m)
  /-- Each state satisfies its requirements. -/
  good : ∀ m, s.State (mark m) (trace m) (point m) (piece m)
  /-- The cuts increase. -/
  next : ∀ m, idx m ∈ idx (m + 1)
  /-- The conditions decrease. -/
  le : ∀ m, P.Le (point (m + 1)) (point m)
  /-- Each later piece projects exactly to the earlier one. -/
  project : ∀ m, cover (s.old _ (mark m)) (s.old _ (mark (m + 1))) (piece (m + 1)) = piece m
  /-- Each indicated cut is passed. -/
  cofinal : ∀ j ∈ I, ∃ m, j ∈ idx m
  /-- Each listed dense trace is met. -/
  meets : ∀ z ∈ Z, ∃ m, point m ∈ z

/-- Existence of the sequence, from a prescribed starting state. -/
theorem path (hm : s.CanMove) (h : s.State ha g p A) :
    ∃ r : Path s, r.idx 0 = a ∧ r.point 0 = p ∧ r.piece 0 = A := by
  obtain ⟨S, hs, he⟩ := s.states
  obtain ⟨O, ho, hv⟩ := s.orders
  obtain ⟨z, hz⟩ := s.task
  have hu := prod_mem s.cuts s.duties
  have hc := isCountableIn_prod s.cuts s.duties s.count s.small
  have h₀ := (he _).mpr ⟨_, ha, _, _, _, rfl, h⟩
  have ht : ∀ w ∈ ZFSet.prod I Z, ∀ x ∈ S, ∃ y ∈ S, Move P O w x y := by
    intro w hw x hx
    obtain ⟨j, hj, z, hz, rfl⟩ := ZFSet.mem_prod.mp hw
    obtain ⟨a, ha, g, p, A, rfl, hx'⟩ := (he x).mp hx
    obtain ⟨b, hb, f, q, hy, hab, hjb, hq, hl, had⟩ :=
      hm _ ha _ _ hx'.start j hj z hz
    obtain ⟨D, hD, heq⟩ := hx'.restrict hy hab had
    exact ⟨_, (he _).mpr ⟨_, hb, _, _, _, rfl, hD⟩, hx'.move hD hv hj hz hab hjb hq hl heq⟩
  obtain ⟨F, hf, r, v, hf', hr, he₀, hm', hc'⟩ :=
    NoNewReals.exists_graph_run hs h₀ hu hc (ZFSet.pair_mem_prod.mpr ⟨ha, hz⟩) (move_def P ho) ht
  choose i hi g' p' A' hr' hg using fun m ↦ (he _).mp (hr m)
  have hstep (m : ℕ) := s.step hv (hi m) (hi (m + 1)) (by
    have hd := hm' m
    rw [hr', hr'] at hd
    exact hd : Move P O (v m) (slot (i m) (g' m) (p' m) (A' m))
      (slot (i (m + 1)) (g' (m + 1)) (p' (m + 1)) (A' (m + 1))))
  have hs' : Series V fun m ↦ slot (i m) (g' m) (p' m) (A' m) :=
    ⟨F, hf, fun x ↦ (hf' x).trans (exists_congr fun m ↦ by rw [hr'])⟩
  obtain ⟨h₁, -, h₂, h₃⟩ := slot_inj.mp ((hr' 0).symm.trans he₀)
  refine ⟨⟨i, hi, g', p', A', hs', hg, fun m ↦ (hstep m).1, fun m ↦ (hstep m).2.1,
    fun m ↦ (hstep m).2.2.1, ?_, ?_⟩, h₁, h₂, h₃⟩
  · intro j hj
    obtain ⟨m, -, hw⟩ := hc' _ (ZFSet.pair_mem_prod.mpr ⟨hj, hz⟩) 0
    exact ⟨m + 1, ((hstep m).2.2.2 j z hw).1⟩
  intro z hz
  obtain ⟨m, -, hw⟩ := hc' _ (ZFSet.pair_mem_prod.mpr ⟨ha, hz⟩) 0
  exact ⟨m + 1, ((hstep m).2.2.2 a z hw).2⟩

end Board

end TopologyByExample.Forcing.CaptureNoNew
