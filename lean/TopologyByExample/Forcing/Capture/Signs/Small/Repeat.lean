/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Schedule
public import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Internal.Naturals

/-!
# One recurring order per cutoff

At every finite cutoff, choose one order above the cutoff and one root for
which the homogeneous certificates occur arbitrarily late. This is enough for
largeness, since we will use all sufficiently late cutoffs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Filter CreatureQSet CaptureFormula

variable {L x Y e H N y i t r s z n D : ZFSet.{u}} {q d j Q : ℕ}
  {K : ZFSet.{u} → ZFSet.{u} → Prop}
  {G A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- There is a chosen ticket at the given place. -/
def OpenAt (S : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (y i : ZFSet.{u}) : Prop := ∃ t ∈ S, G y i t

/-- Tickets occur arbitrarily late at the given input. -/
def Repeats (S : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (y : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, k ∈ i ∧ OpenAt S G y i

theorem repeats_iff : Repeats S G y ↔ ∃ᶠ j in atTop, OpenAt S G y (zfNat j) := by
  simp only [Repeats, forall_mem_omega, exists_mem_omega, zfNat_mem_iff, frequently_atTop']

/-- The orders and roots suitable for a pair of finite configurations at a cutoff. -/
def Options (S : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (Q : ℕ) (z n D : ZFSet.{u}) : Prop :=
  z = ZFSet.pair (unpack z).1 (unpack z).2 ∧
  Small S (unpack z).1 ∧ Small S (unpack z).2 ∧ n ∈ ZFSet.omega ∧
  ∃ q ∈ ZFSet.omega, ∃ d ∈ ZFSet.omega, D = ZFSet.pair q d ∧ zfNat Q ∈ q ∧ n ∈ q ∧
    Repeats S G (args z n q d)

theorem pick_options (F : Frame V S X B) (hs : Stored V S B) (hg : Ternary S B G) (Q : ℕ) :
    ∃ A, Picks S B (Options S G Q) A := by
  have h := F.alg
  have hω := F.naturals
  have hQ := h.nat (zfNat_mem_omega Q)
  refine pick F hs ?_ ?_
  · unfold Options Repeats OpenAt args
    trace_def h [F.small_unary, hg]
  · rintro _ _ _ _ _ _ ⟨_, _, _, _, q, hq, d, hd, rfl, _⟩
    exact (Core.domain F).pair ((Core.domain F).nat hq) ((Core.domain F).nat hd)

omit [TransitiveModel V] in
theorem Picks.sound_at (hg : Picks S B (Piece S L e H K) G) (ha : Domain S)
    (hL : Letters V L) (hr : r ∈ S) (hs : s ∈ S) (ht : t ∈ S) {n : ℕ}
    (he : G (key (ZFSet.pair r s) n q d) (zfNat j) t) :
    q < j ∧ (∃ u : Ticket q j, t = u.encode ∧ u.Valid d ∧
        u.Keeps L (request H K (ZFSet.pair r s) (zfNat n))) ∧ UniformAt S L e s (zfNat j) t :=
  (piece_at ha hL hr hs (zfNat_mem_omega _)).mp (hg.sound _
    (args_mem ha (ha.pair hr hs) (zfNat_mem_omega _) (zfNat_mem_omega _) (zfNat_mem_omega _))
    _ (ha.nat (zfNat_mem_omega _)) t ht he)

theorem options (hL : Letters V L) (ha : Domain S) (hg : Picks S B (Piece S L e H K) G)
    {b : ℕ → ℕ} (he : Matrix S B b e) (hb : Bound V b)
    (hr : Small S r) (hs : Small S s) (hn : n ∈ ZFSet.omega)
    (hh : Big L (request H K (ZFSet.pair r s) n)) (Q : ℕ) :
    ∃ D ∈ S, Options S G Q (ZFSet.pair r s) n D := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨q, hq, d, hj⟩ := frequent_shared hL ha he hb hs hh (Q + n + 1)
  have hq' := zfNat_mem_omega.{u} q
  have hd := zfNat_mem_omega.{u} d
  have h₁ : zfNat.{u} Q ∈ zfNat q := zfNat_mem_iff.mpr (by omega)
  have h₂ : zfNat.{u} n ∈ zfNat q := zfNat_mem_iff.mpr (by omega)
  refine ⟨_, ha.pair (ha.nat hq') (ha.nat hd), by simp, by simpa, by simpa, hn,
    _, hq', _, hd, rfl, h₁, h₂, repeats_iff.mpr (hj.mono ?_)⟩
  rintro j ⟨u, hqj, hu, hu', huni⟩
  have hz := ha.pair (hr.mem ha) (hs.mem ha)
  refine hg.total _ (args_mem ha hz hn hq' hd) _ (ha.nat (zfNat_mem_omega _))
    ⟨u.encode, u.encode_mem ha, ?_⟩
  exact (piece_at ha hL (hr.mem ha) (hs.mem ha) hn).mpr
    ⟨hqj, ⟨u, rfl, hu, hu'⟩, huni⟩

/-- Every selected option has valid parameters and an infinite set of places. -/
theorem Picks.options (hp : Picks S B (Options S G Q) A) (hz : z ∈ S)
    (hn : n ∈ ZFSet.omega) (ha : Domain S) (ht : D ∈ S) (he : A z n D) :
    z = ZFSet.pair (unpack z).1 (unpack z).2 ∧ Small S (unpack z).1 ∧ Small S (unpack z).2 ∧
    ∃ q > Q, ∃ d : ℕ, D = ZFSet.pair (zfNat q) (zfNat d) ∧ n ∈ zfNat q ∧
      Repeats S G (args z n (zfNat q) (zfNat d)) := by
  obtain ⟨hz', hr, hs, _, q, hq, d, hd, hD, hQ, hn, hh⟩ :=
    hp.sound z hz n (ha.nat hn) D ht he
  obtain ⟨q, rfl⟩ := mem_omega_iff.mp hq
  obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
  exact ⟨hz', hr, hs, q, zfNat_mem_iff.mp hQ, d, hD, hn, hh⟩

end TopologyByExample.Forcing.CaptureSmall
