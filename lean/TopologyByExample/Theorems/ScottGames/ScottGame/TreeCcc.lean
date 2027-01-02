/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.TreeWindows

/-!
# The countable chain condition for the compact Hausdorff patch

The rational heights and the finite binary patterns have only
countably many possible combinations. Every sequence of open sets
with one description has a point belonging to infinitely many of them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.Tower

open SequentialScott.Tokens
open Cardinal hiding univ

open Columns CorsonCcc

variable {H : CoverFamilies}

theorem low_point (H : CoverFamilies) {s t : ℚ} (hp : 0 < (s : ℝ)) (hst : s < t)
    (ht : (t : ℝ) ≤ 1) (x : ℕ → Space H) (hx : ∀ n, (t : ℝ) ≤ (x n).ht) :
    ∃ d : Space H, (s : ℝ) < d.ht ∧ ∀ n, ∃ j ≥ n, d ≤ x j := by
  have he : (s : ℝ) < t := by exact_mod_cast hst
  obtain ⟨d, hd, he⟩ := CoherentScott.exists_lower_bound (open_high (system H) s hp.le)
    (ScottDenseLower.compact_wayBelow (compact_band (stable H) (hp.trans he) ht ∅)
      (fun _ h ↦ he.trans_le h.1)) x (fun n ↦ ⟨hx n, by simp⟩)
  refine ⟨d, hd, fun n ↦ ?_⟩
  obtain ⟨j, hj, hh⟩ := he n
  exact ⟨j, hj, FirstCountableScott.specLE_iff_le.mp hh⟩

/-- Even without distinctness of the open sets the conclusion is frequent membership. -/
theorem frequent (p : Description) (V : ℕ → Set (K H)) (hv : ∀ i, ∃ E, Represents (V i) p E) :
    ∃ y, ∀ n, ∃ j ≥ n, y ∈ V j := by
  obtain ⟨s, t, R⟩ := p
  choose E hp hst ht hc hf hd hh using hv
  have he : (s : ℝ) < t := by exact_mod_cast (show s < t from hst 0)
  let x (n : ℕ) : Space H := ⟨t, E n, ((hp 0).trans he).le, ht n,
    fun h ↦ ((hp 0).trans he).ne' h |>.elim,
    fun _ _ h ↦ (hf n).restrict (Rat.cast_lt.mp h).le Subset.rfl, hc n⟩
  obtain ⟨d, hs, h⟩ := low_point H (hp 0) (hst 0) (ht 0) x (fun _ ↦ le_rfl)
  let A := {j | d ≤ x j}
  let D := ⋃ j ∈ A, E j
  have hl : D ⊆ d.E := iUnion₂_subset fun j hj ↦ (show d ≤ x j from hj).2
  have hc' : ClosedUnder D := by
    intro a ha i
    obtain ⟨j, hj, ha⟩ := mem_iUnion₂.mp ha
    exact mem_iUnion₂.mpr ⟨j, hj, hc j a ha i⟩
  have hd' : Disjoint D (forbidden R) := by
    refine disjoint_left.mpr fun a ha hb ↦ ?_
    obtain ⟨j, _, ha⟩ := mem_iUnion₂.mp ha
    exact disjoint_left.mp (hd j) ha hb
  let y : K H := ⟨⟨s, D, (hp 0).le, he.le.trans (ht 0), fun h ↦ ((hp 0).ne' h).elim,
    fun q hq hv ↦ Fits.restrict (H := H) (d.fit q hq (hv.trans hs)) le_rfl hl, hc'⟩⟩
  refine ⟨y, fun n ↦ ?_⟩
  obtain ⟨j, hj, hj'⟩ := h n
  exact ⟨j, hj, hh j y rfl (subset_iUnion₂_of_subset j hj' Subset.rfl) hd'⟩

theorem patch_ccc (H : CoverFamilies) : TopologicalCcc (K H) := by
  intro S ho hd
  let D (p : Description) := {U ∈ S | ∃ E, Represents U p E}
  have hf (p) : (D p).Finite := by
    by_contra h
    let e := (show (D p).Infinite from h).natEmbedding _
    obtain ⟨y, hy⟩ := frequent p (fun i ↦ (e i).val) (fun i ↦ (e i).property.2)
    obtain ⟨i, _, hi⟩ := hy 0
    obtain ⟨j, hj, hj'⟩ := hy (i + 1)
    exact (Nat.ne_of_lt hj) (e.injective (Subtype.ext
      (hd.elim_set (e i).property.1 (e j).property.1 y hi hj')))
  apply (countable_iUnion fun p ↦ (hf p).countable).mono
  intro V hv
  obtain ⟨p, hp⟩ := represent (ho V hv).1 (ho V hv).2
  exact mem_iUnion.mpr ⟨p, hv, hp⟩

end TopologyByExample.ScottGame.Tower
