/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.Inspect
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Localize
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Pick
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Specify
import Mathlib.Order.Filter.Finite

/-!
# Avoiding the exceptional columns of chosen certificates

Select a certificate for each place and parameter, when one exists. The bound
on its exceptional columns permits us to localize them on the whole domain of
configurations at once. This leaves only countably many exceptional indices of
the column family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Filter CreatureQSet

variable {L x Y b ξ z : ZFSet.{u}} {M : Set ZFSet.{u}} [TransitiveModel M]
  {G R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
  {P : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The order of the certificate may vary, but does not exceed the index
of its place. -/
def Bounded (S : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ z ∈ S, ∀ j : ℕ, ∀ t ∈ S, R z (zfNat j) t →
    ∃ q ≤ j, ∃ d, ∃ u : Ticket q j, t = u.encode ∧ u.Valid d

/-- The exceptional columns of the chosen certificate. -/
def exceptional (S : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (z i p : ZFSet.{u}) : Prop :=
  ∃ t ∈ S, G z i t ∧ p ∈ (unpack t).1

theorem Ticket.exceptions {q j : ℕ} (u : Ticket q j) :
    (unpack u.encode.{u}).1 = pack pos u.exc := by
  simp only [Ticket.encode, Ticket.bundle, unpack_pair]

theorem Picks.small (h : Domain S) (hg : Picks S B R G) (hr : Bounded S R) (hz : z ∈ S) :
    ∀ᶠ j in atTop, (entries S (exceptional S G) z j).encard ≤ w 3 j := by
  filter_upwards [eventually_ge_atTop 4] with j hj
  have hi := h.nat (zfNat_mem_omega j)
  by_cases he : ∃ t ∈ S, G z (zfNat j) t
  · obtain ⟨t, ht, he⟩ := he
    have hsub : entries S (exceptional S G) z j ⊆ {x | x ∈ (unpack t).1} := by
      rintro p ⟨_, t', ht', he', hp⟩
      obtain rfl := hg.unique z hz _ hi t ht t' ht' he he'
      exact hp
    refine (Set.encard_le_encard hsub).trans ?_
    obtain ⟨q, hq, d, u, rfl, hu⟩ := hr z hz j t ht (hg.sound z hz _ hi t ht he)
    rw [Ticket.exceptions]
    exact (pack_size pos_inj u.exc).le.trans
      (Nat.cast_le.mpr (hu.bound.trans (exception_bound hq hj)))
  · rw [Set.encard_eq_zero.mpr (Set.eq_empty_of_forall_notMem (fun p hp ↦
      he (by obtain ⟨_, t, ht, he, -⟩ := hp; exact ⟨t, ht, he⟩)))]
    exact zero_le

theorem Picks.avoid (hg : Picks S B R G) (hr : Bounded S R) (h : Data V L x Y)
    (hmv : M ⊆ V) (ha : Algebra S B) (hl : Localizes M V S B) :
    ∃ ξ ∈ aleph1In V, ∀ α ∈ aleph1In V, ξ ⊆ α → ∀ z ∈ S,
      ∀ᶠ j in atTop, ∀ q, ∀ u : Ticket q j, G z (zfNat j) u.encode → column x α j ∉ u.exc := by
  have ht : Ternary S B (exceptional S G) := by unfold exceptional; trace_def ha [hg.test]
  have hb (z) (hz : z ∈ S) (j : ℕ) (p) (_ : p ∈ S) (he : exceptional S G z (zfNat j) p) :
      p ∈ zfNat (Num.P j) := by
    obtain ⟨t, ht, he, hp⟩ := he
    obtain ⟨q, _, d, u, rfl, _⟩ := hr z hz j t ht
      (hg.sound z hz _ (ha.nat (zfNat_mem_omega j)) t ht he)
    rw [Ticket.exceptions] at hp
    exact pack_sub _ hp
  obtain ⟨ξ, hξ, hcol⟩ := h.avoid hmv ha hl ht hb
    (fun _ hz ↦ hg.small ha.toDomain hr hz)
  refine ⟨ξ, hξ, fun α hα hh z hz ↦ ?_⟩
  filter_upwards [hcol α hα hh z hz] with j hj q u hu he
  refine hj _ (ha.nat (pos_omega _)) ((h.value hα j _).mpr rfl)
    ⟨_, u.encode_mem ha.toDomain, hu, ?_⟩
  rw [Ticket.exceptions]
  exact mem_pack_of_mem pos he

/-- Certificates keeping one measurable family of letters, indexed by the parameter
and a pair specifying the order and the root. -/
def eligible (S L : ZFSet.{u}) (P : ZFSet.{u} → ZFSet.{u} → Prop) (z i t : ZFSet.{u}) : Prop :=
  (unpack (unpack z).2).1 ∈ i ∧ Candidate S L (P (unpack z).1) (unpack z).2 i t

theorem eligible_test (F : Frame V S X B) (hs : Stored V S B) (hL : Letters V L)
    (hp : Binary S B P) : Ternary S B (eligible S L P) := by
  have ha := F.alg
  have ht := hL.test F hs
  have hω := F.naturals
  unfold eligible Candidate Uses Ticket.bundle
  trace_def ha [catalog_test F hs, hp]

theorem eligible_bounded (S L : ZFSet.{u}) (P : ZFSet.{u} → ZFSet.{u} → Prop) :
    Bounded S (eligible S L P) := by
  rintro z _ j t _ ⟨hq, ⟨q, d, k, he, hi, u, ht, hu⟩, _⟩
  obtain rfl := zfNat_injective hi
  rw [he, unpack_pair] at hq
  exact ⟨q, (zfNat_mem_iff.mp hq).le, d, u, ht, hu⟩

theorem eligible_pick (F : Frame V S X B) (hs : Stored V S B) (hL : Letters V L)
    (hp : Binary S B P) : ∃ G, Picks S B (eligible S L P) G := by
  refine pick F hs (eligible_test F hs hL hp) ?_
  rintro z _ i _ t _ ⟨_, ⟨q, d, j, _, _, u, rfl, _⟩, _⟩
  exact u.encode_mem (Core.domain F)

/-- Uniformly in a family of conditions, all but countably many columns may be imposed
on the required certificates. -/
theorem Data.eventually_ready (h : Data V L x Y) (hmv : M ⊆ V)
    (F : Frame V S X B) (hs : Stored V S B) (hl : Localizes M V S B) (hp : Binary S B P) :
    ∃ ξ ∈ aleph1In V, ∀ b, Small (aleph1In V) b → (∀ α ∈ b, ξ ⊆ α) →
      ∀ z ∈ S, Big L (P z) → Ready L x b (P z) := by
  obtain ⟨G, hg⟩ := eligible_pick F hs h.letters hp
  obtain ⟨ξ, hξ, hlate⟩ := hg.avoid (eligible_bounded S L P) h hmv F.alg hl
  refine ⟨ξ, hξ, fun b hb ht z hz he ↦ ?_⟩
  unfold Big at he
  refine he.mono ?_
  rintro q ⟨d, hj⟩
  let a := ZFSet.pair (zfNat.{u} q) (zfNat d)
  let y := ZFSet.pair z a
  have ha : a ∈ S := F.alg.pair (F.alg.nat (zfNat_mem_omega q)) (F.alg.nat (zfNat_mem_omega d))
  have hy := F.alg.pair hz ha
  have hu : ∀ᶠ j in atTop, ∀ α ∈ b, ∀ k, ∀ u : Ticket k j, G y (zfNat j) u.encode →
      column x α j ∉ u.exc := hb.1.eventually_all.mpr fun _ hα ↦ hlate _ (hb.2 hα) (ht _ hα) y hy
  refine ⟨d, (hj.and_eventually ((eventually_gt_atTop q).and hu)).mono ?_⟩
  rintro j ⟨hj, hq, he⟩
  obtain ⟨t, ht, hh⟩ := (has_iff F.alg.toDomain h.letters).mpr hj
  have hi := F.alg.nat (zfNat_mem_omega j)
  have he' : eligible S L P y (zfNat j) t := by
    simpa only [eligible, y, a, unpack_pair, zfNat_mem_iff, and_iff_right hq] using hh
  obtain ⟨t', ht', hh'⟩ := hg.total y hy _ hi ⟨t, ht, he'⟩
  have hr := hg.sound y hy _ hi t' ht' hh'
  simp only [eligible, y, a, unpack_pair, candidate_iff F.alg.toDomain h.letters] at hr
  obtain ⟨_, u, rfl, hu, hv⟩ := hr
  exact ⟨u, hu, hv, fun α hα ↦ he α hα q u hh'⟩

end TopologyByExample.Forcing.CaptureSmall
