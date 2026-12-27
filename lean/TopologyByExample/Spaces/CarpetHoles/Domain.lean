/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetHoles.Separation

/-!
# The exact residual domain and its peripheral points

Taking the first failed middle-third test produces a retained hole because a finer
closed square meeting an earlier open hole lies entirely in it. The carpet is exactly
the residual domain, including the boundary of every retained square.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetHoles

open Metric CarpetPlane CarpetPolygon MengerCells

variable {x : P} {n : ℕ} {D : Square}

theorem first_hole (hx : x ∈ outer.disk)
    (h : ∃ n, middle n x.1 ∧ middle n x.2) : ∃ D ∈ holes, x ∈ D.hole := by
  classical
  let n := Nat.find h
  obtain ⟨h₁, h₂⟩ := Nat.find_spec h
  obtain ⟨i, hi⟩ := middle_cut.mp h₁
  obtain ⟨j, hj⟩ := middle_cut.mp h₂
  have hi' := bound_index (outer_iff.mp hx).2.1 hi
  have hj' := bound_index (outer_iff.mp hx).2.2.2 hj
  let D := tile n i j
  have hD : x ∈ D.hole := hole_iff.mpr ⟨hi, hj⟩
  refine ⟨D, ⟨n, i, j, hi', hj', rfl, ?_⟩, hD⟩
  rintro m hm ⟨h₃, h₄⟩
  obtain ⟨k, hk⟩ := middle_cut.mp h₃
  obtain ⟨l, hl⟩ := middle_cut.mp h₄
  have hd : D.c ∈ (tile m k l).hole := hole_iff.mpr ⟨hk, hl⟩
  have hc : D.disk ⊆ (tile m k l).hole := captured hm (D.hole_subset D.centre)
    ((tile m k l).hole_subset hd) (by rw [dist_self]; exact mul_pos (by norm_num) D.positive)
  exact Nat.find_min h hm (in_middle (hc (D.hole_subset hD)))

/-- The ternary definition and the description by disjoint open holes agree. -/
theorem carpet_eq : carpet = domain outer holes := by
  ext x
  constructor
  · rintro ⟨hx, h⟩
    refine ⟨outer_iff.mpr hx, ?_⟩
    rintro _ ⟨n, i, j, _, _, rfl, _⟩ hd
    exact h n (in_middle hd)
  · intro hx
    refine ⟨outer_iff.mp hx.1, ?_⟩
    intro n hn
    obtain ⟨D, hd, hD⟩ := first_hole hx.1 ⟨n, hn⟩
    exact hx.2 D hd hD

theorem compact : IsCompact carpet := by rw [carpet_eq]; exact compact_domain _ _

theorem outer_subset : outer.rim ⊆ carpet := by rw [carpet_eq]; exact valid.outer

theorem inner_subset (hd : D ∈ holes) : D.rim ⊆ carpet := by
  rw [carpet_eq]
  exact valid.inner hd

/-- Points on the outer rim or a deleted square boundary. -/
def peripheral (x : P) : Prop := x ∈ outer.rim ∨ ∃ D ∈ holes, x ∈ D.rim

theorem peripheral_mem (hx : peripheral x) : x ∈ carpet := by
  rcases hx with h | ⟨D, hd, h⟩
  · exact outer_subset h
  · exact inner_subset hd h

theorem ordinary_inside (hx : x ∈ carpet) (hp : ¬ peripheral x) : x ∈ outer.hole := by
  by_contra h
  apply hp
  left
  rw [← outer.disk_sdiff]
  exact ⟨outer_iff.mpr hx.1, h⟩

theorem ordinary_avoids (hx : x ∈ carpet) (hp : ¬ peripheral x) (hd : D ∈ holes) :
    x ∉ D.disk := by
  rw [carpet_eq] at hx
  intro h
  apply hp
  right
  exact ⟨D, hd, by rw [← D.disk_sdiff]; exact ⟨h, hx.2 _ hd⟩⟩

end TopologyByExample.CarpetHoles
