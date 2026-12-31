/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Attachment.Lifts

/-!
# Moving fixed points into an attached disk

In the region where the chosen lift recovers the old map, prescribe the
radius on that ray. A fixed point in the punctured disk requires exact
agreement of directions. Such a direction lies over an old fixed point at
which the terminal radius vanishes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.DiskAttachment.Lifts

variable {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z] {m : ℕ}
  {D : DiskAttachment m Y Z} {f : C(Y, Y)} {R : Set Y} (L : D.Lifts f R)

local notation "V" => Fin m → ℝ
local notation "S" => sphere (0 : V) 1

/-- Directions where coincidence is possible during the inward movement. -/
def rays : Set S :=
  {s | L.depth (D.wall s) = 1 ∧ L.lift (D.wall s) = s}

theorem closed_rays : IsClosed L.rays :=
  (isClosed_eq (L.depth.continuous.comp D.wall.continuous) continuous_const).inter
    (isClosed_eq (L.lift.continuous.comp D.wall.continuous) continuous_id)

theorem fixed_ray {s : S} (hs : s ∈ L.rays) : f (D.wall s) = D.wall s :=
  (L.supported _ (hs.1.trans_ne one_ne_zero)).1.symm.trans (congrArg D.wall hs.2)

theorem full_ray {s : S} (hs : s ∈ L.rays) :
    ∀ᶠ y in 𝓝 (D.wall s), L.depth y = 1 :=
  L.full _ (L.fixed_ray hs) fun h ↦
    one_ne_zero (hs.1.symm.trans (L.off _ h).self_of_nhds)

theorem mem_rays {s : S} (hd : L.depth (D.wall s) ≠ 0)
    (hs : L.lift (D.wall s) = s) : s ∈ L.rays := by
  have h : f (D.wall s) = D.wall s := (L.supported _ hd).1.symm.trans (congrArg D.wall hs)
  have hR : D.wall s ∉ R := fun h ↦ hd (L.off _ h).self_of_nhds
  exact ⟨(L.full _ h hR).self_of_nhds, hs⟩

open Classical in
/-- Enter the attached disk to a specified radius where the lift is valid. -/
def enter (r : ℝ) (y : Y) : Z :=
  if D.wall (L.lift y) = f y then D.disk (r • (L.lift y).val) else D.incl (f y)

theorem enter_eq (r : ℝ) {y : Y} (hy : L.depth y ≠ 0) :
    L.enter r y = D.disk (r • (L.lift y).val) := by
  rw [enter, ite_eq_left (L.supported _ hy).1]

theorem enter_one (y : Y) : L.enter 1 y = D.incl (f y) := by
  unfold enter
  split
  · rename_i h
    rw [one_smul, D.seam, h]
  rfl

theorem continuous_enter [T2Space Y] {T : Type} [TopologicalSpace T]
    {r : T → ℝ} {y : T → Y} (hr : Continuous r) (hy : Continuous y)
    (h : ∀ x, L.depth (y x) = 0 → r x = 1) :
    Continuous fun x ↦ L.enter (r x) (y x) := by
  let A := {x | D.wall (L.lift (y x)) = f (y x)}
  let B := {x | r x = 1}
  have ha : IsClosed A := isClosed_eq (by fun_prop) (by fun_prop)
  have hb : IsClosed B := isClosed_eq hr continuous_const
  have hc : A ∪ B = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : L.depth (y x) = 0
    · exact Or.inr (h x hx)
    exact Or.inl (L.supported _ hx).1
  rw [← continuousOn_univ, ← hc]
  refine ContinuousOn.union_of_isClosed ?_ ?_ ha hb
  · refine (show Continuous fun x ↦ D.disk (r x • (L.lift (y x)).val) from
      by fun_prop).continuousOn.congr fun x hx ↦ ?_
    rw [enter, ite_eq_left (show D.wall (L.lift (y x)) = f (y x) from hx)]
  exact (D.incl.continuous.comp (f.continuous.comp hy)).continuousOn.congr fun x hx ↦
    (congrArg (fun w ↦ L.enter w (y x)) (show r x = 1 from hx)).trans (L.enter_one _)

/-- Move the old map in along the selected rays. -/
def push [T2Space Y] : C(I × Y, Z) :=
  ⟨fun p ↦ L.enter (1 - (p.1 : ℝ) * (L.depth p.2 : ℝ)) p.2,
    L.continuous_enter (by fun_prop) continuous_snd (fun p hp ↦ by
      rw [hp, show ((0 : I) : ℝ) = 0 from rfl, mul_zero, sub_zero])⟩

