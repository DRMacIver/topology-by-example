/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapCut
import Mathlib.Tactic

/-!
# Restriction of the three fixed tests to the common axis

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GapProduct

open Set Filter Topology TopologicalSpace
open scoped unitInterval

/-- Preferred signs on the pulse, extended with constant germs at faces. -/
def fixed (k : Fin 3) := (face_bit k).choose

/-- The preferred bits have the correct germs. -/
theorem fixed_fits : Fits id fixed := fun k ↦ (face_bit k).choose_spec.1

/-- Cochain on the word cylinder. -/
def volume := pulse id fixed

/-- Pure degree three. -/
theorem volume_degree : N 4 (germ volume) = germ volume := by
  refine congrArg germ (show part 4 volume = volume from ?_)
  funext l
  match l with
  | [] | [_] | [_,_] | [_,_,_] | [_,_,_,_] | _ :: _ :: _ :: _ :: _ :: _ =>
    simp [volume,part,pulse,cube,mul,cut,vtx]

/-- Closed on the cylinder. -/
theorem volume_closed : D (germ volume) = 0 := pulse_closed continuous_id fixed_fits

variable {X : Type} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- The cochain vanishes on maps missing the domain. -/
theorem pulse_out {f : X → Z × I} (h : ∀ x, f x ∉ disk) (q : Fin 3 → X → F) :
    pulse f q = 0 := by
  funext l
  cases l <;> simp [pulse,mul,mask,h]

/-- Its two horizontal restrictions vanish. -/
theorem volume_end (i : Bool) : P (time (endAt i)) (germ volume) = 0 := by
  rw [P_germ,volume,back_pulse,
    pulse_out (f := id ∘ atT (endAt i)) (fun x ↦ disk_end i x),map_zero]

/-- The central cube in the axis cylinder has standard coordinates. -/
def centre (u : Box × I) : Fin 3 → ℝ :=
  ![(u.1.1 : ℝ) - 1/2, (u.1.2 : ℝ) - 1/2, 4 * ((u.2 : ℝ) - 1/2)]

private def repAxis (u : Box × I) : Params := (fun b ↦ cond b (0,0) u.1,u.2)

private theorem rep_axis (u : Box × I) : project (repAxis u) = cyl axis u := rfl

private theorem centre_eq (u : Box × I) : loc false (repAxis u) = centre u := by
  have he : weight (0,0) = 0 := by norm_num [weight]
  simp [centre,loc,repAxis,he]

private theorem live_axis (u : Box × I) :
    cyl axis u ∈ disk ↔ ∀ k, |centre u k| ≤ 1/4 := by
  rw [← rep_axis,disk,in_pick,← centre_eq]
  constructor
  · rintro ⟨i,hi,-⟩
    cases i
    · exact hi
    · have he : weight (0,0) = 1 := live_one hi
      norm_num [weight] at he
  · exact fun h ↦ ⟨false,h,trivial⟩

/-- The collapsed boundary has no live letters, at any time. -/
theorem outside_star (t : I) : (j star,t) ∉ disk := by
  intro h
  have he := (live_axis ((0,0),t)).mp h 0
  norm_num [centre] at he

/-- Standard thresholds for the three axis coordinates. -/
def thresholds (k : Fin 3) (u : Box × I) := bit (centre u k)

private theorem quiet_axis (k : Fin 3) (u : Box × I) (h : centre u k ≠ 0) :
    Quiet (thresholds k) u := by
  have hc : Continuous fun v ↦ centre v k := by fin_cases k <;> dsimp [centre] <;> fun_prop
  rcases lt_or_gt_of_ne h with e|e
  · exact ⟨0,Eventually.mono ((isOpen_lt hc continuous_const).mem_nhds e)
      (fun _ he ↦ ite_eq_left (le_of_lt he))⟩
  · exact ⟨1,Eventually.mono ((isOpen_lt continuous_const hc).mem_nhds e)
      (fun _ he ↦ ite_eq_right (not_le.mpr he))⟩

private theorem on_cube (x : Box × I) (hx : cyl axis x ∈ disk) (k : Fin 3) :
    fixed k (cyl axis x) = thresholds k x := by
  have hl : repAxis x ∈ live false := by
    intro i
    rw [centre_eq]
    exact (live_axis x).mp hx i
  rw [← rep_axis, fixed,(face_bit k).choose_spec.2 _ _ hl,centre_eq]
  rfl

/-- The restricted cocycle is exactly the usual product of three bit differences. -/
theorem volume_axis : P (cc ca) (germ volume) = germ (cube thresholds) := by
  rw [P_germ,volume,back_pulse]
  apply agree.mpr
  intro x
  by_cases h : cyl axis x ∈ interior disk
  · filter_upwards [eventually_smallSets_subset.mpr
      ((cc ca).continuousAt (mem_interior_iff_mem_nhds.mp h))] with U hu w hw
    have e (k) (u : Box × I) (ha : u ∈ w) := on_cube u (hu (hw _ ha)) k
    match w with
    | [a,b,c,d] =>
      have ha : cyl axis a ∈ disk := hu (hw _ (by simp))
      simp [pulse,cube,mul,mask,ha,cut,vtx,e]
    | [] | [_] | [_,_] | [_,_,_] | _ :: _ :: _ :: _ :: _ :: _ =>
      simp [pulse,cube,mul,cut,vtx]
  have hq : ∃ k, centre x k ≠ 0 := by
    by_contra! he
    have ho (i : Fin 3) : ∀ᶠ u in 𝓝 x, |centre u i| < 1/4 := by
      have hc : Continuous fun u ↦ centre u i := by fin_cases i <;> dsimp [centre] <;> fun_prop
      exact (isOpen_lt hc.abs continuous_const).mem_nhds (by simp [he])
    have hb : cyl axis x ∈ disk := (live_axis x).mpr fun i ↦ (ho i).self_of_nhds.le
    obtain ⟨k,b,hb⟩ := boundary hb h
    rw [← rep_axis] at hb
    obtain ⟨i,hi,ha⟩ := in_pick.mp hb
    cases i
    · rw [centre_eq,he] at ha
      cases b <;> norm_num [bound] at ha
    · have he' : weight (0,0) = 1 := live_one hi
      norm_num [weight] at he'
  obtain ⟨k,hk⟩ := hq
  have hzero := cube_zero (q := thresholds) (quiet_axis k x hk)
  by_cases hx : cyl axis x ∈ disk
  · obtain ⟨m,b,hb⟩ := boundary hx h
    have hq' : Quiet (fixed m ∘ cyl axis) x :=
      Quiet.pre (cc ca) ⟨_,fixed_fits m b _ hb⟩
    filter_upwards [hzero,cube_zero (q := fun i ↦ fixed i ∘ cyl axis) (i := m) hq']
      with U hu hv w hw
    exact ((hv.mul _) w hw).trans (hu w hw).symm
  · filter_upwards [hzero,eventually_smallSets_subset.mpr
      ((cc ca).continuousAt (disk_closed.isOpen_compl.mem_nhds hx))] with U hu hv w hw
    rw [hu _ hw]
    cases w with
    | nil => rfl
    | cons a w =>
      have e : cyl axis a ∉ disk := hv (hw _ (by simp))
      simp [pulse,mul,mask,e]

end TopologyByExample.OpenProblems.Resolved.GapProduct
