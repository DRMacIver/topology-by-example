/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LineBridges.Earring
public import TopologyByExample.Theorems.LineBridges.Dispersion
public import TopologyByExample.Theorems.StarCovering
import TopologyByExample.Theorems.PolishSpacesClassic1

/-!
# Finite stars and a countable dispersion set on the bridged earring

Select a bridge whose two circles have larger indices than those
represented by the chosen finite set. Its chart misses that set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace BridgedEarring

theorem dispersion : HasCountableDispersionSet Space :=
  row.countable_dispersion PolishSpaces.hawaiianEarring_hasCountableDispersionSet

/-- The old circle index where defined, and the bridge index at a new point. -/
private def level : Space → ℕ :=
  Sum.elim (fun y ↦ (invFun coord y).1) Prod.snd

private theorem bound (k : ℕ) (t : ℝ) :
    request k ≤ level (row.cross ((), 2 * k) t) := by
  have h := leftInverse_invFun coord_open.injective
  rcases lt_trichotomy t 0 with ht | rfl | ht
  · rw [row.left _ ht]
    change request k ≤ (invFun coord (coord (circle (2 * k), (visit (2 * k)).2 + t))).1
    rw [h _, circle, even]
    exact le_rfl
  · rw [row.cross_zero]
    change request k ≤ 2 * k
    exact (request_le k).trans (by omega)
  rw [row.right _ ht]
  change request k ≤ (invFun coord (coord (circle (2 * k + 1), (visit (2 * k + 1)).2 + t))).1
  rw [h _, circle, odd]
  exact (request_le k).trans (Nat.le_add_right _ _)

theorem not_strongly_star : ¬ StarCover.StronglyStarCompact Space := by
  intro h
  let U : Option (Unit × ℕ) → Set Space
    | none => range row.base
    | some b => range (row.cross b)
  have ho (i) : IsOpen (U i) := by
    cases i
    · exact row.open_base.isOpen_range
    exact (row.cross_open _).isOpen_range
  have hc (x : Space) : ∃ i, x ∈ U i := by
    rcases x with y | b
    · exact ⟨none, y, rfl⟩
    exact ⟨some b, 0, row.cross_zero b⟩
  obtain ⟨A, ha, he⟩ := StarCover.PointStar.elim h U ho hc
  obtain ⟨n, hn⟩ := ((show A.Finite from ha).image level).bddAbove
  obtain ⟨k, hk⟩ := scan.surjective (n + 1, 0)
  let b := ((), 2 * k)
  obtain ⟨i, hi, hx⟩ := he (row.joint b)
  have hi' : i = some b := by
    rcases i with _ | c
    · obtain ⟨y, hy⟩ := hi
      exact (row.apart _ _ hy).elim
    obtain ⟨t, ht⟩ := hi
    rcases row.new_point c t with ⟨y, hy⟩ | h
    · exact (row.apart _ _ (hy.trans ht)).elim
    exact congrArg some (row.joint_injective (h.symm.trans ht))
  rw [hi'] at hx
  obtain ⟨x, hx, t, rfl⟩ := hx
  have hl := (bound k t).trans (hn (mem_image_of_mem _ hx))
  rw [request, hk] at hl
  exact Nat.not_succ_le_self n hl

end BridgedEarring

end TopologyByExample.LineBridges
