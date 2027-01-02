/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Readings.Basic

/-!
# Arithmetic codes for the probabilities of clopens

Look for a level on which membership is stable on finite words.
The same level suffices on all infinite paths by local constancy.
We can therefore calculate the probability by adding the weights
of the corresponding words.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter MeasureTheory
open scoped ENNReal

namespace TopologyByExample.Alpha.Transversal.Readings

open Forcing PartitionTight FairBits OldReals

variable {D : Set (Set ℕ)} {ι : Type} [Primcodable ι] {E : ι → Set Stream}

theorem seg_fill (s : Str) : seg (fill s) s.length = s := by
  apply List.ext_getElem
  · exact length_seg _ _
  intro i _ hi
  simp [seg, fill, hi]

theorem seg_fill_le {s : Str} {n : ℕ} (h : n ≤ s.length) :
    seg (fill s) n = s.take n := by
  simpa only [seg_fill] using (take_seg (y := fill s) h).symm

theorem shorter {y z : Stream} {n m : ℕ} (h : n ≤ m) (he : seg y m = seg z m) :
    seg y n = seg z n := by
  rw [← take_seg h, ← take_seg (y := z) h, he]

/-- Membership at level n agrees with membership on longer finite words. -/
def Stable (S : Set Stream) (n : ℕ) : Prop :=
  ∀ s : Str, n ≤ s.length → (fill s ∈ S ↔ fill (s.take n) ∈ S)

theorem Coded.stable (h : Coded D E) (i : ι) : ∃ n, Stable (E i) n := by
  obtain ⟨n, hn⟩ := h.level i
  refine ⟨n, fun s hs ↦ hn _ _ ?_⟩
  rw [seg_fill_le hs, seg_fill_le (by simpa using hs), List.take_take, min_self]

theorem Coded.mem_iff (h : Coded D E) {i : ι} {n : ℕ} (hn : Stable (E i) n)
    (z : Stream) : z ∈ E i ↔ fill (seg z n) ∈ E i := by
  obtain ⟨m, hm⟩ := h.level i
  let L := max n m
  have he : seg (fill (seg z L)) L = seg z L := by
    simpa only [length_seg] using seg_fill (seg z L)
  have hs := hn (seg z L) (by simp [L])
  rw [take_seg (le_max_left n m)] at hs
  exact (hm _ _ (shorter (le_max_right n m) he.symm)).trans hs

/-- There is an arithmetic choice of a sufficient level simultaneously
for all events. -/
theorem Coded.levels (h : Coded D E) (hD : ArithClosed D) :
    ∃ l : ι → ℕ, Ar D (fun p : ι × ℕ ↦ l p.1 = p.2) ∧ ∀ i, Stable (E i) (l i) := by
  refine RandomGuess.exists_fun hD (R := fun i ↦ Stable (E i)) ?_ h.stable
  obtain ⟨Q, hQ, he⟩ : ∃ Q : ι × Str → Prop, Ar D Q ∧ ∀ i s, fill s ∈ E i ↔ Q (i, s) :=
    ⟨_, h.ar, fun _ _ ↦ Iff.rfl⟩
  simp only [Stable, he, iff_iff_implies_and_implies]
  arith hD [hQ]

/-- Express each event as a union of cylinders at a single level. -/
theorem Coded.words (h : Coded D E) (hD : ArithClosed D) :
    ∃ S : ι → Set Str, Ar D (fun p : ι × Str ↦ p.2 ∈ S p.1) ∧
      (∀ i, hits (S i) = E i) ∧ ∀ i, RandomGuess.weight (S i) = bits (E i) := by
  obtain ⟨l, hl, hs⟩ := h.levels hD
  let S (i) := {s : Str | s.length = l i ∧ fill s ∈ E i}
  have he (i) : hits (S i) = E i := by
    ext z
    constructor
    · rintro ⟨n, hn, hz⟩
      rw [length_seg] at hn
      exact (h.mem_iff (hs i) z).mpr (hn ▸ hz)
    exact fun hz ↦ ⟨l i, length_seg .., (h.mem_iff (hs i) z).mp hz⟩
  refine ⟨S, ?_, he, fun i ↦ ?_⟩
  · exact Ar.and hD ((hl.comp hD (f := fun p : ι × Str ↦ (p.1, p.2.length))
      (by arith hD)).of_iff fun _ ↦ eq_comm) h.ar
  rw [← he]
  refine weight_eq_bits fun s hs t ht hp ↦ ?_
  exact hp.eq_of_length (hs.1.trans ht.1.symm)

/-- Comparisons with dyadic thresholds are arithmetic in the same data. -/
theorem Coded.cost (h : Coded D E) (hD : ArithClosed D) :
    Ar D (fun p : ι × ℕ ↦ bits (E p.1) ≤ 2⁻¹ ^ p.2) := by
  obtain ⟨S, hs, -, he⟩ := h.words hD
  exact (RandomGuess.ar_le hD hs).of_iff fun p ↦ by rw [RandomGuess.le_iff, he]

end TopologyByExample.Alpha.Transversal.Readings
