/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SquareFlaps
public import TopologyByExample.Theorems.CutPoints
import Mathlib.Analysis.Convex.PathConnected

/-!
# Separating arcs in the square with flaps

Each interior fibre separates the space, but deleting any proper subset of any fibre
leaves a path connected space. One surviving point suffices because it lies on a section.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set
open scoped unitInterval

namespace TopologyByExample.SquareFlaps

/-- A fibre over an interior point separates the two ends of the square. -/
theorem fibre_separates {t : I} (ht : 0 < t) (ht' : t < 1) :
    ¬ IsPreconnected {x : Space | projection x = t}ᶜ := by
  intro h
  have h0 : sheet 0 0 ∈ {x : Space | projection x = t}ᶜ := ht.ne
  have h1 : sheet 1 0 ∈ {x : Space | projection x = t}ᶜ := ht'.ne'
  obtain ⟨x, hx, he⟩ := h.intermediate_value h0 h1 continuous_projection.continuousOn
    (show t ∈ Icc (projection (sheet 0 0)) (projection (sheet 1 0)) from ⟨ht.le, ht'.le⟩)
  exact hx he

/-- Deleting any proper subset of one fibre leaves a path connected space. -/
theorem isPathConnected_compl_of_ssubset_fibre {t : I} {S : Set Space}
    (hS : S ⊂ {x | projection x = t}) : IsPathConnected Sᶜ := by
  obtain ⟨x, hx, hx'⟩ := exists_of_ssubset hS
  have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, unitInterval.zero_mem⟩)
  have along (a : Space) (ha : projection a = t) (ha' : a ∉ S) (u : I) :
      ∃ b, projection b = u ∧ JoinedIn Sᶜ a b := by
    obtain ⟨s, hs, hr, hsa⟩ := exists_section a
    rw [ha] at hsa
    refine ⟨s u, hr u, ((isPathConnected_range hs).joinedIn a ⟨t, hsa⟩ _ (mem_range_self u)).mono
      (range_subset_iff.mpr fun v hv ↦ ha' ?_)⟩
    have he : v = t := (hr v).symm.trans (hS.le hv)
    rwa [← hsa, ← he]
  have across {u : I} (hu : u ≠ t) {a b : Space} (ha : projection a = u)
      (hb : projection b = u) : JoinedIn Sᶜ a b := by
    obtain ⟨e⟩ := nonempty_fibreHomeomorph u
    have hf : IsPathConnected {z | projection z = u} :=
      isPathConnected_iff_pathConnectedSpace.mpr e.symm.pathConnectedSpace
    exact (hf.joinedIn a ha b hb).mono fun _ hz h ↦ hu (hz.symm.trans (hS.le h))
  refine ⟨x, hx', fun y hy ↦ ?_⟩
  by_cases ht : projection y = t
  · obtain ⟨u, hu⟩ := exists_ne t
    obtain ⟨a, ha, hxa⟩ := along x hx hx' u
    obtain ⟨b, hb, hyb⟩ := along y ht hy u
    exact (hxa.trans (across hu ha hb)).trans hyb.symm
  · obtain ⟨a, ha, hxa⟩ := along x hx hx' (projection y)
    exact hxa.trans (across ht ha rfl)

/-- Interior fibres disconnect the space, whereas a proper part of any fibre can be deleted
without losing path connectedness. -/
theorem fibre_deletion (t : I) :
    (0 < t → t < 1 → ¬ IsPreconnected {x : Space | projection x = t}ᶜ) ∧
    ∀ S : Set Space, S ⊂ {x | projection x = t} → IsPathConnected Sᶜ :=
  ⟨fun ht ht' ↦ fibre_separates ht ht', fun _ h ↦ isPathConnected_compl_of_ssubset_fibre h⟩

/-- The space has no cut point since a singleton is a proper subset of its fibre. -/
theorem not_hasCutPoint : ¬ HasCutPoint Space := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_point
  obtain ⟨y, hy⟩ := exists_ne x.val.2.1
  have hs : ({x} : Set Space) ⊂ {z | projection z = projection x} := by
    refine ⟨singleton_subset_iff.mpr rfl, fun hsub ↦ ?_⟩
    have he : sheet (projection x) y = x := hsub (show projection (sheet _ y) = projection x by rfl)
    exact hy (congrArg (fun z : Space ↦ z.val.2.1) he)
  exact hx (isPathConnected_compl_of_ssubset_fibre hs).isConnected.isPreconnected

end TopologyByExample.SquareFlaps
