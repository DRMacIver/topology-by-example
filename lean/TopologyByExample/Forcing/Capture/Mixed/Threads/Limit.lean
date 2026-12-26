/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Capture.Mixed.Threads.Poset

/-!
# Recognizing an inverse limit by the old points it sees

The two relevant properties are realization of threads and detection
of the order by the old conditions. Only the latter must hold in
larger universes, where there may be additional threads.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureThreads

open TransitiveModel CaptureCuts

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ : ZFSet.{u}}
  {G J : Set ZFSet.{u}}

/-- Compatibility with old conditions detects the order. -/
structure Detected (P R : ForcingPoset V) : Prop where
  /-- Old points persist. -/
  sub : P.P ⊆ R.P
  /-- No comparison between old points is changed. -/
  le : ∀ ⦃p q⦄, p ∈ P.P → q ∈ P.P → (R.Le p q ↔ P.Le p q)
  /-- Strengthening can be tested by compatibility against old points. -/
  test : ∀ ⦃x y⦄, x ∈ R.P → y ∈ R.P →
    (∀ p ∈ P.P, R.Compat p x → R.Compat p y) → R.Le x y

/-- A presentation of the full inverse limit of the given system. -/
structure Inverse (P R : ForcingPoset V) (D : ZFSet.{u}) : Prop extends Detected P R where
  /-- The old system. -/
  sys : System P D
  /-- Each earlier order is a complete suborder. -/
  cut : ∀ {Q}, Earlier Q P D → Cut Q R
  /-- Every thread has a representative. -/
  realize : ∀ X, Thread P D X → ∃ r ∈ R.P, ∀ p ∈ P.P, R.Compat p r ↔ p ∈ X

/-- Detection continues to hold for the old orders in further extensions. -/
theorem Detected.later (h : Detected P R) (hw : V ⊆ W) :
    Detected (later P hw) (later R hw) := ⟨h.sub, h.le, h.test⟩

/-- Any order detected by old conditions is separative. -/
theorem Detected.normal (h : Detected P R) : Normal R := by
  intro x y hv
  refine h.test hv.1 hv.2.1 fun p _ hc ↦ ?_
  obtain ⟨r, hr, hrp, hrx⟩ := hc
  obtain ⟨u, hu, hur, huy⟩ := hv.2.2 _ hr hrx
  exact ⟨_, hu, hur.trans hrp, huy⟩

namespace System

variable (s : System P D) (hi : i ∈ V) (hf : Fresh P.P i)
include s hi hf

/-- Decoding identifies compatibility with an old point. -/
theorem read_compat (hp : p ∈ P.P) (hx : x ∈ (s.present hi hf).poset.P) :
    (s.present hi hf).poset.Compat p x ↔ p ∈ (s.present hi hf).read x := by
  rw [(s.present hi hf).compat ((s.present hi hf).old hp) hx, (s.present hi hf).read_old hp]
  exact s.old_compat (mem_threads.mp ((s.present hi hf).read_mem hx)) hp

/-- The tagged order presents the inverse limit. -/
theorem inverse : Inverse P (s.present hi hf).poset D := by
  let h := s.present hi hf
  refine ⟨⟨fun _ hp ↦ h.old hp, ?_, ?_⟩, s, fun g ↦ s.cut hi hf g, ?_⟩
  · intro p q hp hq
    rw [h.le_old hp hq, s.le, and_iff_right (s.principal hp), and_iff_right (s.principal hq),
      principal_le s.normal hp hq]
  · intro x y hx hy hv
    refine (h.le hx hy).mpr (s.le.mpr ⟨mem_threads.mp (h.read_mem hx),
      mem_threads.mp (h.read_mem hy), fun p hp ↦ ?_⟩)
    have hp' := (mem_threads.mp (h.read_mem hx)).sub hp
    exact (s.read_compat hi hf hp' hy).mp (hv _ hp' ((s.read_compat hi hf hp' hx).mpr hp))
  intro X hx
  have hx' : X ∈ s.limit.P := mem_threads.mpr hx
  refine ⟨_, h.tag hx', fun p hp ↦ ?_⟩
  exact (s.read_compat hi hf hp (h.tag hx')).trans (by rw [h.read_new hx'])

end System

end TopologyByExample.Forcing.CaptureThreads
