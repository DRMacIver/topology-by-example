/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlapUnion
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Uniformly bounded overlap gives exactly α₁.₅

Number the occurrences of each point separately. Occurrences with a
fixed number make up a disjoint array. A uniform bound therefore reduces
to finite termwise union. For bounds depending on the row it suffices
to be uniformly bounded on some infinite set of indices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter TallIdeal

namespace TopologyByExample.Alpha

variable {X : Type*} {s : ℕ → Set X} {g : ℕ → ℕ}

/-- Disjoint arrays meet every positive row bound. -/
theorem rowBound_of_disjoint (hg : ∀ n, 0 < g n) (hd : Pairwise (Disjoint on s)) :
    RowBound g s := by
  intro n z hz I hi
  have hs : I ⊆ {n} := fun i hm ↦ Finset.mem_singleton.mpr <|
    by_contra fun hn ↦ disjoint_left.mp (hd hn) (hi i hm) hz
  exact (Finset.card_le_card hs).trans (by rw [Finset.card_singleton]; exact hg n)

open scoped Classical in
private noncomputable def earlier (s : ℕ → Set X) (z : X) (n : ℕ) : Finset ℕ :=
  (Finset.range n).filter fun i ↦ z ∈ s i

private theorem earlier_lt {z : X} {i j : ℕ} (hz : z ∈ s i) (he : i < j) :
    (earlier s z i).card < (earlier s z j).card := by
  classical
  apply Finset.card_lt_card
  refine ⟨?_, fun h ↦ ?_⟩
  · intro k hk
    obtain ⟨hm, ht⟩ := Finset.mem_filter.mp hk
    exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr ((Finset.mem_range.mp hm).trans he), ht⟩
  have hm := h (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr he, hz⟩)
  exact (Nat.lt_irrefl i) (Finset.mem_range.mp (Finset.mem_filter.mp hm).1)

private theorem earlier_bound (hb : RowBound g s) {z : X} {n} (hz : z ∈ s n) :
    (earlier s z n).card < g n := by
  classical
  have he : n ∉ earlier s z n := fun h ↦
    (Nat.lt_irrefl n) (Finset.mem_range.mp (Finset.mem_filter.mp h).1)
  have h := hb n z hz (insert n (earlier s z n)) fun i hi ↦ by
    rcases Finset.mem_insert.mp hi with rfl | hi
    · exact hz
    exact (Finset.mem_filter.mp hi).2
  rwa [Finset.card_insert_of_notMem he] at h

variable [TopologicalSpace X] {x : X}

/-- All rows whose individual bound is at most d can be handled by a
single array with tall cofinite-capture ideal. -/
theorem Selects.tall_bounded (h : Selects .half x) (hs : Rows x s) (hb : RowBound g s)
    (d : ℕ) :
    Tall (rowIdeal .cofinite x fun n ↦ {z ∈ s n | g n ≤ d}) := by
  let S (k n : ℕ) := {z ∈ s n | (earlier s z n).card = k}
  have ht (k) : Tall (rowIdeal .cofinite x (S k)) := by
    refine h.tall_almost_disjoint (fun i ↦ (hs i).1.mono fun _ hz ↦ hz.1)
      (fun i ↦ (hs i).2.2.subset fun _ hz ↦ hz.1) fun i j hn ↦ finite_empty.subset ?_
    intro z hz
    have he := hz.1.2.trans hz.2.2.symm
    rcases hn.lt_or_gt with hij | hij
    · exact ((earlier_lt hz.1.1 hij).ne he).elim
    exact ((earlier_lt hz.2.1 hij).ne he.symm).elim
  apply rowIdeal.tall_mono (rowIdeal.tall_biUnion (finite_Iio d) (fun k _ ↦ ht k))
  intro n z hz
  exact mem_iUnion₂.mpr ⟨_, (earlier_bound hb hz.1).trans_le hz.2, hz.1, rfl⟩

/-- Uniformly bounded multiplicity allows cofinite capture after every
infinite restriction. -/
theorem Selects.tall_uniform (h : Selects .half x) (hs : Rows x s)
    {d : ℕ} (hb : RowBound (fun _ ↦ d) s) : Tall (rowIdeal .cofinite x s) :=
  rowIdeal.tall_mono (h.tall_bounded hs hb d) fun _ _ hz ↦ ⟨hz, le_rfl⟩

/-- With positive row bounds the condition always implies α₁.₅. -/
theorem HalfFor.half (h : HalfFor x (RowBound g)) (hg : ∀ n, 0 < g n) :
    Selects .half x :=
  selects_iff_disjoint.mpr fun s hs hd ↦ h s hs (rowBound_of_disjoint hg hd)

/-- If the positive row bounds do not tend to infinity, the resulting
selection problem is exactly α₁.₅. -/
theorem halfFor_iff_of_not_tendsto (hg : ∀ n, 0 < g n) (hn : ¬ Tendsto g atTop atTop) :
    HalfFor x (RowBound g) ↔ Selects .half x := by
  refine ⟨fun h ↦ h.half hg, fun h s hs hb ↦ ?_⟩
  have hex : ∃ d, {n | g n ≤ d}.Infinite := by
    by_contra! hf
    refine hn (tendsto_atTop.mpr fun d ↦ ?_)
    rw [← Nat.cofinite_eq_atTop]
    exact mem_cofinite.mpr ((hf d).subset fun n hm ↦ show g n ≤ d from le_of_not_ge hm)
  obtain ⟨d, hd⟩ := hex
  obtain ⟨J, hj, hi, A, ha, he⟩ := h.tall_bounded hs hb d _ hd
  refine ⟨A, ha, hi.mono fun n hn ↦ Set.Finite.subset (he n hn) ?_⟩
  exact fun z hz ↦ ⟨⟨hz.1, hj hn⟩, hz.2⟩

end TopologyByExample.Alpha
