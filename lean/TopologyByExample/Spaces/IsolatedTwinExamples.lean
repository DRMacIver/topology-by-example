/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IsolatedTwinLocalObstruction
public import TopologyByExample.Spaces.IsolatedTwinMarkers

/-!
# Prescribing the number of isolated pairs

One may retain any prescribed cardinal number of isolated pairs, up to
the continuum. Both ways of treating the discarded upper points keep
the marker subspace and the isolated lower points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedTwins

open Set Topology TwinPatches BernsteinRecursion Cardinal

theorem reserve_size : #(range reserve) = 𝔠 :=
  (mk_range_eq _ reserve_injective).trans cardinal_index

variable {A : Set Code} (ha : A ⊆ range reserve)

theorem before_many : (before ha).ManyIsolated := many_lower (restricted_marked A) ha

theorem after_many : (after ha).ManyIsolated := many_lower Forest.scheduled_marked ha

theorem before_sample : (before ha).LargeSample := lower_markers (restricted_marked A) ha

theorem after_sample : (after ha).LargeSample := lower_markers Forest.scheduled_marked ha

/-- The construction retaining a compact patch at every point. -/
theorem before_exists {κ : Cardinal.{0}} (hκ : κ ≤ 𝔠) :
    ∃ D : Data, #D.extra = κ ∧ D.Selective ∧ D.ManyIsolated ∧ D.LargeSample ∧ IsOpen D.region := by
  obtain ⟨A, ha, he⟩ := le_mk_iff_exists_subset.mp (hκ.trans_eq reserve_size.symm)
  exact ⟨before ha, he, before_selective ha, before_many ha, before_sample ha, before_open ha⟩

/-- Deleting upper points after assembly leaves a noncompact boundary obstruction. -/
theorem after_exists {κ : Cardinal.{0}} (hκ : κ ≤ 𝔠) :
    ∃ D : Data, #D.extra = κ ∧ D.Selective ∧ D.ManyIsolated ∧ D.LargeSample ∧ D.Boundary := by
  obtain ⟨A, ha, he⟩ := le_mk_iff_exists_subset.mp (hκ.trans_eq reserve_size.symm)
  exact ⟨after ha, he, after_selective ha, after_many ha, after_sample ha,
    after_obstruction ha⟩

/-- A countably infinite selection of the reserved codes. -/
def countableSet : Set Code :=
  (le_mk_iff_exists_subset.mp (aleph0_le_continuum.trans_eq reserve_size.symm)).choose

theorem countable_sub : countableSet ⊆ range reserve :=
  (le_mk_iff_exists_subset.mp (aleph0_le_continuum.trans_eq reserve_size.symm)).choose_spec.1

theorem countable_size : #countableSet = ℵ₀ :=
  (le_mk_iff_exists_subset.mp (aleph0_le_continuum.trans_eq reserve_size.symm)).choose_spec.2

theorem first_bound : ℵ₁ ≤ #(range reserve) :=
  (aleph_one_le_iff.mpr aleph0_lt_continuum).trans_eq reserve_size.symm

/-- A selection of the first uncountable size. -/
def firstSet : Set Code := (le_mk_iff_exists_subset.mp first_bound).choose

theorem first_sub : firstSet ⊆ range reserve :=
  (le_mk_iff_exists_subset.mp first_bound).choose_spec.1

theorem first_size : #firstSet = ℵ₁ :=
  (le_mk_iff_exists_subset.mp first_bound).choose_spec.2

theorem full_sub : range reserve ⊆ range reserve := Subset.rfl

end TopologyByExample.IsolatedTwins
