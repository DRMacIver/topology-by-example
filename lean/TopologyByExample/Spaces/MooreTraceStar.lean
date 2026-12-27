/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceLevels

/-!
# The first parent controls an entire star

Fix the first member through a point in a sufficiently fine cover.
Later covers have stars there contained in this member. It is then
the first parent for every set in that star.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces.Data.Levels

open Set Space Topology

variable {X : Type} [TopologicalSpace X] {M : Data X} (D : M.Levels)

theorem first_through (m : ℕ) (x : X) :
    ∃ j ∈ D.family m, x ∈ j.val ∧ ∀ i : M.base, x ∈ i.val → i.val ⊆ j.val →
      Parent (D.family m) i j := by
  have hs : {j ∈ D.family m | x ∈ j.val}.Nonempty := D.cover m x
  obtain ⟨j, ⟨hj, hp⟩, hmin⟩ := least hs
  exact ⟨j, hj, hp, fun _ hx hi ↦ ⟨hj, hi, fun a ha h ↦ hmin a ⟨ha, h hx⟩⟩⟩

theorem star {x : X} {u : M.base} (hu : x ∈ u.val) (k : ℕ) :
    ∃ n, ∀ i ∈ D.family n, x ∈ i.val → M.patch i (D.cut n i) ⊆ M.patch u k := by
  obtain ⟨m, hm⟩ := D.shrink x u.val ((M.basis.isOpen u.property).mem_nhds hu)
  obtain ⟨j, hj, hx, hp⟩ := D.first_through m x
  obtain ⟨l, hl⟩ := patch_inside (i := j) (j := u) (hm m le_rfl j hj hx) k
  obtain ⟨s, hs⟩ := D.shrink x j.val ((M.basis.isOpen j.property).mem_nhds hx)
  let n := max (m + 1) (max l s)
  have hmn : m < n := (Nat.lt_succ_self m).trans_le (le_max_left _ _)
  have hln : l ≤ n := (le_max_left _ _).trans (le_max_right _ _)
  have hsn : s ≤ n := (le_max_right _ _).trans (le_max_right _ _)
  refine ⟨n, fun i hi hxi ↦ Subset.trans ?_ hl⟩
  have ht := D.trim n i m hmn j (hp i hxi (hs n hsn i hi hxi))
  rintro (y | a) ha
  · exact old_patch.mpr (old_patch.mp (ht ha))
  exact added_patch.mpr ⟨(added_patch.mp (ht ha)).1,
    hln.trans ((D.late n i).trans (added_patch.mp ha).2)⟩

end TopologyByExample.MooreTraces.Data.Levels
