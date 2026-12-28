/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Choices.Answers

/-!
# Drawing samples from the selected tickets

At each cutoff, take all active rows on the chosen path for the selected
order and root. The samples are measurable and satisfy every request. The
choice of a lower bound for the order controls the number of outputs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Thinning

variable {L e H r s z n l u : ZFSet.{u}} {Q k : ℕ} {b : ℕ → ℕ}
  {G A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {K : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A sampled letter is active at some selected place for the selected order. -/
def Draw (S L e : ZFSet.{u}) (G A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (z n l : ZFSet.{u}) : Prop :=
  ∃ D ∈ S, A z n D ∧ ∃ i ∈ ZFSet.omega,
    Keep S L e G (ZFSet.pair (ZFSet.pair z n) D) i ∧
      rowAt S L G (ZFSet.pair (ZFSet.pair z n) D) i l

omit [TransitiveModel V] in
theorem draw_test (F : Frame V S X B) (hL : L ∈ B) (he : e ∈ B)
    (hg : Ternary S B G) (hp : Ternary S B A) : Ternary S B (Draw S L e G A) := by
  have h := F.alg
  have hω := F.naturals
  unfold Draw rowAt ListedAt Ticket.bundle
  trace_def h [hp, keep_test F hL he hg, hg]

theorem Picks.unpack {D : ZFSet.{u}} (hp : Picks S B (Options S G Q) A)
    (ha : Domain S) (hz : z ∈ S) (hn : n ∈ ZFSet.omega) (ht : D ∈ S) (he : A z n D) :
    ∃ r s, z = ZFSet.pair r s ∧ Small S r ∧ Small S s ∧
    ∃ q > Q, ∃ d : ℕ, D = ZFSet.pair (zfNat q) (zfNat d) ∧ n ∈ zfNat q ∧
      Repeats S G (args z n (zfNat q) (zfNat d)) :=
  ⟨_, _, hp.options hz hn ha ht he⟩

omit [TransitiveModel V] in
theorem Draw.requested (ha : Domain S) (hL : Letters V L)
    (hg : Picks S B (Piece S L e H K) G) (hp : Picks S B (Options S G Q) A)
    (hz : z ∈ S) (hn : n ∈ ZFSet.omega) (hl : Draw S L e G A z n l) :
    request H K z n l := by
  obtain ⟨D, ht, he, i, hi, _, t, ht', hG, hh⟩ := hl
  obtain ⟨r, s, rfl, hr, hs, q, _, d, rfl, _⟩ := hp.unpack ha hz hn ht he
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨_, ⟨v, rfl, hv, hw⟩, -⟩ := hg.sound_at ha hL (hr.mem ha) (hs.mem ha) ht' hG
  obtain ⟨a, ha, rfl⟩ := (listed_iff ha hL hv).mp hh
  exact hw a ha

omit [TransitiveModel V] in
theorem draw_bound (ha : Domain S) (hL : Letters V L) (he : Matrix S B b e)
    (hg : Picks S B (Piece S L e H K) G) (hp : Picks S B (Options S G Q) A)
    (hz : z ∈ S) (hn : n ∈ ZFSet.omega) (hu : u ∈ (unpack z).2) (k : ℕ) :
    (outputs e (Draw S L e G A) z n u (zfNat k)).encard ≤ (((k + 1) * w Q k + 2 : ℕ) : ℕ∞) := by
  rcases (outputs e (Draw S L e G A) z n u (zfNat k)).eq_empty_or_nonempty with h | h
  · simp [h]
  obtain ⟨_, _, _, _, ⟨D, ht, hA, -⟩, -⟩ := h
  obtain ⟨r, s, rfl, hr, hs, q, hq, d, rfl, -, hh⟩ := hp.unpack ha hz hn ht hA
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  rw [unpack_pair] at hu
  let y := key (ZFSet.pair r s) n q d
  have hu' : u ∈ params y := by rwa [params_key]
  have hs' : Small S (params y) := by rwa [params_key]
  obtain ⟨f, hf⟩ := path (y := y) (L := L) he hs' hh
  refine (Set.encard_le_encard ?_).trans (results_bound ha hf hu' k (w Q k)
    (replies_bound ha hL he hg (hr.mem ha) (hs.mem ha) hu hq.le n d k))
  rintro p ⟨hp', l, hl, ⟨D', ht', hA', i, hi, hk, hh⟩, hh'⟩
  obtain rfl := hp.unique _ hz _ (ha.nat hn) D' ht' _ ht hA' hA
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hi
  exact ⟨j, hk, hp', l, hl, hh, hh'⟩

end TopologyByExample.Forcing.CaptureSmall
