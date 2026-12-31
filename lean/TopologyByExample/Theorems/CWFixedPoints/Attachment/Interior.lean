/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Attachment.Profiles
public import TopologyByExample.Theorems.CWFixedPoints.Attachment.Sector

/-!
# The working region for the new cell

At the end of the collar motion, the selected open sector maps into
the open cell. All fixed points in the open cell lie in that sector
and form a compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.DiskAttachment.Lifts.Alignment

variable {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z] [T2Space Y]
  {m : ℕ} [NeZero m] {D : DiskAttachment m Y Z} {f : C(Y, Y)} {R : Set Y}
  {L : D.Lifts f R} {H : (ContinuousMap.id Y).HomotopyRel f {y | f y = y}}
  (A : L.Alignment H) (C : Collar)

local notation "V" => Fin m → ℝ
local notation "S" => sphere (0 : V) 1

theorem inward_mem {s : S} (h : A.amount s ≠ 0) (t : I) :
    A.inward (1, t, s) ∈ range D.chart := by
  have hs := A.support s h
  have hd := A.deep _ hs
  have h₀ := sub_nonneg.mpr (A.amount s).property.2
  have h₁ : 1 - (A.amount s : ℝ) < 1 := sub_lt_self _ (unitInterval.pos_iff_ne_zero.mpr h)
  change splice (fun p ↦ A.pull (1, p)) (fun p ↦ A.advance (1, p)) (t, s) ∈ _
  unfold splice
  split
  · change A.pull (1, firstTime t, s) ∈ _
    rw [A.pull_eq hs, A.depth_one]
    exact D.radial_mem _ h₀ h₁
  · change A.advance (1, secondTime t, s) ∈ _
    simp only [advance, A.depth_one, hd, show ((1 : I) : ℝ) = 1 from rfl, mul_one,
      L.enter_eq _ (hd.trans_ne one_ne_zero)]
    exact D.radial_mem _ (mul_nonneg h₀ (sub_nonneg.mpr (secondTime t).property.2))
      ((mul_le_of_le_one_right h₀ (sub_le_self _ (secondTime t).property.1)).trans_lt h₁)

