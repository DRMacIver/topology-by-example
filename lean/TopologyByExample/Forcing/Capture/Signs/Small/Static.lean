/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.ProbeCode
public import TopologyByExample.Forcing.Capture.Signs.Small.Inspect

/-!
# The finite table of robust witnesses

The order, depth, place, number of columns, exception list and finite
set of letters determine the existence of the required tickets.
This relation is an initial test on the countable domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Language

open CreatureQSet

variable {H L : ZFSet.{u}} {q d n j t : ℕ} {E W : Finset ℕ}

/-- One letter gives the specified answers. -/
def Match (H L W i N U A l : ZFSet.{u}) :=
  l ∈ W ∧ ∃ D ∈ H, (∀ p ∈ D, p ∈ N) ∧ ZFSet.pair (ZFSet.pair i D) l ∈ L ∧
    ∀ p ∈ U, p ∈ D ↔ p ∈ A

omit [TransitiveModel V] in
theorem match_iff (h : Domain H) (hl : Letters V L)
    (U A : Finset (Col j)) (l : ZFSet.{u}) :
    Match H L (pack zfNat W) (zfNat j) (zfNat (Num.P j)) (pack pos U) (pack pos A) l ↔
      (∃ n ∈ W, l = zfNat n) ∧ ∃ r : Finset (Col j), letter L j r = l ∧
        ∀ p ∈ U, p ∈ r ↔ p ∈ A := by
  rw [Match, mem_pack]
  refine and_congr (exists_congr fun _ ↦ and_congr_right fun _ ↦ eq_comm) ?_
  constructor
  · rintro ⟨D, _, hd, he, hm⟩
    obtain ⟨r, rfl⟩ := subset_pos (n := Num.P j) (x := D) fun _ hp ↦ hd _ hp
    refine ⟨r, apply_eq_of_mem (isFunction_of_isFunc hl.inj.1) he, fun p hp ↦ ?_⟩
    exact (mem_pack_iff pos_inj).symm.trans
      ((hm _ (mem_pack_of_mem _ hp)).trans (mem_pack_iff pos_inj))
  rintro ⟨r, rfl, hr⟩
  refine ⟨_, pack_mem h (s := r) fun i _ ↦ h.nat (pos_omega i),
    fun _ hp ↦ pack_sub r hp, hl.pair r, ?_⟩
  exact all_pack.mpr fun p hp ↦ (mem_pack_iff pos_inj).trans
    ((hr p hp).trans (mem_pack_iff pos_inj).symm)

/-- Search all admissible finite prescriptions at this place. -/
def Gate (V : Set ZFSet.{u}) (H L : ZFSet.{u}) (t : ℕ) (a i N E W : ZFSet.{u}) :=
  ∀ U ∈ H, HasInjectionIn V U (zfNat t) → (∀ p ∈ U, p ∈ N ∧ p ∉ E) →
    ∀ A ∈ H, (∀ p ∈ A, p ∈ U) → ∃ z ∈ H, Candidate H L (Match H L W i N U A) a i z

theorem gate_iff (h : Domain H) (hl : Letters V L) :
    Gate V H L t (ZFSet.pair (zfNat q) (zfNat d)) (zfNat j) (zfNat (Num.P j))
      (pack zfNat E) (pack zfNat W) ↔ Static L t q d j E W := by
  have h₁ (U : Finset (Col j)) : pack pos U ∈ H :=
    pack_mem h (s := U) fun i _ ↦ h.nat (pos_omega i)
  have h₂ (U A : Finset (Col j)) := funext (fun l ↦ propext (match_iff (W := W) h hl U A l))
  constructor
  · intro he U hu hd A ha
    have hh : ∀ p ∈ pack pos U, p ∈ zfNat (Num.P j) ∧ p ∉ pack zfNat E :=
      all_pack.mpr fun i hi ↦ ⟨pos_mem _, fun h ↦
        hd i hi ((mem_pack_iff PartitionForcing.zfNat_injective).mp h)⟩
    have hg := he _ (h₁ U) ((pack_le pos_inj (pack_pos_in _)).mpr hu)
      hh _ (h₁ A) (fun _ hp ↦ pack_mono pos ha hp)
    rw [h₂, has_iff h hl] at hg
    exact hg
  intro hs U _ hu hd A _ ha
  obtain ⟨U, rfl⟩ := subset_pos (n := Num.P j) (x := U) fun _ hp ↦ (hd _ hp).1
  obtain ⟨A, ha', rfl⟩ := subset_pack (x := A) (s := U) (f := pos) fun _ hp ↦ ha _ hp
  rw [h₂, has_iff h hl]
  exact hs U ((pack_le pos_inj (pack_pos_in U)).mp hu)
    (fun p hp hm ↦ (hd _ (mem_pack_of_mem pos hp)).2 (mem_pack_of_mem zfNat hm)) A ha'

/-- Express the gate on one packed argument. -/
def PackedGate (V : Set ZFSet.{u}) (H L : ZFSet.{u}) (t : ℕ) (x : ZFSet.{u}) :=
  Gate V H L t (unpack x).1 (unpack (unpack (unpack x).2).1).1
    (unpack (unpack (unpack x).2).1).2 (unpack (unpack (unpack x).2).2).1
    (unpack (unpack (unpack x).2).2).2

theorem packed_gate (F : Frame V S X B) (hs : Stored V S B) (hl : Letters V L) (t : ℕ) :
    Binary S B fun _ x ↦ PackedGate V (core F) L t x := by
  have a := F.alg
  have hh := Core.test F
  have hω := F.naturals
  have hL := hl.test F hs
  have hv := trans (omega_mem (M := V)) (zfNat_mem_omega t)
  have hi := Core.formula F hs
    (P := fun U ↦ HasInjectionIn V U (zfNat t)) (by zfdef [definable_hasInjectionIn (V := V)])
  let R (a i N E W : ZFSet.{u}) := ∀ U ∈ core F,
    (U ∈ core F ∧ HasInjectionIn V U (zfNat t)) → (∀ p ∈ U, p ∈ N ∧ p ∉ E) →
    ∀ A ∈ core F, (∀ p ∈ A, p ∈ U) → ∃ z ∈ core F,
      Candidate (core F) L (Match (core F) L W i N U A) a i z
  have he a i N E W : Gate V (core F) L t a i N E W = R a i N E W := by
    unfold Gate R
    exact propext (forall_congr' fun U ↦ forall_congr' fun hu ↦ by rw [and_iff_right hu])
  simp only [PackedGate, he]
  unfold R Candidate Uses Ticket.bundle Match
  trace_def a [hi, catalog_test F hs]

end Language

end TopologyByExample.Forcing.CaptureSmall
