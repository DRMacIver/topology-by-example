/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Readings.Levels

/-!
# Disjoint clopen events reading disjoint rows

Read the whole matrix as a single real, then retain only the first
label at each point. For the chosen outcome this loses nothing.
No event consults the odd bits.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter MeasureTheory
open scoped ENNReal

namespace TopologyByExample.Alpha.Transversal.Readings

open Forcing PartitionTight FairBits OldReals

open Encodable

variable {D : Set (Set ℕ)} {U : Label → Set Stream}

private theorem evens_iff (s t : Str) :
    seg (evens (fill s)) t.length = t ↔
      ∀ j < t.length, t[j]? = some (s[2 * j]?.getD false) := by
  have he (j) (hj : j < t.length) :
      (seg (evens (fill s)) t.length)[j]? = some (s[2 * j]?.getD false) := by
    simp [seg, evens, fill, hj, List.getD_eq_getElem?_getD]
  refine ⟨fun h j hj ↦ h ▸ he j hj, fun h ↦ ?_⟩
  apply List.ext_getElem
  · exact length_seg _ _
  intro j h₁ h₂
  have hm := (he j h₂).trans (h j h₂).symm
  simpa only [List.getElem?_eq_getElem h₁, List.getElem?_eq_getElem h₂, Option.some.injEq] using hm

private theorem seg_evens {y z : Stream} {l : ℕ} (h : seg y (2 * l) = seg z (2 * l)) :
    seg (evens y) l = seg (evens z) l := by
  apply List.ext_getElem
  · simp
  intro j hj _
  have hl : j < l := by simpa using hj
  have hm : 2 * j < 2 * l := by omega
  have hh := congrArg (fun s : Str ↦ s[2 * j]?) h
  simpa [seg, evens, hl, hm] using hh

/-- Membership in a row is encoded by the prefix decision at its label. -/
private def signal (H : ℕ → Set Str) (p : Label) : Set Stream :=
  {z | ∃ t ∈ H (encode p), seg (evens z) t.length = t}

private theorem coded_signal (hD : ArithClosed D) {H : ℕ → Set Str}
    (ha : Ar D (fun p : ℕ × Str ↦ p.2 ∈ H p.1)) (hl : ∀ i, ∃ l, ∀ t ∈ H i, t.length = l) :
    Coded D (signal H) := by
  constructor
  · obtain ⟨Q, hQ, he⟩ : ∃ Q : ℕ × Str → Prop, Ar D Q ∧ ∀ i s, s ∈ H i ↔ Q (i, s) :=
      ⟨_, ha, fun _ _ ↦ Iff.rfl⟩
    simp only [signal, mem_ofPred_eq, evens_iff, he]
    arith hD [hQ, Primrec.nat_mul]
  intro p
  obtain ⟨l, hh⟩ := hl (encode p)
  refine ⟨2 * l, fun y z h ↦ ?_⟩
  have eq (t) (ht : t ∈ H (encode p)) : seg (evens y) t.length = seg (evens z) t.length :=
    hh t ht ▸ seg_evens h
  exact ⟨fun ⟨t, ht, hy⟩ ↦ ⟨t, ht, (eq t ht).symm.trans hy⟩,
    fun ⟨t, ht, hz⟩ ↦ ⟨t, ht, (eq t ht).trans hz⟩⟩

/-- Remove earlier labels to make the events disjoint at every outcome. -/
private def first (U : Label → Set Stream) (p : Label) : Set Stream :=
  {z ∈ U p | ∀ r < p.1, z ∉ U (r, p.2)}

private theorem coded_first (hD : ArithClosed D) (hu : Coded D U) : Coded D (first U) := by
  constructor
  · obtain ⟨Q, hQ, he⟩ : ∃ Q : Label × Str → Prop, Ar D Q ∧ ∀ i s, fill s ∈ U i ↔ Q (i, s) :=
      ⟨_, hu.ar, fun _ _ ↦ Iff.rfl⟩
    simp only [first, mem_ofPred_eq, he]
    arith hD [hQ]
  rintro ⟨r, d⟩
  choose l hl using hu.level
  obtain ⟨m, hm⟩ := ((finite_Iic r).image fun i ↦ l (i, d)).bddAbove
  refine ⟨m, fun y z h ↦ ?_⟩
  have he (i) (hi : i ≤ r) := hl (i, d) y z (shorter (hm (mem_image_of_mem _ hi)) h)
  exact and_congr (he r le_rfl) (forall_congr' fun i ↦ forall_congr' fun hi ↦
    not_congr (he i (le_of_lt hi)))

/-- A single random point and a coded sequence of disjoint events for
each point of the grid. -/
theorem disjoint_reading (hD : ArithClosed D) (hr : Reads D univ) (s : ℕ → Set (ℕ × ℕ))
    (hd : Pairwise (Disjoint on s)) :
    ∃ z U, Passes D z ∧ Coded D U ∧ (∀ p : Label, EvenEvent (U p)) ∧
      (∀ d : ℕ × ℕ, Pairwise (Disjoint on fun r ↦ U (r, d))) ∧
      ∀ r d, d ∈ s r ↔ z ∈ U (r, d) := by
  let A : Set Label := {p | p.2 ∈ s p.1}
  obtain ⟨z, -, hz, H, ha, hl, hm⟩ := hr (encode '' A) (mem_univ _)
  have hh (p) : z ∈ signal H p ↔ p ∈ A := by
    have e : encode p ∈ encode '' A ↔ p ∈ A := by
      simp only [mem_image, encode_injective.eq_iff, exists_eq_right]
    rw [← e, hm]
    refine ⟨fun ⟨t, ht, he⟩ ↦ ⟨t.length, by rw [he]; exact ht⟩, fun ⟨l, ht⟩ ↦ ?_⟩
    exact ⟨_, ht, by rw [length_seg]⟩
  refine ⟨z, first (signal H), hz, coded_first hD (coded_signal hD ha hl), ?_, ?_, ?_⟩
  · intro p x y he
    simp only [first, signal, mem_ofPred_eq, he]
  · intro d i j hn
    refine disjoint_left.mpr fun x hx hy ↦ ?_
    rcases lt_or_gt_of_ne hn with hl | hl
    · exact hy.2 _ hl hx.1
    exact hx.2 _ hl hy.1
  intro r d
  refine ⟨fun h ↦ ⟨(hh _).mpr h, fun i hi he ↦ ?_⟩, fun h ↦ (hh _).mp h.1⟩
  exact disjoint_left.mp (hd (ne_of_lt hi)) ((hh (i, d)).mp he) h

end TopologyByExample.Alpha.Transversal.Readings
