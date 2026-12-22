/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EventualOrder
import all TopologyByExample.Theorems.EventualOrder

/-!
# Normalised representatives of eventually alternating labellings

Fix the identity label at every sufficiently large even index. This chooses
exactly one representative of each orbit. To test a label at a given position
under specialisation, prescribe it together with an identity label far enough
along the common tail of the two representatives.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.EventualLabels

variable {G : Type} [Group G]

/-- The representative whose eventual label is the identity. -/
noncomputable def rep (x : Space G) : Total G := (normalized x).choose

theorem project_rep (x : Space G) : project (rep x) = x := (normalized x).choose_spec.1

theorem rep_tail (x : Space G) :
    ∀ᶠ n in atTop, (rep x).val.val n = (LabelCover.first G).val n :=
  (normalized x).choose_spec.2

private theorem pinned {x y : Total G} {m : ℕ} (hx : x.val.val m = some 1)
    (hy : y.val.val m = some 1) (he : project x = project y) : x = y := by
  obtain ⟨g, rfl⟩ := quotient_covering.apply_eq_iff_mem_orbit.mp he
  have hg : g = 1 := by simpa [smul_val, LabelCover.smul_val, hy] using hx
  simp [hg]

private theorem common_label {x y : Total G}
    (hx : ∀ᶠ n in atTop, x.val.val n = (LabelCover.first G).val n)
    (hy : ∀ᶠ n in atTop, y.val.val n = (LabelCover.first G).val n) :
    ∃ m, x.val.val m = some 1 ∧ y.val.val m = some 1 := by
  obtain ⟨N, h⟩ := eventually_atTop.mp (hx.and hy)
  obtain ⟨h₁, h₂⟩ := h (2 * N) (by omega)
  exact ⟨2 * N, by simp [h₁, LabelCover.first], by simp [h₂, LabelCover.first]⟩

/-- No translation is needed when the word already has the prescribed tail. -/
theorem rep_of_tail (y : Total G)
    (hy : ∀ᶠ n in atTop, y.val.val n = (LabelCover.first G).val n) :
    rep (project y) = y := by
  obtain ⟨_, h, h'⟩ := common_label (rep_tail (project y)) hy
  exact pinned h h' (project_rep _)

/-- Specialisation consists exactly of erasing labels on normalised representatives. -/
theorem specializes_iff {x y : Space G} :
    x ⤳ y ↔ ∀ n a, (rep y).val.val n = some a → (rep x).val.val n = some a := by
  constructor
  · intro h n a ha
    obtain ⟨m, hx, hy⟩ := common_label (rep_tail x) (rep_tail y)
    let U : Set (Total G) := Subtype.val ⁻¹' (LabelCover.slice n a ∩ LabelCover.slice m 1)
    have ho : IsOpen U := ((LabelCover.open_slice n a).inter
      (LabelCover.open_slice m 1)).preimage continuous_subtypeVal
    obtain ⟨z, hz, he⟩ := h.mem_open (quotient_covering.isCoveringMap.isOpenMap _ ho)
      ⟨rep y, ⟨ha, hy⟩, project_rep _⟩
    have eq : z = rep x := pinned hz.2 hx (he.trans (project_rep x).symm)
    rw [← eq]
    exact hz.1
  · intro h
    have he : rep x ⤳ rep y :=
      (subtype_specializes_iff _ _).mpr (LabelCover.specializes_iff.mpr h)
    simpa only [project_rep] using he.map quotient_covering.continuous

/-- Mutual specialisation forces all labels to agree. -/
theorem t0 : T0Space (Space G) where
  t0 x y h := by
    have hxy := specializes_iff.mp h.specializes
    have hyx := specializes_iff.mp h.symm.specializes
    have he : rep x = rep y := by
      refine Subtype.ext (LabelCover.Total.ext (funext fun n ↦ ?_))
      cases hx : (rep x).val.val n with
      | some a => exact (hyx n a hx).symm
      | none =>
        cases hy : (rep y).val.val n with
        | none => rfl
        | some a => exact hx.symm.trans (hxy n a hy)
    exact (project_rep x).symm.trans ((congrArg project he).trans (project_rep y))

end TopologyByExample.EventualLabels
