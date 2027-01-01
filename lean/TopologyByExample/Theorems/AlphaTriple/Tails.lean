/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Display
public import TopologyByExample.Theorems.AlphaTriple.Optimal
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Sufficiency of the disjoint subunion test

For a disjoint family, its large labels form a disjoint family
in the cofinite ideal. Outside a successful subunion apply the
P-point property in each fibre. In the fibre with label i keep
all points of the first i rows, so only finitely many fibres
can cause losses in any one selected row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.Triple

open TopologyByExample.Alpha.Matrix SetTheory Timing PowerMatrices Choice

variable {m : Data} {p : Ultrafilter ℕ} {B H T : Set (Set ℕ)} {E : Set ℕ}
  {s : ℕ → Set D}

private theorem cover_one (hp : IsPPointUltrafilter p) (s : ℕ → Set D) (E : Set ℕ)
    (i : ℕ) : ∃ C : Set ℕ, (C ∈ p → i ∈ ⋃ n ∈ E, large p (s n)) ∧
      ∀ n ∈ E, (fibre (s n) i \ C).Finite ∧ (n ≤ i → fibre (s n) i ⊆ C) := by
  classical
  by_cases he : i ∈ ⋃ n ∈ E, large p (s n)
  · exact ⟨univ, fun _ ↦ he, fun _ _ ↦ ⟨by simp, fun _ ↦ subset_univ _⟩⟩
  let t (n : ℕ) := if n ∈ E then fibre (s n) i else ∅
  have ht (n) : t n ∉ p := by
    by_cases h : n ∈ E
    · rw [show t n = _ from ite_eq_left h]
      exact fun hm ↦ he (mem_iUnion₂.mpr ⟨n, h, hm⟩)
    rw [show t n = _ from ite_eq_right h]
    exact small_finite hp finite_empty
  obtain ⟨C, hc, hf, hsub⟩ := envelope hp t ht i
  refine ⟨C, fun h ↦ (hc h).elim, fun n hn ↦ ?_⟩
  have h : t n = fibre (s n) i := ite_eq_left hn
  exact ⟨h ▸ hf n, fun hle ↦ h ▸ hsub n hle⟩

private theorem cover (hp : IsPPointUltrafilter p) (hc : Nested B H T) (hh : H = univ)
    (he : (⋃ n ∈ E, large p (s n)) ∈ B) :
    ∃ A, Allowed p B H T A ∧ ∀ n ∈ E, (s n \ A).Finite := by
  choose C hu ht using cover_one hp s E
  let A := {z : D | z.2 ∈ C z.1}
  refine ⟨A, ⟨hc.cofinite.lower hu he, hh.symm ▸ mem_univ _,
    (hc.hit_full hh).symm ▸ mem_univ _⟩, fun n hn ↦ ?_⟩
  have hf := (finite_Iio n).biUnion fun i _ ↦
    ((ht i n hn).1.image (Prod.mk i))
  apply hf.subset
  rintro ⟨i, j⟩ ⟨hz, hw⟩
  have hi : i < n := lt_of_not_ge fun h ↦ hw ((ht i n hn).2 h hz)
  exact mem_iUnion₂.mpr ⟨i, hi, j, ⟨hz, hw⟩, rfl⟩

/-- Every compatible tail rule works on the matrix model. -/
theorem Built.tails (h : Built m p B H T) (P : Set ℕ → Prop) (ht : TailTest B H P) :
    StaticTails (corner m) P := by
  rcases ht with ⟨E, he, hf⟩ | ⟨hh, hu⟩
  · exact tails_finite he hf
  refine staticTails_iff.mpr fun s hs hd ↦ ?_
  obtain ⟨E, he, hb⟩ := hu (fun n ↦ large p (s n))
    (fun n ↦ (h.allowed (hs n).2.2).cofinite)
    (fun _ _ h ↦ large_disjoint p (hd h))
  obtain ⟨A, ha, hw⟩ := cover h.point h.nested hh hb
  exact ⟨E, (h.merge.row_iff hs (by simp)).mpr ⟨A, (h.bound _).mpr ha, hw⟩, he⟩

end TopologyByExample.Alpha.Triple
