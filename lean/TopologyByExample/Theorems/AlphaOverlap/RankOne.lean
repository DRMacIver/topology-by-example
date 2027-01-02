/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Rank

/-!
# Finite and first infinite incidence ranks

A point's remaining occurrences provide natural number ranks.
Conversely, when the ranks are natural numbers, the finite menu of
ranks in a row bounds the number of later occurrences of each of its
points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter
open scoped Ordinal

namespace TopologyByExample.Alpha.Overlap

variable {X : Type*} {s : ℕ → Set X} {g : ℕ → ℕ} {β : Ordinal.{0}}

/-- A prescribed row bound gives a ranking whenever each bound lies
below or at the ordinal limit. -/
theorem ranked_of_rowBound (h : RowBound g s) (hg : ∀ n, (g n : Ordinal) ≤ β) :
    Ranked β s := by
  classical
  let F (z : X) := (h.compactIncidence.pointFinite z).toFinset
  have hf (z n) : n ∈ F z ↔ z ∈ s n := (h.compactIncidence.pointFinite z).mem_toFinset
  let later (z n) := (F z).filter (n < ·)
  have hb (n) (z) (hz : z ∈ s n) : (later z n).card < g n := by
    refine (Finset.card_lt_card (show later z n ⊂ F z from
      ⟨Finset.filter_subset _ _, fun he ↦ ?_⟩)).trans_le (h n z hz _ fun i hi ↦ (hf z i).mp hi)
    exact (lt_irrefl n) (Finset.mem_filter.mp (he ((hf z n).mpr hz))).2
  refine ⟨fun z n ↦ (later z n).card, fun n ↦ ?_,
    fun n z hz ↦ (Nat.cast_lt.mpr (hb n z hz)).trans_le (hg n), ?_⟩
  · refine (Ordinal.finite_Iio_of_lt_omega0 (Ordinal.natCast_lt_omega0 (g n))).subset ?_
    rintro _ ⟨z, hz, rfl⟩
    exact show ((later z n).card : Ordinal.{0}) < g n from Nat.cast_lt.mpr (hb n z hz)
  intro z i j _ hj hij
  apply Nat.cast_lt.mpr
  apply Finset.card_lt_card
  refine ⟨fun k hk ↦ ?_, fun hh ↦ ?_⟩
  · obtain ⟨hf, hi⟩ := Finset.mem_filter.mp hk
    exact Finset.mem_filter.mpr ⟨hf, hij.trans hi⟩
  exact (lt_irrefl j) (Finset.mem_filter.mp (hh
    (Finset.mem_filter.mpr ⟨(hf z j).mpr hj, hij⟩))).2

/-- The number of possible ranks on a point bounds its multiplicity. -/
private theorem card_le (r : X → ℕ → Ordinal.{0})
    (hd : ∀ z i j, z ∈ s i → z ∈ s j → i < j → r z j < r z i)
    {z : X} {F : Finset ℕ} (hf : ∀ i ∈ F, z ∈ s i)
    {A : Finset Ordinal.{0}} (ha : ∀ i ∈ F, r z i ∈ A) : F.card ≤ A.card := by
  classical
  have hi : InjOn (r z) F := by
    intro i hi j hj he
    rcases lt_trichotomy i j with h | h | h
    · exact ((hd z i j (hf i hi) (hf j hj) h).ne he.symm).elim
    · exact h
    exact ((hd z j i (hf j hj) (hf i hi) h).ne he).elim
  rw [← Finset.card_image_of_injOn hi]
  exact Finset.card_le_card (Finset.image_subset_iff.mpr ha)

/-- The first infinite ordinal corresponds exactly to an arbitrary
row-dependent finite bound. -/
theorem ranked_omega_iff :
    Ranked ω s ↔ ∃ g : ℕ → ℕ, RowBound g s := by
  classical
  refine ⟨?_, fun ⟨g, h⟩ ↦ ranked_of_rowBound h fun n ↦ (Ordinal.natCast_lt_omega0 (g n)).le⟩
  rintro ⟨r, hf, hb, hd⟩
  let T n := (fun z ↦ r z n) '' s n
  have hm (n) : (⋃ a ∈ T n, Iio a).Finite := by
    apply (hf n).biUnion
    rintro _ ⟨z, hz, rfl⟩
    exact Ordinal.finite_Iio_of_lt_omega0 (hb n z hz)
  let H n := ((finite_Iic n).biUnion fun i _ ↦ hf i).union (hm n)
  refine ⟨fun n ↦ (H n).toFinset.card, ?_⟩
  intro n z hz F hF
  refine card_le r hd hF fun i hi ↦ (H n).mem_toFinset.mpr ?_
  rcases le_or_gt i n with h | h
  · exact .inl (mem_iUnion₂.mpr ⟨i, h, mem_image_of_mem _ (hF i hi)⟩)
  exact .inr (mem_iUnion₂.mpr ⟨r z n, mem_image_of_mem _ hz, hd z n i hz (hF i hi) h⟩)

/-- A fixed natural number as incidence rank is the corresponding
uniform multiplicity bound. -/
theorem ranked_nat_iff (m : ℕ) :
    Ranked m s ↔ RowBound (fun _ ↦ m) s := by
  classical
  refine ⟨?_, fun h ↦ ranked_of_rowBound h fun _ ↦ le_rfl⟩
  rintro ⟨r, -, hb, hd⟩
  intro _ z _ F hF
  let A := (Finset.range m).image fun n : ℕ ↦ (n : Ordinal.{0})
  refine (card_le (A := A) r hd hF ?_).trans
    (Finset.card_image_le.trans_eq (Finset.card_range m))
  intro i hi
  have h := hb i z (hF i hi)
  obtain ⟨n, he⟩ := Ordinal.lt_omega0.mp (h.trans (Ordinal.natCast_lt_omega0 m))
  rw [he] at h
  exact Finset.mem_image.mpr ⟨n, Finset.mem_range.mpr (Nat.cast_lt.mp h), he.symm⟩

end TopologyByExample.Alpha.Overlap
