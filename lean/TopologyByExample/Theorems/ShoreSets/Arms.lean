/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShoreSets.Bouquet
public import TopologyByExample.Theorems.ShoreSets.Quotient
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.ArcConnectedness

/-!
# The Cantor family of folded intervals

Distinct arms share exactly their root. The two marked levels give disjoint
closed subsets, with each mark represented by exactly one parameter per arm.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ShoreSets

/-- The common root of the intervals. -/
def root : Space := point (fun _ ↦ false) 0

/-- All left endpoints represent the root. -/
@[simp] theorem point_zero (s : Index) : point s 0 = root :=
  (point_eq_iff (by norm_num [Parameter]) (by norm_num [Parameter])).mpr (Or.inl ⟨rfl, rfl⟩)

/-- A single arm of the space. -/
def arm (s : Index) : Set Space := point s '' Parameter

/-- Each arm parameterization is continuous. -/
theorem continuous_arm (s : Index) : Continuous (point s) :=
  continuous_point.comp (continuous_const.prodMk continuous_id)

/-- A marked level lies in the parameter interval. -/
theorem level_mem (b : Bool) : level b ∈ Parameter :=
  ⟨by linarith [(level_bounds b).1], by linarith [(level_bounds b).2]⟩

/-- The root is contained in every arm. -/
theorem root_mem (s : Index) : root ∈ arm s :=
  ⟨0, by norm_num [Parameter], point_zero s⟩

/-- The union of the arms with indices in `U` is the image of a parameter product. -/
theorem sector_eq (U : Set Index) :
    sector arm U = (fun p : Index × ℝ ↦ point p.1 p.2) '' (U ×ˢ Parameter) := by
  ext x
  constructor
  · rintro ⟨s, hs, t, ht, rfl⟩
    exact ⟨(s, t), ⟨hs, ht⟩, rfl⟩
  · rintro ⟨⟨s, t⟩, ⟨hs, ht⟩, rfl⟩
    exact ⟨s, hs, t, ht, rfl⟩

/-- The arms form a bouquet with the required closed unions. -/
theorem bouquet : Bouquet arm root where
  cover x := by
    obtain ⟨s, t, ht, rfl⟩ := exists_point x
    exact ⟨s, t, ht, rfl⟩
  root := root_mem
  common := by
    rintro _ s t ⟨u, hu, rfl⟩ ⟨v, hv, he⟩ hst
    have hz := ((point_eq_iff hv hu).mp he).resolve_right (fun h ↦ hst h.1.symm)
    rw [hz.2, point_zero]
  closed := by
    intro U hu
    rw [sector_eq]
    exact ((hu.isCompact.prod isCompact_Icc).image continuous_point).isClosed

/-- Every point can be reached by a path from the common root. -/
theorem joined_root (x : Space) : Joined root x := by
  obtain ⟨s, t, -, rfl⟩ := exists_point x
  simpa only [point_zero] using
    (PathConnectedSpace.joined (0 : ℝ) t).map (continuous_arm s)

instance : PathConnectedSpace Space :=
  ⟨⟨root⟩, fun x y ↦ (joined_root x).symm.trans (joined_root y)⟩

/-- The quotient is arcwise connected since paths in a Hausdorff space contain arcs. -/
theorem arcConnected : ArcConnectedSpace Space := by
  have : InjectivelyPathConnectedSpace Space :=
    injectivelyPathConnectedSpace_of_t2_pathPreconnected
  exact ArcConnectedSpace.of_injectivelyPathConnectedSpace

/-- The compact set of marked points at one of the two heights. -/
def marks (b : Bool) : Set Space := range (fun s ↦ point s (level b))

/-- The marked sets are closed. -/
theorem isClosed_marks (b : Bool) : IsClosed (marks b) :=
  (isCompact_range (continuous_point.comp (continuous_id.prodMk continuous_const))).isClosed

/-- The only point paired with a marked parameter is itself. -/
theorem Reflected.mark {s : Index} {t : ℝ} {b : Bool}
    (h : Reflected s t (level b)) : t = level b := by
  obtain ⟨a, he, hd⟩ := h
  have hb := abs_le.mp hd.1
  cases a <;> cases b <;> norm_num [level] at he hb ⊢ <;> linarith

/-- The marked levels have no other representatives. -/
theorem point_mem_marks_iff {s : Index} {t : ℝ} (ht : t ∈ Parameter) (b : Bool) :
    point s t ∈ marks b ↔ t = level b := by
  constructor
  · rintro ⟨u, hu⟩
    rcases (point_eq_iff ht (level_mem b)).mp hu.symm with h | h
    · linarith [(level_bounds b).1, h.2]
    · exact h.2.elim id Reflected.mark
  · rintro rfl
    exact ⟨s, rfl⟩

/-- The two marked sets are disjoint. -/
theorem disjoint_marks : Disjoint (marks false) (marks true) := by
  apply Set.disjoint_left.mpr
  rintro _ ⟨s, rfl⟩ ht
  have := (point_mem_marks_iff (level_mem false) true).mp ht
  norm_num [level] at this

instance : Nontrivial Space :=
  ⟨point (fun _ ↦ false) (level false), point (fun _ ↦ true) (level true),
    fun h ↦ Set.disjoint_left.mp disjoint_marks ⟨_, rfl⟩ ⟨_, h.symm⟩⟩

end TopologyByExample.ShoreSets
