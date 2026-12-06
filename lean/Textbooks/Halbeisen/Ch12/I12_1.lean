/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.1: the Hales–Jewett theorem

The item states that for positive numbers `n` and `r` there is a positive `l` such that every `r`-colouring of the
functions from `l` to `n` admits a non-empty set `s` of coordinates and an assignment `g` off `s` for which the
functions agreeing with `g` off `s` and constant on `s` form a monochromatic set. The Lean statement uses the
glossary predicate `IsHalesJewettBound`, which carries exactly this clause, and records the positivity of `l`
explicitly. The proof here does not follow the book's argument, which comes later in the chapter. It is a
translation of the Hales–Jewett theorem for combinatorial lines in Mathlib: a line over `Fin n` in a finite index
type gives a set of the required form once the index type is identified with `Fin l`. The remark that the least
such `l` is written `HJ(n, r)`, with its example, is not part of this item and is not formalized here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Transfers a monochromatic combinatorial line in an arbitrary finite index type to the Hales–Jewett property
with bound the cardinality of the index type. A line `L` with `L.idxFun i = none` for some `i` gives the wildcard
set; its fixed coordinates give `g`, and the points of `L` are exactly the functions with the required shape. -/
private theorem isHalesJewettBound_card_of_lines {n r : ℕ} (hn : 0 < n) (ι : Type) [Fintype ι]
    (hι : ∀ C : (ι → Fin n) → Fin r, ∃ L : Combinatorics.Line (Fin n) ι, L.IsMono C) :
    IsHalesJewettBound n r (Fintype.card ι) := by
  intro π
  let E : Fin (Fintype.card ι) ≃ ι := (Fintype.equivFin ι).symm
  let C : (ι → Fin n) → Fin r := fun y => π (fun i => y (E i))
  obtain ⟨L, c, hc⟩ := hι C
  have hs : (Finset.univ.filter (fun i : Fin (Fintype.card ι) => L.idxFun (E i) = none)).Nonempty := by
    obtain ⟨j, hj⟩ := L.proper
    exact ⟨E.symm j, by simp [hj]⟩
  obtain ⟨i0, hi0⟩ := hs
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hi0
  refine ⟨Finset.univ.filter (fun i : Fin (Fintype.card ι) => L.idxFun (E i) = none), ⟨i0, by simpa using hi0⟩,
    fun i => (L.idxFun (E i)).getD ⟨0, hn⟩, c, fun f hf hconst => ?_⟩
  have hkey : (fun j : ι => f (E.symm j)) = L (f i0) := by
    funext j
    obtain ⟨i, rfl⟩ := E.surjective j
    simp only [Equiv.symm_apply_apply, Combinatorics.Line.coe_apply]
    cases h : L.idxFun (E i) with
    | none =>
      have hi : i ∈ Finset.univ.filter (fun i : Fin (Fintype.card ι) => L.idxFun (E i) = none) := by
        simp [h]
      have hi0' : i0 ∈ Finset.univ.filter (fun i : Fin (Fintype.card ι) => L.idxFun (E i) = none) := by
        simpa using hi0
      rw [Option.getD_none]
      exact hconst i hi i0 hi0'
    | some a =>
      have hi : i ∉ Finset.univ.filter (fun i : Fin (Fintype.card ι) => L.idxFun (E i) = none) := by
        simp [h]
      rw [Option.getD_some]
      rw [hf i hi]
      simp [h]
  have h1 := hc (f i0)
  simp only [C] at h1
  rw [← hkey] at h1
  simpa using h1

/-- Halbeisen 12.1. For positive `n` and `r` there is a positive `l` with the Hales–Jewett property for `n`
and `r`. -/
theorem exists_positive_hales_jewett_bound (n r : ℕ) (hn : 0 < n) (hr : 0 < r) :
    ∃ l : ℕ, 0 < l ∧ IsHalesJewettBound n r l := by
  obtain ⟨ι, hfin, hι⟩ := Combinatorics.Line.exists_mono_in_high_dimension (Fin n) (Fin r)
  have hpos : 0 < Fintype.card ι := by
    obtain ⟨L, _⟩ := hι (fun _ => ⟨0, hr⟩)
    obtain ⟨j, _⟩ := L.proper
    exact Fintype.card_pos_iff.mpr ⟨j⟩
  exact ⟨Fintype.card ι, hpos, isHalesJewettBound_card_of_lines hn ι hι⟩

end Halbeisen
