/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Cuts.Restriction
public import TopologyByExample.Forcing.Capture.Mixed.TracePlay.Board

/-!
# Choosing the next exact Boolean piece

The uniform extension gives inclusion in the next projection.
Intersect the new event with the old piece, read in the new order,
to obtain equality of projections.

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

variable {s : Board P I U Z} {ha : a ∈ I} {hb : b ∈ I}

/-- Strengthen the piece at the next cut to enforce equality. -/
theorem State.restrict (h : s.State ha g p A) (h' : s.Start hb f q) (hab : a ∈ b)
    (had : Advances (s.old a ha) (s.old b hb) (s.rest a ha) (s.rest b hb) g f) :
    ∃ D, s.State hb f q D ∧ cover (s.old a ha) (s.old b hb) D = A := by
  let Q := s.old b hb
  let B := event Q (s.rest b hb) f
  have he : cover (s.old a ha) Q (B ∩ cover Q Q A) = A := by
    rw [(s.between _ ha _ hb hab).restrict h'.full.value h.value]
    ext r
    rw [ZFSet.mem_inter]
    exact ⟨And.right, fun hr ↦ ⟨had (h.piece hr), hr⟩⟩
  refine ⟨_, ⟨h'.trace_mem, h'.trace, h'.point, h'.ready,
    inter_mem h'.full.mem (cover_mem Q Q h.mem), h'.full.value.inter (hull Q A),
    ?_, fun _ hr ↦ (ZFSet.mem_inter.mp hr).1⟩, he⟩
  obtain ⟨r, hr⟩ := h.positive
  rw [← he] at hr
  obtain ⟨hr, hv⟩ := mem_cover.mp hr
  obtain ⟨q, hq, -⟩ := hv r hr (.refl hr)
  exact ⟨_, hq⟩

/-- The set of valid states is internal. -/
theorem states (s : Board P I U Z) : ∃ S ∈ V, ∀ x,
    x ∈ S ↔ ∃ a, ∃ ha : a ∈ I, ∃ g p A, x = slot a g p A ∧ s.State ha g p A := by
  obtain ⟨O, ho, ho'⟩ := s.orders
  obtain ⟨K, hk, hk'⟩ := s.models
  obtain ⟨N, hn, hn'⟩ := s.outers
  obtain ⟨T, ht, ht'⟩ := s.tower
  have hh := powersetIn_mem P.P_mem
  have hm := prod_mem (prod_mem s.cuts hh) (prod_mem s.points hh)
  refine ⟨_, sep_mem_of_definable (admit_def P s.cuts s.points ho hk hn ht) hm, fun x ↦ ?_⟩
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨-, a, ha, g, -, p, hp, A, hA, rfl, hv⟩
    rw [ho' a ha, hk' a ha, hn' a ha, ht' a ha, read_record] at hv
    obtain ⟨hm, ht, hr, hv, hne, hs⟩ := allowed_iff.mp hv
    exact ⟨_, ha, _, _, _, rfl, hm, ht, hp, hr, hA, hv, hne, hs⟩
  rintro ⟨a, ha, g, p, A, rfl, h⟩
  have hc := s.cut _ ha
  refine ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
    ⟨ha, (mem_powersetIn P.P_mem).mpr ⟨h.entry.2.1, fun _ hx ↦ hc.sub (h.trace.sub _ hx).1⟩⟩,
    ZFSet.pair_mem_prod.mpr ⟨h.point, (mem_powersetIn P.P_mem).mpr
      ⟨h.mem, fun _ hx ↦ hc.sub (h.value.sub hx)⟩⟩⟩,
    _, ha, _, h.entry.2.1, _, h.point, _, h.mem, rfl, ?_⟩
  rw [ho' a ha, hk' a ha, hn' a ha, ht' a ha, read_record]
  exact allowed_iff.mpr ⟨h.trace_mem, h.trace, h.ready, h.value, h.positive, h.piece⟩

/-- Every exact transition meets the internal test. -/
theorem State.move (h : s.State ha g p A) (h' : s.State hb f q D)
    (ho : ∀ i, ∀ hi : i ∈ I, apply O i = record (s.old i hi))
    (hj : j ∈ I) (hz : z ∈ Z) (hab : a ∈ b) (hjb : j ∈ b)
    (hq : q ∈ z) (hl : P.Le q p) (he : cover (s.old a ha) (s.old b hb) D = A) :
    Move P O (ZFSet.pair j z) (slot a g p A) (slot b f q D) := by
  obtain ⟨ha', hg, hp, hA⟩ := h.entry
  obtain ⟨hb', hf, hq', hD⟩ := h'.entry
  refine ⟨_, trans s.cuts hj, _, trans s.duties hz, rfl,
    _, ha', _, hg, _, hp, _, hA, rfl, _, hb', _, hf, _, hq', _, hD, rfl, hab, hjb, hq, hl, ?_⟩
  rw [ho _ ha, ho _ hb, read_record, read_record]
  exact projection_iff.mpr he

/-- The internal test gives the exact transition requirements. -/
theorem step (s : Board P I U Z) (ho : ∀ i, ∀ hi : i ∈ I, apply O i = record (s.old i hi))
    (ha : a ∈ I) (hb : b ∈ I) (h : Move P O w (slot a g p A) (slot b f q D)) :
    a ∈ b ∧ P.Le q p ∧ cover (s.old a ha) (s.old b hb) D = A ∧
      ∀ j z, w = ZFSet.pair j z → j ∈ b ∧ q ∈ z := by
  obtain ⟨j, -, z, -, rfl, _, -, _, -, _, -, _, -, he,
    _, -, _, -, _, -, _, -, he', hab, hjb, hq, hl, hv⟩ := h
  obtain ⟨rfl, rfl, rfl, rfl⟩ := slot_inj.mp he
  obtain ⟨rfl, rfl, rfl, rfl⟩ := slot_inj.mp he'
  rw [ho _ ha, ho _ hb, read_record, read_record] at hv
  refine ⟨hab, hl, projection_iff.mp hv, fun _ _ he ↦ ?_⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨hjb, hq⟩

end Board

end TopologyByExample.Forcing.CaptureNoNew
