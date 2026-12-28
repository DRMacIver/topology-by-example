/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.Exceptions
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Shared

/-!
# Selecting homogeneous certificates

At a given cutoff we retain the letters prescribed by both the pattern
and the finite mask. The chosen certificate is determined just by the
pattern, the mask at the chosen cutoff, and the three numerical indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Filter CreatureQSet

variable {L N H e r s q d n i t : ZFSet.{u}} {K K' : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The predicate on letters for the finite pattern and the finite mask. -/
def request (H : ZFSet.{u}) (K : ZFSet.{u} → ZFSet.{u} → Prop) (z n l : ZFSet.{u}) :=
  row H z (ZFSet.pair n l) ∧ K n l

/-- A pattern, a cutoff, an order and a root. -/
def args (z n q d : ZFSet.{u}) := ZFSet.pair (ZFSet.pair z n) (ZFSet.pair q d)

theorem args_mem {z : ZFSet.{u}} (ha : Domain S) (hz : z ∈ S) (hn : n ∈ ZFSet.omega)
    (hq : q ∈ ZFSet.omega) (hd : d ∈ ZFSet.omega) : args z n q d ∈ S :=
  ha.pair (ha.pair hz (ha.nat hn)) (ha.pair (ha.nat hq) (ha.nat hd))

/-- A certificate satisfying the conditions and giving uniform initial answers. -/
def Piece (S L e H : ZFSet.{u}) (K : ZFSet.{u} → ZFSet.{u} → Prop) (y i t : ZFSet.{u}) :=
  ∃ r ∈ S, ∃ s ∈ S, ∃ n ∈ ZFSet.omega, ∃ q ∈ ZFSet.omega, ∃ d ∈ ZFSet.omega,
    y = args (ZFSet.pair r s) n q d ∧ q ∈ i ∧
      Candidate S L (request H K (ZFSet.pair r s) n) (ZFSet.pair q d) i t ∧
      UniformAt S L e s i t

theorem piece_iff (hr : r ∈ S) (hs : s ∈ S) (hn : n ∈ ZFSet.omega) (hq : q ∈ ZFSet.omega)
    (hd : d ∈ ZFSet.omega) :
    Piece S L e H K (args (ZFSet.pair r s) n q d) i t ↔ q ∈ i ∧
      Candidate S L (request H K (ZFSet.pair r s) n) (ZFSet.pair q d) i t ∧
      UniformAt S L e s i t := by
  refine ⟨?_, fun h ↦ ⟨_, hr, _, hs, _, hn, _, hq, _, hd, rfl, h⟩⟩
  rintro ⟨r', -, s', -, n', -, q', -, d', -, he, hh⟩
  simp only [args, ZFSet.pair_inj] at he
  obtain ⟨⟨⟨rfl, rfl⟩, rfl⟩, rfl, rfl⟩ := he
  exact hh

omit [TransitiveModel V] in
theorem piece_at {q d j : ℕ} (ha : Domain S) (hL : Letters V L)
    (hr : r ∈ S) (hs : s ∈ S) (hn : n ∈ ZFSet.omega) :
    Piece S L e H K (args (ZFSet.pair r s) n (zfNat q) (zfNat d)) (zfNat j) t ↔
      q < j ∧ (∃ u : Ticket q j, t = u.encode ∧ u.Valid d ∧
        u.Keeps L (request H K (ZFSet.pair r s) n)) ∧ UniformAt S L e s (zfNat j) t := by
  rw [piece_iff hr hs hn (zfNat_mem_omega _) (zfNat_mem_omega _),
    zfNat_mem_iff, candidate_iff ha hL]

theorem piece_bounded (S L e H : ZFSet.{u}) (K : ZFSet.{u} → ZFSet.{u} → Prop) :
    Bounded S (Piece S L e H K) := by
  rintro _ _ j t _ ⟨_, _, _, _, _, _, _, _, _, _, _, hq, ⟨⟨q, d, k, he, hi, u, ht, hu⟩, _⟩, _⟩
  obtain rfl := zfNat_injective hi
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨q, (zfNat_mem_iff.mp hq).le, d, u, ht, hu⟩

/-- The first homogeneous certificate in the fixed numbering. -/
def chosen (S N L e H : ZFSet.{u}) (K : ZFSet.{u} → ZFSet.{u} → Prop) :=
  selected S N (Piece S L e H K)

theorem chosen_picks (F : Frame V S X B) (hs : Stored V S B) (hL : Letters V L)
    (hn : N ∈ V) (hi : IsInjection (core F) ZFSet.omega N) (he : e ∈ B)
    (hh : H ∈ B) (hk : Binary S B K) : Picks S B (Piece S L e H K) (chosen S N L e H K) := by
  refine pick_by F hs hn hi ?_ ?_
  · have h := F.alg
    have ht := hL.test F hs
    have hω := F.naturals
    unfold Piece args Candidate Uses request UniformAt ListedAt Share entry Ticket.bundle row
    trace_def h [catalog_test F hs, hk]
  rintro _ _ _ _ _ _ ⟨_, _, _, _, _, _, _, _, _, _, _, _, ⟨⟨_, _, _, _, _, u, rfl, _⟩, _⟩, _⟩
  exact u.encode_mem (Core.domain F)

theorem chosen_congr (hr : r ∈ S) (hs : s ∈ S) (hn : n ∈ ZFSet.omega)
    (hq : q ∈ ZFSet.omega) (hd : d ∈ ZFSet.omega) (h : ∀ l, K n l ↔ K' n l) :
    chosen S N L e H K (args (ZFSet.pair r s) n q d) i t ↔
      chosen S N L e H K' (args (ZFSet.pair r s) n q d) i t := by
  have he : request H K (ZFSet.pair r s) n = request H K' (ZFSet.pair r s) n := by
    funext l
    exact propext (and_congr Iff.rfl (h l))
  simp only [chosen, selected, numbers, first, piece_iff hr hs hn hq hd, he]

end TopologyByExample.Forcing.CaptureSmall