theorem inward_ne {x : V} (hx : 0 < ‖x‖) (hx' : ‖x‖ < 1)
    (h : A.amount (direction x) = 0) (t : I) :
    A.inward (1, t, direction x) ≠ D.disk x := by
  have ha := A.depth_off 1 h
  change splice (fun p ↦ A.pull (1, p)) (fun p ↦ A.advance (1, p)) (t, direction x) ≠ _
  unfold splice
  split
  · change A.pull (1, firstTime t, direction x) ≠ _
    rw [A.pull_off ha]
    exact (D.disk_ne hx' _).symm
  · change A.advance (1, secondTime t, direction x) ≠ _
    rw [A.advance_off ha]
    intro he
    let y := D.wall (direction x)
    have hr : 1 - (secondTime t : ℝ) * (L.depth y : ℝ) ∈ I :=
      ⟨sub_nonneg.mpr (((mul_le_of_le_one_right (secondTime t).property.1
        (L.depth y).property.2)).trans (secondTime t).property.2),
        sub_le_self _ (mul_nonneg (secondTime t).property.1 (L.depth y).property.1)⟩
    obtain ⟨hs, -⟩ := L.enter_fixed hx hx' hr (fun h ↦ by
      rw [show L.depth y = 0 from h, show ((0 : I) : ℝ) = 0 from rfl, mul_zero, sub_zero]) he
    exact one_ne_zero ((A.full _ hs).symm.trans h)

/-- The terminal disk map. -/
def finalMap (x : V) := D.profile C A.amount (fun p ↦ A.inward (1, p)) x

theorem final_mem {x : V} (hx : x ∈ C.sector A.amount) :
    A.finalMap C x ∈ range D.chart := by
  rw [finalMap, profile]
  split
  · rename_i h
    rcases h.eq_or_lt with h | h
    · have ha := hx.2.resolve_left h.not_lt
      rw [C.inner_start _ h.ge]
      exact D.radial_mem _ (sub_nonneg.mpr (A.amount _).property.2)
        (sub_lt_self _ (unitInterval.pos_iff_ne_zero.mpr ha))
    exact D.disk_mem (C.norm_inner_lt A.amount h)
  · rename_i h
    exact A.inward_mem (hx.2.resolve_left (fun he ↦ h he.le)) _

theorem final_fixed {x : V} (hx : ‖x‖ < 1) (he : A.finalMap C x = D.disk x) :
    x ∈ C.sector A.amount := by
  unfold finalMap at he
  have hstop : ‖x‖ < C.stop := by
    by_contra! h
    rw [D.profile_stop C _ _ h] at he
    exact L.push_ne (C.start_pos.trans (C.lt_stop.trans_le h)) hx
      ((A.inward_end _ _).symm.trans he)
  refine ⟨hstop, or_iff_not_imp_left.mpr fun h ↦ ?_⟩
  have hstart := not_lt.mp h
  intro ha
  rw [profile] at he
  split at he
  · rw [C.inner_start _ hstart, ha, show ((0 : I) : ℝ) = 0 from rfl,
      sub_zero, one_smul, D.seam] at he
    exact D.disk_ne hx _ he.symm
  exact A.inward_ne (C.start_pos.trans_le hstart) hx ha _ he

/-- The open working region in the attached space. -/
def region : Set Z := D.disk '' C.sector A.amount

omit [T2Space Y] in
theorem open_region : IsOpen (A.region C) :=
  D.disk_open (C.open_sector A.amount) (C.sector_subset A.amount)

omit [T2Space Y] in
theorem connected_region : IsConnected (A.region C) :=
  (C.connected_sector A.amount).image _ D.disk.continuous.continuousOn

omit [T2Space Y] in
theorem region_subset : A.region C ⊆ range D.chart := by
  rw [D.range_chart]
  exact image_mono (C.sector_subset _)

omit [T2Space Y] in
theorem incl_notMem_region (y : Y) : D.incl y ∉ A.region C := by
  intro h
  have h' := A.region_subset C h
  rw [D.range_chart, D.cover] at h'
  exact h' (mem_range_self y)

variable {g : C(Z, Z)}

theorem maps_region (hg : ∀ x, ‖x‖ ≤ 1 → g (D.disk x) = A.finalMap C x) :
    MapsTo g (A.region C) (range D.chart) := by
  rintro _ ⟨x, hx, rfl⟩
  rw [hg x ((mem_ball_zero_iff.mp (C.sector_subset _ hx)).le)]
  exact A.final_mem C hx

theorem compact_fixed [T2Space Z] (hg : ∀ x, ‖x‖ ≤ 1 → g (D.disk x) = A.finalMap C x) :
    IsCompact {z | z ∈ A.region C ∧ g z = z} := by
  have he : {z | z ∈ A.region C ∧ g z = z} =
      (D.disk '' closedBall 0 C.stop) ∩ {z | g z = z} := by
    ext z
    constructor
    · rintro ⟨⟨x, hx, rfl⟩, h⟩
      exact ⟨⟨x, mem_closedBall_zero_iff.mpr hx.1.le, rfl⟩, h⟩
    rintro ⟨⟨x, hx, rfl⟩, h⟩
    have hl := (mem_closedBall_zero_iff.mp hx).trans_lt C.lt_one
    exact ⟨⟨x, A.final_fixed C hl ((hg x hl.le).symm.trans h), rfl⟩, h⟩
  rw [he]
  exact ((isCompact_closedBall _ _).image D.disk.continuous).inter_right
    (isClosed_eq g.continuous continuous_id)

theorem fixed_outside (hi : ∀ y, g (D.incl y) = L.push (1, y))
    (hg : ∀ x, ‖x‖ ≤ 1 → g (D.disk x) = A.finalMap C x)
    {z : Z} (h : z ∉ A.region C) (he : g z = z) : z ∈ D.incl '' R := by
  rcases D.cases z with ⟨y, rfl⟩ | ⟨x, hx, rfl⟩
  · exact ⟨y, L.push_fixed ((hi y).symm.trans he), rfl⟩
  exact (h ⟨x, A.final_fixed C hx ((hg x hx.le).symm.trans he), rfl⟩).elim

theorem terminal (hg : ∀ x, ‖x‖ ≤ 1 → g (D.disk x) = A.finalMap C x)
    {x : V} (hx : ‖x‖ ≤ 1) (hr : C.stop ≤ ‖x‖) :
    g (D.disk x) = L.push (1, D.wall (direction x)) := by
  rw [hg x hx, finalMap, D.profile_stop C _ _ hr]
  exact A.inward_end _ _

end TopologyByExample.FixedPointIndex.DiskAttachment.Lifts.Alignment