theorem push_zero [T2Space Y] (y : Y) : L.push (0, y) = D.incl (f y) := by
  change L.enter (1 - (0 : ℝ) * _) y = _
  rw [zero_mul, sub_zero, L.enter_one]

theorem push_one [T2Space Y] (y : Y) : L.push (1, y) =
    L.enter (1 - (L.depth y : ℝ)) y := by
  change L.enter (1 - (1 : ℝ) * _) y = _
  rw [one_mul]

theorem push_off [T2Space Y] (t : I) {y : Y} (hy : L.depth y = 0) :
    L.push (t, y) = D.incl (f y) := by
  change L.enter (1 - (t : ℝ) * (L.depth y : ℝ)) y = _
  rw [hy, show ((0 : I) : ℝ) = 0 from rfl, mul_zero, sub_zero, L.enter_one]

theorem push_fixed [T2Space Y] {y : Y} (hy : L.push (1, y) = D.incl y) : y ∈ R := by
  by_cases h : L.depth y = 0
  · have he : f y = y := D.inj ((L.push_off 1 h).symm.trans hy)
    by_contra hn
    exact one_ne_zero (((L.full _ he hn).self_of_nhds).symm.trans h)
  rw [L.push_one, L.enter_eq _ h] at hy
  apply (D.disk_ne _ y hy).elim
  rw [norm_smul, Real.norm_of_nonneg (sub_nonneg.mpr (L.depth _).property.2),
    mem_sphere_zero_iff_norm.mp (L.lift y).property, mul_one]
  exact sub_lt_self _ (unitInterval.pos_iff_ne_zero.mpr h)

variable [NeZero m]

theorem enter_fixed {x : V} (hx : 0 < ‖x‖) (hx' : ‖x‖ < 1)
    {r : ℝ} (hr : r ∈ I) (hs : L.depth (D.wall (direction x)) = 0 → r = 1)
    (h : L.enter r (D.wall (direction x)) = D.disk x) :
    direction x ∈ L.rays ∧ r = ‖x‖ := by
  have hr' : r < 1 := by
    refine lt_of_le_of_ne hr.2 fun he ↦ ?_
    rw [he, L.enter_one] at h
    exact D.disk_ne hx' _ h.symm
  have hd : L.depth (D.wall (direction x)) ≠ 0 := fun he ↦ hr'.ne (hs he)
  rw [L.enter_eq _ hd] at h
  have hnorm : ‖r • (L.lift (D.wall (direction x))).val‖ = r := by
    rw [norm_smul, Real.norm_of_nonneg hr.1,
      mem_sphere_zero_iff_norm.mp (L.lift _).property, mul_one]
  have he := D.injOn (mem_ball_zero_iff.mpr (hnorm.trans_lt hr'))
    (mem_ball_zero_iff.mpr hx') h
  have hn := hnorm.symm.trans (congrArg norm he)
  refine ⟨L.mem_rays hd ?_, hn⟩
  apply Subtype.ext
  calc
    _ = NormedSpace.normalize (L.lift (D.wall (direction x))).val :=
      (NormedSpace.normalize_eq_self_of_norm_eq_one
        (mem_sphere_zero_iff_norm.mp (L.lift _).property)).symm
    _ = NormedSpace.normalize (r • (L.lift (D.wall (direction x))).val) :=
      (NormedSpace.normalize_smul_of_pos (hn.symm ▸ hx : 0 < r) _).symm
    _ = _ := (congrArg NormedSpace.normalize he).trans
        (direction_val (norm_ne_zero_iff.mp hx.ne')).symm

theorem push_ne [T2Space Y] {x : V} (hx : 0 < ‖x‖) (hx' : ‖x‖ < 1) :
    L.push (1, D.wall (direction x)) ≠ D.disk x := by
  rw [L.push_one]
  intro h
  have hr : 1 - (L.depth (D.wall (direction x)) : ℝ) ∈ I :=
    ⟨sub_nonneg.mpr (L.depth _).property.2, sub_le_self _ (L.depth _).property.1⟩
  obtain ⟨hd, he⟩ := L.enter_fixed hx hx' hr (fun h ↦ by
    rw [h, show ((0 : I) : ℝ) = 0 from rfl, sub_zero]) h
  rw [hd.1, show ((1 : I) : ℝ) = 1 from rfl, sub_self] at he
  exact hx.ne he

end TopologyByExample.FixedPointIndex.DiskAttachment.Lifts
