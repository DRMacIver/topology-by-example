/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSums.Nowhere
public import TopologyByExample.Theorems.AlphaControl.Finite
import all TopologyByExample.Theorems.AlphaControl.Finite

/-!
# The Borel rank of the nowhere dense timing ideal

Use the first digit to choose the row of a binary matrix. Use the
remaining length to choose the column. An infinite row gives marks
on cofinally many whole levels above the corresponding first digit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TallIdeal

namespace TopologyByExample.Alpha.Timing

open Control

variable (e : ℕ ≃ List ℕ)

private def levels (z : ℕ × ℕ → Bool) (n : ℕ) : Bool :=
  z ((e n).getLast?.getD 0, (e n).length - 1)

private theorem levels_append (z : ℕ × ℕ → Bool) (i n : ℕ) {w : List ℕ}
    (he : w ++ [i] = e n) : levels e z n = z (i, w.length) := by
  simp [levels, ← he]

private theorem finiteRows_iff (z : ℕ × ℕ → Bool) :
    z ∈ finiteRows ↔ decode (levels e z) ∈ nwd e := by
  constructor
  · intro h v
    have hs : ∃ (i : ℕ) (u : List ℕ), v <:+ u ++ [i] := by
      cases v using List.reverseRecOn with
      | nil => exact ⟨0, [], ⟨[0], rfl⟩⟩
      | append_singleton u i => exact ⟨i, u, List.suffix_rfl⟩
    obtain ⟨i, u, hu⟩ := hs
    obtain ⟨m, hm⟩ := (h i).bddAbove
    let w := List.replicate (m + 1) 0
    refine ⟨w ++ (u ++ [i]), hu.trans ⟨w, rfl⟩, ?_⟩
    rintro n hn ⟨t, ht⟩
    rw [← List.append_assoc w, ← List.append_assoc t] at ht
    change levels e z n = true at hn
    rw [levels_append e z i n ht] at hn
    have hle : (t ++ (w ++ u)).length ≤ m := hm hn
    simp only [w, List.length_append, List.length_replicate] at hle
    omega
  intro h i
  obtain ⟨w, ⟨u, rfl⟩, hm⟩ := h [i]
  refine (finite_Iio u.length).subset fun j hj ↦ mem_Iio.mpr (lt_of_not_ge fun hle ↦ ?_)
  let t := List.replicate (j - u.length) 0
  obtain ⟨n, hn⟩ := e.surjective ((t ++ u) ++ [i])
  refine hm n ?_ ⟨t, by rw [hn, List.append_assoc]⟩
  change levels e z n = true
  rw [levels_append e z i n hn.symm, List.length_append, List.length_replicate,
    Nat.sub_add_cancel hle]
  exact hj

/-- Finite support in every row is exactly nowhere density of the marked
levels. Hence the Fσδ bound for the ideal cannot be lowered. -/
theorem nwd_complete : FSigmaDeltaComplete (codes (nwd e)) := by
  refine ⟨nwd_fSigmaDelta e, fun A ha ↦ (finiteRows_complete.2 A ha).trans ?_⟩
  exact ⟨levels e, continuous_pi fun _ ↦ continuous_apply _, Set.ext (finiteRows_iff e)⟩

end TopologyByExample.Alpha.Timing
