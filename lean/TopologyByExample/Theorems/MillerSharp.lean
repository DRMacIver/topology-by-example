/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerUpper
public import TopologyByExample.Theorems.MillerLower
public import TopologyByExample.Theorems.MillerAlt

/-!
# Exact finite ranks on the tree spaces

The unmarked and marked root slices enter consecutive additive levels.
For either convention the entire family of sets with the Baire property
appears exactly one stage above positive depth.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Miller

private theorem marked_compl : (root true)ᶜ = root false := by
  ext ⟨_ | _, t⟩ <;> simp [root]

/-- At positive depth the unmarked slice first appears one stage above the depth. -/
theorem unmarked_rank (n k : ℕ) :
    root false ∈ Lev (R (n + 1)) k ↔ n + 2 ≤ k := by
  constructor
  · intro h
    exact Nat.succ_le_of_lt (lt_of_not_ge fun hle ↦
      lower n (lev_mono (algebra_R _) hle h))
  · intro h
    apply lev_mono (algebra_R _) h
    rw [upper]
    exact (clopen_root false).isOpen.baireMeasurableSet

/-- The marked slice first appears at the additive level equal to the depth. -/
theorem marked_rank (n k : ℕ) : root true ∈ Lev (R n) k ↔ n ≤ k := by
  constructor
  · intro h
    cases n with
    | zero => exact Nat.zero_le _
    | succ n =>
      have hc := lev_compl (algebra_R _) h
      rw [marked_compl, unmarked_rank] at hc
      exact Nat.le_of_succ_le_succ hc
  · intro h
    apply lev_mono (algebra_R _) h
    exact pull_lev (E := R n) id (fun t ht ↦ ⟨t, ht, .rfl⟩) (marked n)

/-- The exact exhaustion criterion for the additive hierarchy. -/
theorem additive_exact (n k : ℕ) :
    Lev (R (n + 1)) k = {s | BaireMeasurableSet s} ↔ n + 2 ≤ k := by
  constructor
  · intro h
    apply (unmarked_rank n k).mp
    rw [h]
    exact (clopen_root false).isOpen.baireMeasurableSet
  · intro h
    refine Subset.antisymm (fun _ h' ↦ baire_lev h') ?_
    rw [← upper (n + 1)]
    exact lev_mono (algebra_R _) h

/-- Countable unions and intersections preserve the Baire property. -/
theorem countablyClosed_baire : CountablyClosed {s : Set Tree | BaireMeasurableSet s} := by
  intro f hf
  refine ⟨BaireMeasurableSet.iUnion hf, ?_⟩
  have he := (BaireMeasurableSet.iUnion fun i ↦ BaireMeasurableSet.compl (hf i)).compl
  rwa [← compl_iInter, compl_compl] at he

/-- Alternating countable operations on leaf tests corrected by meagre sets generate
all sets with the Baire property. -/
theorem finiteLevels_R (n : ℕ) : finiteLevels (R n) = {s | BaireMeasurableSet s} := by
  have he : alt (R n) (n + 1) = {s | BaireMeasurableSet s} := by
    rw [alt_eq_lev (algebra_R n) _, upper]
    rw [upper]
    exact fun _ h ↦ BaireMeasurableSet.compl h
  refine Subset.antisymm (finiteLevels_min ?_ countablyClosed_baire) ?_
  · exact fun _ h ↦ baire_lev (r := 0) h
  · rw [← he]
    exact subset_iUnion (alt (R n)) _

/-- For either parity of the last operation, the first stage exhausting the component
of positive depth is one stage above its depth. -/
theorem alternating_exact (n k : ℕ) :
    alt (R (n + 1)) k = {s | BaireMeasurableSet s} ↔ n + 2 ≤ k := by
  constructor
  · intro he
    apply (unmarked_rank n k).mp
    by_cases e : k % 2 = 0
    · have h : root true ∈ alt (R (n + 1)) k := by
        rw [he]
        exact (clopen_root true).isOpen.baireMeasurableSet
      simpa only [alt_iff (algebra_R _), ite_eq_left e, marked_compl] using h
    · have h : root false ∈ alt (R (n + 1)) k := by
        rw [he]
        exact (clopen_root false).isOpen.baireMeasurableSet
      simpa only [alt_iff (algebra_R _), ite_eq_right e] using h
  · intro h
    have he := (additive_exact n k).mpr h
    rw [alt_eq_lev (algebra_R _) _, he]
    rw [he]
    exact fun _ h' ↦ BaireMeasurableSet.compl h'

/-- The height-one component already grows in the first step. -/
theorem first_step : alt (R 1) 0 ≠ alt (R 1) 1 := by
  intro he
  have h : root true ∈ alt (R 1) 1 := by
    rw [alt_iff (algebra_R 1)]
    exact (marked_rank 1 1).mpr le_rfl
  rw [← he] at h
  exact (by decide : ¬ 1 ≤ 0) ((marked_rank 1 0).mp h)

end TopologyByExample.Miller
