/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceBasic

/-!
# Tails at tips and limits

Different rows are disjoint. Each row meets a direction in at
most one cell and distinct directions have disjoint tails.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Set Space

variable {X F : Type} [TopologicalSpace F] {M : Data X F}
  {x y : X} {u : X × ℕ} {a : F} {d e : Direction X} {k l : ℕ}

@[simp] theorem tip_row : tip y ∈ M.row x k ↔ y = x := Iff.rfl

@[simp] theorem limit_row : limit d ∉ M.row x k := id

@[simp] theorem site_row : site u a ∈ M.row x k ↔ u.1 = x ∧ k ≤ u.2 := Iff.rfl

@[simp] theorem tip_ray : tip x ∉ M.ray d k := id

@[simp] theorem limit_ray : limit e ∈ M.ray d k ↔ e = d := Iff.rfl

@[simp] theorem site_ray :
    site u a ∈ M.ray d k ↔ u ∈ d.cells ∧ k ≤ u.2 ∧ a ∈ M.patch d u.2 := Iff.rfl

theorem row_mono (h : k ≤ l) : M.row x l ⊆ M.row x k := by
  rintro (z | e | ⟨u, a⟩) hp
  · exact tip_row.mpr (tip_row.mp hp)
  · exact (limit_row hp).elim
  exact site_row.mpr ⟨hp.1, h.trans hp.2⟩

theorem ray_mono (h : k ≤ l) : M.ray d l ⊆ M.ray d k := by
  rintro (z | e | ⟨u, a⟩) hp
  · exact (tip_ray hp).elim
  · exact limit_ray.mpr (limit_ray.mp hp)
  exact site_ray.mpr ⟨hp.1, h.trans hp.2.1, hp.2.2⟩

theorem row_apart (hne : x ≠ y) : Disjoint (M.row x k) (M.row y l) := by
  refine disjoint_left.mpr ?_
  rintro (z | e | ⟨u, a⟩) hp hq
  · exact hne ((tip_row.mp hp).symm.trans (tip_row.mp hq))
  · exact limit_row hp
  exact hne (hp.1.symm.trans hq.1)

variable (M)

theorem row_ray (x : X) (d : Direction X) :
    ∃ k, Disjoint (M.row x k) (M.ray d 0) ∧ Disjoint (M.row x 0) (M.ray d k) := by
  obtain ⟨k, hk⟩ := d.above_row x
  refine ⟨k, disjoint_left.mpr ?_, disjoint_left.mpr ?_⟩
  all_goals
    rintro (y | e | ⟨⟨z, n⟩, a⟩) hp hq
    · exact tip_ray hq
    · exact limit_row hp
    obtain rfl := (site_row.mp hp).1
    apply (hk n (site_ray.mp hq).1).not_ge
  · exact hp.2
  exact hq.2.1

theorem ray_apart (hne : d ≠ e) :
    ∃ k, Disjoint (M.ray d k) (M.ray e 0) := by
  obtain ⟨k, hk⟩ := M.apart d e hne
  refine ⟨k, disjoint_left.mpr ?_⟩
  rintro (z | c | ⟨u, a⟩) hp hq
  · exact tip_ray hp
  · exact hne ((limit_ray.mp hp).symm.trans (limit_ray.mp hq))
  exact disjoint_left.mp (hk _ hp.2.1) hp.2.2 hq.2.2

end TopologyByExample.SplitSequences.Data
