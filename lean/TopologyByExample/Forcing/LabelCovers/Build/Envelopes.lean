/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Build.Envelope

/-!
# Closing the algebra under rapidly small unions

A tail envelope is approximated by a finite string of clipped terms.
It contains all sufficiently late terms up to null sets. The complement
of even the largest such envelope remains non-null.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {f : ZFSet.{u}}

theorem Rapid.envelope_tiny (h : Rapid V f) (m : ℕ) :
    Tiny (zfNat m) (envelope f (zfNat m)) :=
  tiny_iff.mpr ⟨0, fun n _ ↦ lt_of_lt_of_le (h.envelope_bound m n)
    (dyad_mono (Nat.le_succ _))⟩

private theorem Rapid.envelope_approx (h : Rapid V f) (k l m : ℕ) (hle : k ≤ m + l) :
    ∃ S, Code V S ∧ Tiny (zfNat k) (gap (envelope f (zfNat m)) S) := by
  induction l generalizing m with
  | zero =>
    have ht : Tiny (zfNat k) (envelope f (zfNat m)) :=
      tiny_iff.mpr ⟨0, fun n _ ↦ lt_of_lt_of_le (h.envelope_bound m n)
        (dyad_mono (hle.trans (Nat.le_succ m)))⟩
    refine ⟨∅, code_bot, ht.mono fun x hx ↦ ?_⟩
    simp only [mem_gap, ZFSet.notMem_empty, iff_false, not_not] at hx
    exact hx
  | succ l ih =>
    obtain ⟨S, hs, ht⟩ := ih (m + 1) (by omega)
    have hm := zfNat_mem_omega.{u} m
    have hc := (h.code hm).clip_code hm (h.small _ hm)
    rw [h.envelope_step]
    refine ⟨_, hc.union hs, ht.mono fun x hx ↦ ?_⟩
    simp only [mem_gap, ZFSet.mem_union] at hx ⊢
    tauto

theorem Rapid.envelope_code (h : Rapid V f) (m : ℕ) :
    Code V (envelope f (zfNat m)) :=
  Code.of_approximations (envelope_mem h.mem (zfNat_mem _)) ZFSet.sep_subset
    fun k ↦ h.envelope_approx k k m (Nat.le_add_left _ _)

theorem Rapid.covers_late (h : Rapid V f) {m i : ℕ} (hle : m ≤ i) :
    Null (apply f (zfNat i) \ envelope f (zfNat m)) := by
  refine (clip_gap (h.small _ (zfNat_mem_omega i))).mono fun s hs ↦ ?_
  obtain ⟨hm, hn⟩ := ZFSet.mem_sdiff.mp hs
  exact mem_gap.mpr fun he ↦ hn (h.mem_envelope.mpr ⟨i, hle, he.mpr hm⟩)

theorem Rapid.survives (h : Rapid V f) : ¬ Null (rndBinSeqs \ envelope f (zfNat 0)) := by
  intro hn
  obtain ⟨N, hN⟩ := tiny_iff.mp (hn _ (zfNat_mem_omega 1))
  have hs := add_lt_add (hN N le_rfl) (h.envelope_bound 0 N)
  have he : rndBinSeqs.{u} ∪ envelope f (zfNat 0) = rndBinSeqs := by
    exact ZFSet.ext fun _ ↦ ⟨fun hx ↦ (ZFSet.mem_union.mp hx).elim id
      (fun h ↦ (ZFSet.mem_sep.mp h).1), fun hx ↦ ZFSet.mem_union.mpr (.inl hx)⟩
  rw [← density_union, he, density_one] at hs
  norm_num [dyad] at hs

end TopologyByExample.Forcing.LabelCovers.Build
