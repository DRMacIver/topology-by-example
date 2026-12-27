/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Arg
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleMap
public import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Covering.AddCircle
public import Mathlib.Topology.Homotopy.Lifting
public import Mathlib.Topology.TietzeExtension
public import Mathlib.Topology.Ultrafilter
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# Real lifts and barriers in the plane

Use circle coordinates in turns and detect separation by comparing the changes of
argument around two points. The path criterion works even when the boundary of the
open set is highly disconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PlaneFixed

/-! ## Arguments measured in turns

We use additive circle coordinates so that two representatives of a phase differ by an integer.
The principal representative is continuous off the half-turn.
-/

section

open Set Filter Function Topology Complex

/-- Phases measured in turns. -/
abbrev Turn := AddCircle (1 : ℝ)

/-- The quotient map is a covering map. -/
theorem turn_cover : IsCoveringMap ((↑) : ℝ → Turn) :=
  AddCircle.isCoveringMap_coe 1

theorem turn_integer {x : ℝ} : (x : Turn) = 0 ↔ ∃ n : ℤ, (n : ℝ) = x := by
  rw [AddCircle.coe_eq_zero_iff]
  simp [zsmul_eq_mul]

theorem turn_int (n : ℤ) : ((n : ℝ) : Turn) = 0 :=
  turn_integer.mpr ⟨n, rfl⟩

theorem turn_one : ((1 : ℝ) : Turn) = 0 := AddCircle.coe_period 1

/-- Principal turn representative. -/
def principal (x : Turn) : ℝ :=
  (AddCircle.equivIoc 1 (-(1 / 2 : ℝ)) x).val

theorem principal_mem (x : Turn) : -(1 / 2) < principal x ∧ principal x ≤ 1 / 2 := by
  have h := (AddCircle.equivIoc 1 (-(1 / 2 : ℝ)) x).property
  exact ⟨h.1, h.2.trans (by norm_num)⟩

@[simp] theorem principal_coe (x : Turn) : (principal x : Turn) = x :=
  AddCircle.coe_equivIoc

theorem principal_of_mem {x : ℝ} (h : -(1 / 2) < x) (h' : x ≤ 1 / 2) :
    principal x = x := by
  have hm : x ∈ Ioc (-(1 / 2 : ℝ)) (-(1 / 2) + 1) := ⟨h, by linarith⟩
  exact (AddCircle.coe_eq_coe_iff_of_mem_Ioc
    (AddCircle.equivIoc 1 (-(1 / 2 : ℝ)) (x : Turn)).property hm).mp
    (principal_coe _)

@[simp] theorem principal_zero : principal 0 = 0 := by
  simpa using principal_of_mem (x := 0) (by norm_num) (by norm_num)

theorem principal_abs {x : Turn} (hx : x ≠ ((1 / 2 : ℝ) : Turn)) : |principal x| < 1 / 2 := by
  refine abs_lt.mpr ⟨(principal_mem x).1, (principal_mem x).2.lt_of_ne ?_⟩
  intro h
  exact hx ((principal_coe x).symm.trans (congrArg ((↑) : ℝ → Turn) h))

theorem principal_continuousAt {x : Turn} (hx : x ≠ ((1 / 2 : ℝ) : Turn)) :
    ContinuousAt principal x := by
  have e : ((-(1 / 2) : ℝ) : Turn) = ((1 / 2 : ℝ) : Turn) := by
    rw [← AddCircle.coe_add_period (p := (1 : ℝ)) (-(1 / 2 : ℝ))]
    congr 1
    norm_num
  exact continuousAt_subtypeVal.comp (AddCircle.continuousAt_equivIoc 1 _
    (show x ≠ ((-(1 / 2) : ℝ) : Turn) by rwa [e]))

theorem half_ne_zero : ((1 / 2 : ℝ) : Turn) ≠ 0 := by
  intro h
  have := principal_of_mem (x := 1 / 2) (by norm_num) le_rfl
  rw [h, principal_zero] at this
  norm_num at this

theorem principal_continuousAt_zero : ContinuousAt principal 0 :=
  principal_continuousAt half_ne_zero.symm

/-- A real lift of a circle-valued function on a set. -/
def LiftsOn {X : Type*} [TopologicalSpace X] (f : X → Turn) (K : Set X) : Prop :=
  ∃ g : X → ℝ, ContinuousOn g K ∧ ∀ x ∈ K, (g x : Turn) = f x

/-- Lift differences are constant on connected sets. -/
theorem turn_const {X : Type*} [TopologicalSpace X] {s : Set X} (hs : IsPreconnected s)
    {f : X → ℝ} (hf : ContinuousOn f s) (h : ∀ x ∈ s, (f x : Turn) = 0)
    {a b : X} (ha : a ∈ s) (hb : b ∈ s) : f a = f b := by
  let := isPreconnected_iff_preconnectedSpace.mp hs
  exact turn_cover.const_of_comp (continuousOn_iff_continuous_domRestrict.mp hf)
    (fun u v ↦ (h u u.property).trans (h v v.property).symm) ⟨a, ha⟩ ⟨b, hb⟩

theorem turn_sub_const {X : Type*} [TopologicalSpace X] {s : Set X} (hs : IsPreconnected s)
    {f g : X → ℝ} (hf : ContinuousOn f s) (hg : ContinuousOn g s)
    (h : ∀ x ∈ s, (f x : Turn) = (g x : Turn))
    {a b : X} (ha : a ∈ s) (hb : b ∈ s) : f a - g a = f b - g b :=
  turn_const hs (hf.sub hg)
    (fun x hx ↦ by rw [Pi.sub_apply, AddCircle.coe_sub, h x hx, sub_self]) ha hb

theorem exists_turn_lift {X : Type*} [TopologicalSpace X] [SimplyConnectedSpace X]
    [LocallyPathConnectedSpace X] (x : X) {f : X → Turn} (hf : Continuous f) :
    ∃ g : X → ℝ, Continuous g ∧ ∀ t, (g t : Turn) = f t := by
  obtain ⟨g, hg, -⟩ := turn_cover.existsUnique_continuousMap_lifts ⟨f, hf⟩ x
    (principal (f x)) (principal_coe _)
  exact ⟨g, g.continuous, congrFun hg.2⟩

/-- Conversion from radians to turns. -/
def scale : Real.Angle ≃+ Turn :=
  AddCircle.equivAddCircle (2 * Real.pi) 1 Real.two_pi_pos.ne' one_ne_zero

private theorem scale_coe (r : ℝ) : scale r = ((r * (2 * Real.pi)⁻¹ : ℝ) : Turn) := by
  exact (AddCircle.equivAddCircle_apply_mk (2 * Real.pi) (1 : ℝ) Real.two_pi_pos.ne'
    one_ne_zero r).trans (by rw [mul_one])

/-- Direction relative to the positive real axis. -/
def direction (z : ℂ) : Turn :=
  scale (z.arg : Real.Angle)

theorem direction_arg (z : ℂ) : direction z = ((z.arg / (2 * Real.pi) : ℝ) : Turn) := by
  unfold direction
  rw [scale_coe, div_eq_mul_inv]

theorem direction_neg {z : ℂ} (hz : z ≠ 0) :
    direction (-z) = direction z + ((1 / 2 : ℝ) : Turn) := by
  unfold direction
  rw [arg_neg_coe_angle hz, map_add, scale_coe Real.pi]
  congr 2
  field_simp [Real.pi_ne_zero]

theorem direction_div {z w : ℂ} (hz : z ≠ 0) (hw : w ≠ 0) :
    direction (z / w) = direction z - direction w := by
  unfold direction
  rw [arg_div_coe_angle hz hw, map_sub]

theorem direction_continuousAt {z : ℂ} (hz : z ≠ 0) : ContinuousAt direction z :=
  (AddCircle.continuous_equivAddCircle _ (1 : ℝ) Real.two_pi_pos.ne'
    one_ne_zero).continuousAt.comp
    (Complex.continuousAt_arg_coe_angle hz)

theorem principal_direction (z : ℂ) :
    principal (direction z) = z.arg / (2 * Real.pi) := by
  rw [direction_arg]
  exact principal_of_mem ((lt_div_iff₀ Real.two_pi_pos).mpr (by linarith [neg_pi_lt_arg z]))
    ((div_le_iff₀ Real.two_pi_pos).mpr (by linarith [arg_le_pi z]))

end

/-! ## Total angular change along a path

Only endpoint differences of lifts enter the proofs. Subtracting initial values before
lifting the whole homotopy gives continuous dependence on parameters.
-/

section

open Set Filter Function Topology Complex

open Classical in
/-- Choose real representatives of the angles along a path. -/
def angleLift (f : unitInterval → Turn) : unitInterval → ℝ :=
  if h : Continuous f then
    ⇑(turn_cover.liftPath ⟨f, h⟩ (principal (f 0)) (principal_coe _).symm)
  else fun _ ↦ 0

theorem angleLift_continuous {f : unitInterval → Turn} (h : Continuous f) :
    Continuous (angleLift f) := by
  rw [angleLift, dite_eq_left h]
  exact ContinuousMap.continuous _

theorem angleLift_coe {f : unitInterval → Turn} (h : Continuous f) (t : unitInterval) :
    (angleLift f t : Turn) = f t := by
  rw [angleLift, dite_eq_left h]
  exact congrFun (turn_cover.liftPath_lifts ⟨f, h⟩ (principal (f 0)) (principal_coe _).symm) t

/-- Total change in a real lift, independent of its starting value. -/
def increment (f : unitInterval → Turn) : ℝ := angleLift f 1 - angleLift f 0

theorem increment_coe {f : unitInterval → Turn} (hf : Continuous f) :
    (increment f : Turn) = f 1 - f 0 := by
  simp [increment, angleLift_coe hf]

theorem increment_eq {f : unitInterval → Turn} {g : unitInterval → ℝ}
    (hg : Continuous g) (h : ∀ t, (g t : Turn) = f t) :
    increment f = g 1 - g 0 := by
  have hf : Continuous f := (funext h : ((↑) : ℝ → Turn) ∘ g = f) ▸
    (turn_cover.continuous.comp hg)
  have he := turn_sub_const isPreconnected_univ (angleLift_continuous hf).continuousOn
    hg.continuousOn (fun x _ ↦ (angleLift_coe hf x).trans (h x).symm) (mem_univ 1) (mem_univ 0)
  unfold increment
  linear_combination he

theorem increment_sub {f g : unitInterval → Turn} (hf : Continuous f) (hg : Continuous g) :
    increment (fun t ↦ f t - g t) = increment f - increment g := by
  rw [increment_eq ((angleLift_continuous hf).sub (angleLift_continuous hg))
    (fun t ↦ by simp [angleLift_coe hf, angleLift_coe hg])]
  simp only [increment, Pi.sub_apply]
  abel

/-- Angular change is continuous in any family of paths. -/
theorem continuous_increment {X : Type*} [TopologicalSpace X] {f : unitInterval → X → Turn}
    (hf : Continuous (fun p : unitInterval × X ↦ f p.1 p.2)) :
    Continuous (fun x ↦ increment (fun t ↦ f t x)) := by
  let H : C(unitInterval × X, Turn) :=
    ⟨fun p ↦ f p.1 p.2 - f 0 p.2, hf.sub (hf.comp (continuous_const.prodMk continuous_snd))⟩
  have h0 : ∀ x, H (0, x) = ((0 : ℝ) : Turn) := by simp [H]
  let h := turn_cover.liftHomotopy H (ContinuousMap.const _ 0) h0
  have hh (t : unitInterval) : Continuous (fun x ↦ h (t, x)) :=
    h.continuous.comp (continuous_const.prodMk continuous_id)
  refine ((hh 1).sub (hh 0)).congr fun x ↦ ?_
  have he (t : unitInterval) : (h (t, x) : Turn) = f t x - f 0 x :=
    congrFun (turn_cover.liftHomotopy_lifts H (ContinuousMap.const _ 0) h0) (t, x)
  have hc : Continuous (fun t ↦ h (t, x) + principal (f 0 x)) :=
    (h.continuous.comp (continuous_id.prodMk continuous_const)).add continuous_const
  rw [increment_eq hc (fun t ↦ by simp [he])]
  simp

/-- Argument about a specified puncture. -/
def bearing (p x : ℂ) : Turn := direction (x - p)

theorem bearing_at {p x : ℂ} (hne : x ≠ p) : ContinuousAt (bearing p) x :=
  (direction_continuousAt (sub_ne_zero.mpr hne)).comp (f := fun z ↦ z - p)
    (continuousAt_id.sub continuousAt_const)

theorem bearing_in {p x : ℂ} (hne : x ≠ p) : ContinuousAt (fun q ↦ bearing q x) p :=
  (direction_continuousAt (sub_ne_zero.mpr hne)).comp
    (continuousAt_const.sub continuousAt_id)

theorem bearing_flip {p x : ℂ} (hne : x ≠ p) :
    bearing x p = bearing p x + ((1 / 2 : ℝ) : Turn) := by
  unfold bearing
  rw [← neg_sub x p, direction_neg (sub_ne_zero.mpr hne)]

/-- Change of argument along a cut as seen from a point of its complement. -/
def change (a : unitInterval → ℂ) (z : ℂ) : ℝ :=
  increment (fun t ↦ bearing (a t) z)

theorem angle_continuous {a : unitInterval → ℂ} (ha : Continuous a)
    {z : ℂ} (hz : z ∉ range a) : Continuous (fun t ↦ bearing (a t) z) :=
  continuous_iff_continuousAt.mpr fun t ↦
    (bearing_in (show z ≠ a t from fun e ↦ hz ⟨t, e.symm⟩)).comp ha.continuousAt

theorem change_coe {a : unitInterval → ℂ} (ha : Continuous a)
    {z : ℂ} (hz : z ∉ range a) : (change a z : Turn) = bearing (a 1) z - bearing (a 0) z :=
  increment_coe (angle_continuous ha hz)

theorem change_continuousOn {a : unitInterval → ℂ} (ha : Continuous a) :
    ContinuousOn (change a) (range a)ᶜ := by
  rw [continuousOn_iff_continuous_domRestrict]
  apply continuous_increment (f := fun t (z : ↥((range a)ᶜ : Set ℂ)) ↦ bearing (a t) z)
  exact continuous_iff_continuousAt.mpr fun p ↦
    (direction_continuousAt (sub_ne_zero.mpr
      (show p.2.val ≠ a p.1 from fun e ↦ p.2.property ⟨p.1, e.symm⟩))).comp
      (f := fun q : unitInterval × ↥((range a)ᶜ : Set ℂ) ↦ q.2.val - a q.1)
      ((continuous_subtypeVal.comp continuous_snd).sub (ha.comp continuous_fst)).continuousAt

theorem change_continuousAt {a : unitInterval → ℂ} (ha : Continuous a)
    {z : ℂ} (hz : z ∉ range a) : ContinuousAt (change a) z :=
  (change_continuousOn ha).continuousAt ((isCompact_range ha).isClosed.isOpen_compl.mem_nhds hz)

end

/-! ## Acute angular differences

Chords compared from the nearest point of a planar arc stay within a quarter turn.
This permits exact real inequalities on the continuous lifts.
-/

section

open Set Filter Function Topology Complex

/-- A vector of length at most the longer side cannot subtend a right angle. -/
theorem acute {z w : ℂ} (hz : z ≠ 0) (hw : w ≠ 0)
    (h : ‖z - w‖ ≤ ‖z‖ ∨ ‖z - w‖ ≤ ‖w‖) :
    |principal (direction z - direction w)| < 1 / 4 := by
  have hpos : 0 < z.re * w.re + z.im * w.im := by
    have h₁ := sq_norm_sub_sq_re (z - w)
    rw [sub_re, sub_im] at h₁
    rcases h with h | h
    · nlinarith [sq_norm_sub_sq_re z, sq_norm_sub_sq_re w, norm_nonneg (z - w),
        sq_pos_of_pos (norm_pos_iff.mpr hw)]
    · nlinarith [sq_norm_sub_sq_re z, sq_norm_sub_sq_re w, norm_nonneg (z - w),
        sq_pos_of_pos (norm_pos_iff.mpr hz)]
  have he : 0 < (z / w).re := by
    rw [div_re, ← add_div]
    exact div_pos hpos (normSq_pos.mpr hw)
  rw [← direction_div hz hw, principal_direction, abs_div, abs_of_pos Real.two_pi_pos]
  exact (div_lt_iff₀ Real.two_pi_pos).mpr
    (by linarith [abs_arg_lt_pi_div_two_iff.mpr (Or.inl he)])

theorem turn_ne_half {x : Turn} (h : |principal x| < 1 / 4) :
    x ≠ ((1 / 2 : ℝ) : Turn) := by
  rintro rfl
  rw [principal_of_mem (by norm_num) le_rfl] at h
  norm_num at h

theorem principal_continuousOn {X : Type*} [TopologicalSpace X] {f : X → Turn} {s : Set X}
    (h : ∀ x ∈ s, |principal (f x)| < 1 / 4) (hf : ContinuousOn f s) :
    ContinuousOn (fun x ↦ principal (f x)) s :=
  fun x hx ↦ (principal_continuousAt (turn_ne_half (h x hx))).comp_continuousWithinAt (hf x hx)

/-- When a continuous lift stays within a quarter turn modulo one of a reference value and
attains that value, the actual difference stays within a quarter turn. -/
theorem lift_acute {X : Type*} [TopologicalSpace X] {s : Set X} (hs : IsPreconnected s)
    {f : X → ℝ} (hf : ContinuousOn f s) {a b : X} (ha : a ∈ s) (hb : b ∈ s)
    (hh : ∀ x ∈ s, |principal ((f x : Turn) - (f a : Turn))| < 1 / 4) :
    |f b - f a| < 1 / 4 := by
  have hg := principal_continuousOn hh
    ((turn_cover.continuous.comp_continuousOn hf).sub continuousOn_const)
  have h := turn_sub_const hs (hf.sub (continuousOn_const (c := f a))) hg
    (fun x _ ↦ by simp) hb ha
  simp only [Pi.sub_apply, sub_self, principal_zero] at h
  rw [sub_eq_zero.mp h]
  exact hh b hb

/-- On a connected parameter set, a difference which is acute modulo one
has a fixed integer correction. -/
theorem lift_nearest {X : Type*} [TopologicalSpace X] {s : Set X} (hs : IsConnected s)
    {f : X → ℝ} (hf : ContinuousOn f s)
    (hh : ∀ x ∈ s, |principal (f x)| < 1 / 4) :
    ∃ n : ℤ, ∀ x ∈ s, f x = n + principal (f x) := by
  obtain ⟨a, ha⟩ := hs.nonempty
  have hg := principal_continuousOn hh (turn_cover.continuous.comp_continuousOn hf)
  obtain ⟨n, hn⟩ := turn_integer.mp
    (show ((f a - principal (f a) : ℝ) : Turn) = 0 by simp)
  refine ⟨n, fun x hx ↦ ?_⟩
  have h := turn_sub_const hs.isPreconnected hf hg (fun _ _ ↦ (principal_coe _).symm) hx ha
  exact sub_eq_iff_eq_add.mp (h.trans hn.symm)

end

/-! ## Local differences of arguments

Local real representatives are uniquely determined by one limiting value. We record
this in a form convenient for working in a punctured neighborhood.
-/

section

open Set Filter Function Topology Complex unitInterval

theorem turn_eq_of_abs {x y : ℝ} (h : (x : Turn) = (y : Turn)) (hd : |x - y| < 1) :
    x = y := by
  obtain ⟨n, hn⟩ := turn_integer.mp (show ((x - y : ℝ) : Turn) = 0 by simp [h])
  rw [← hn] at hd
  have : |n| < 1 := by exact_mod_cast hd
  rw [abs_lt] at this
  have he : n = 0 := by omega
  rw [he, Int.cast_zero] at hn
  exact sub_eq_zero.mp hn.symm

theorem eventually_turn_eq {X : Type*} {l : Filter X} {f g : X → ℝ} {x : ℝ}
    (hf : Tendsto f l (𝓝 x)) (hg : Tendsto g l (𝓝 x)) :
    ∀ᶠ t in l, (f t : Turn) = (g t : Turn) → f t = g t := by
  have h := ((hf.sub hg).abs.eventually (gt_mem_nhds
    (show |x - x| < 1 from by simp)))
  exact h.mono fun _ ht he ↦ turn_eq_of_abs he ht

/-- Local correction for moving a pair of endpoints in a phase difference. -/
def stepAngle (o p x z : ℂ) : ℝ :=
  principal (bearing p z - bearing p x) - principal (bearing o z - bearing o x)

theorem stepAngle_coe (o p x z : ℂ) :
    (stepAngle o p x z : Turn) =
      (bearing p z - bearing o z) - (bearing p x - bearing o x) := by
  simp only [stepAngle, AddCircle.coe_sub, principal_coe]
  abel

@[simp] theorem stepAngle_self (o p x : ℂ) : stepAngle o p x x = 0 := by simp [stepAngle]

theorem bearing_tendsto {Y : Type*} {l : Filter Y} {x : ℂ} {f : Y → ℂ}
    (hf : Tendsto f l (𝓝 x)) {p : ℂ} (hp : x ≠ p) :
    Tendsto (fun t ↦ bearing p (f t)) l (𝓝 (bearing p x)) :=
  (bearing_at hp).tendsto.comp hf

theorem stepAngle_tendsto {Y : Type*} {l : Filter Y} {x : ℂ}
    {f g : Y → ℂ} (hf : Tendsto f l (𝓝 x)) (hg : Tendsto g l (𝓝 x))
    {o p : ℂ} (ho : x ≠ o) (hp : x ≠ p) :
    Tendsto (fun t ↦ stepAngle o p (f t) (g t)) l (𝓝 0) := by
  have h (q : ℂ) (hq : x ≠ q) :
      Tendsto (fun t ↦ principal (bearing q (g t) - bearing q (f t))) l (𝓝 0) := by
    have hd := (bearing_tendsto hg hq).sub (bearing_tendsto hf hq)
    rw [sub_self] at hd
    simpa [Function.comp_def] using principal_continuousAt_zero.tendsto.comp hd
  simpa only [stepAngle, sub_zero] using (h p hp).sub (h o ho)

theorem stepAngle_continuousAt {o p x : ℂ} (ho : x ≠ o) (hp : x ≠ p) :
    ContinuousAt (stepAngle o p x) x := by
  rw [ContinuousAt, stepAngle_self]
  exact stepAngle_tendsto tendsto_const_nhds tendsto_id ho hp

/-- An arc's change of argument away from its image agrees with its local formula. -/
theorem change_eq_near {a : I → ℂ} (ha : Continuous a) {x : ℂ} (hx : x ∉ range a) :
    ∀ᶠ z in 𝓝 x, change a z = change a x + stepAngle (a 0) (a 1) x z := by
  have hn (t) : x ≠ a t := fun e ↦ hx ⟨t, e.symm⟩
  have h := stepAngle_tendsto tendsto_const_nhds (tendsto_id (α := ℂ)) (hn 0) (hn 1)
  have hg := (tendsto_const_nhds (x := change a x)).add h
  rw [add_zero] at hg
  filter_upwards [eventually_turn_eq (change_continuousAt ha hx).tendsto hg,
    ((isCompact_range ha).isClosed.isOpen_compl.mem_nhds hx)] with z hz hz'
  apply hz
  rw [AddCircle.coe_add, change_coe ha hx, change_coe ha hz', stepAngle_coe]
  abel

end

/-! ## Descent and gluing of real lifts

We will descend functions through compact projections and glue real-valued lifts
along closed subsets where they differ by a constant.
-/

section

open Set Filter Function Topology Complex

section
variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  {K L : Set X}

/-- Descend a continuous function through a compact image. -/
theorem descend [T2Space X] [T2Space Y] [Nonempty Z] (hk : IsCompact K)
    {p : X → Y} (hp : ContinuousOn p K) {f : X → Z} (hf : ContinuousOn f K)
    (he : ∀ x ∈ K, ∀ y ∈ K, p x = p y → f x = f y) :
    ∃ g : Y → Z, ContinuousOn g (p '' K) ∧ ∀ x ∈ K, g (p x) = f x := by
  classical
  have hex (y) : ∃ z, ∀ x ∈ K, p x = y → z = f x := by
    by_cases h : y ∈ p '' K
    · obtain ⟨x, hx, rfl⟩ := h
      exact ⟨f x, fun a ha e ↦ he x hx a ha e.symm⟩
    exact ⟨Classical.arbitrary Z, fun x hx e ↦ (h ⟨x, hx, e⟩).elim⟩
  choose g hg using hex
  have eq (x) (hx : x ∈ K) : g (p x) = f x := hg (p x) x hx rfl
  refine ⟨g, ?_, eq⟩
  intro y hy
  apply tendsto_nhds.mpr
  intro U hu hy'
  have h' : IsCompact (K ∩ f ⁻¹' Uᶜ) := hk.of_isClosed_subset
    (hf.preimage_isClosed_of_isClosed hk.isClosed hu.isClosed_compl) inter_subset_left
  have ho := (h'.image_of_continuousOn (hp.mono inter_subset_left)).isClosed.isOpen_compl
  have hny : y ∈ (p '' (K ∩ f ⁻¹' Uᶜ))ᶜ := by
    rintro ⟨x, hx, rfl⟩
    rw [eq x hx.1] at hy'
    exact hx.2 hy'
  filter_upwards [mem_nhdsWithin_of_mem_nhds (ho.mem_nhds hny), self_mem_nhdsWithin] with z hz hz'
  obtain ⟨x, hx, rfl⟩ := hz'
  rw [mem_preimage, eq x hx]
  exact Classical.byContradiction fun hn ↦ hz ⟨x, ⟨hx, hn⟩, rfl⟩

/-- Glue continuous functions on two closed sets. -/
theorem glue (hk : IsClosed K) (hl : IsClosed L) {f g : X → Y}
    (hf : ContinuousOn f K) (hg : ContinuousOn g L) (he : EqOn f g (K ∩ L)) :
    ∃ h : X → Y, ContinuousOn h (K ∪ L) ∧ EqOn h f K ∧ EqOn h g L := by
  classical
  let h := K.piecewise f g
  have hk' : EqOn h f K := fun _ hx ↦ piecewise_eq_of_mem _ _ _ hx
  have hl' : EqOn h g L := by
    intro x hx
    by_cases h' : x ∈ K
    · exact (hk' h').trans (he ⟨h', hx⟩)
    exact piecewise_eq_of_notMem _ _ _ h'
  exact ⟨h, (hf.congr hk').union_of_isClosed (hg.congr hl') hk hl, hk', hl'⟩

end

namespace LiftsOn

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {K L : Set X}
  {f g : X → Turn}

theorem mono (h : LiftsOn f K) (hs : L ⊆ K) : LiftsOn f L := by
  obtain ⟨u, hu, he⟩ := h
  exact ⟨u, hu.mono hs, fun x hx ↦ he x (hs hx)⟩

theorem congr (h : LiftsOn f K) (he : EqOn f g K) : LiftsOn g K := by
  obtain ⟨u, hu, he'⟩ := h
  exact ⟨u, hu, fun x hx ↦ (he' x hx).trans (he hx)⟩

theorem add (h : LiftsOn f K) (h' : LiftsOn g K) : LiftsOn (fun x ↦ f x + g x) K := by
  obtain ⟨u, hu, he⟩ := h
  obtain ⟨v, hv, he'⟩ := h'
  exact ⟨_, hu.add hv, fun x hx ↦ by simp [he x hx, he' x hx]⟩

theorem sub (h : LiftsOn f K) (h' : LiftsOn g K) : LiftsOn (fun x ↦ f x - g x) K := by
  obtain ⟨u, hu, he⟩ := h
  obtain ⟨v, hv, he'⟩ := h'
  exact ⟨_, hu.sub hv, fun x hx ↦ by simp [he x hx, he' x hx]⟩

theorem zsmul (n : ℤ) (h : LiftsOn f K) : LiftsOn (fun x ↦ n • f x) K := by
  obtain ⟨u, hu, he⟩ := h
  exact ⟨fun x ↦ n • u x, hu.const_smul n,
    fun x hx ↦ by rw [AddCircle.coe_zsmul, he x hx]⟩

theorem comp {s : Set Y} {p : Y → X} (h : LiftsOn f K) (hp : ContinuousOn p s)
    (hm : MapsTo p s K) : LiftsOn (fun x ↦ f (p x)) s := by
  obtain ⟨u, hu, he⟩ := h
  exact ⟨_, hu.comp hp hm, fun x hx ↦ he _ (hm hx)⟩

theorem continuousOn (h : LiftsOn f K) : ContinuousOn f K := by
  obtain ⟨u, hu, he⟩ := h
  exact (turn_cover.continuous.comp_continuousOn hu).congr fun x hx ↦ (he x hx).symm

/-- At most one common point is enough to normalize the two lifts. -/
theorem union (hk : IsClosed K) (hl : IsClosed L) (hs : IsPreconnected (K ∩ L))
    (h : LiftsOn f K) (h' : LiftsOn f L) : LiftsOn f (K ∪ L) := by
  obtain ⟨u, hu, he⟩ := h
  obtain ⟨v, hv, he'⟩ := h'
  obtain ⟨d, hd, hde⟩ : ∃ d : ℝ, (d : Turn) = 0 ∧ ∀ x ∈ K ∩ L, u x - v x = d := by
    by_cases hn : (K ∩ L).Nonempty
    · obtain ⟨x, hx⟩ := hn
      exact ⟨u x - v x, by simp [he x hx.1, he' x hx.2],
        fun y hy ↦ turn_sub_const hs (hu.mono inter_subset_left) (hv.mono inter_subset_right)
          (fun z hz ↦ (he z hz.1).trans (he' z hz.2).symm) hy hx⟩
    exact ⟨0, AddCircle.coe_zero 1, fun _ hx ↦ (hn ⟨_, hx⟩).elim⟩
  obtain ⟨w, hw, ew, ew'⟩ := glue hk hl hu
    ((continuousOn_const (c := d)).add hv)
    (fun x hx ↦ sub_eq_iff_eq_add.mp (hde x hx))
  refine ⟨w, hw, fun x hx ↦ ?_⟩
  rcases hx with h | h
  · exact (congrArg ((↑) : ℝ → Turn) (ew h)).trans (he x h)
  rw [ew' h, Pi.add_apply, AddCircle.coe_add, hd, zero_add, he' x h]

end LiftsOn

end

/-! ## Real lifts on closed subsets of an interval

Local lifts can be normalized on consecutive pieces of a partition, since each
successive pair meets in at most one point.
-/

section

open Set Filter Function Topology Complex unitInterval

/-- Around each point a continuous circle map on a closed subset has a lift. -/
theorem local_lift {X : Type*} [TopologicalSpace X] {K : Set X} (hk : IsClosed K)
    {f : X → Turn} (hf : ContinuousOn f K) (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ LiftsOn f (K ∩ U) := by
  by_cases hx : x ∈ K
  · have h := ((hf x hx).sub (continuousWithinAt_const (b := f x))).tendsto
    rw [Pi.sub_apply, sub_self] at h
    obtain ⟨U, ho, hx', hu⟩ :=
      mem_nhdsWithin.mp (h.eventually (eventually_ne_nhds half_ne_zero.symm))
    have he : ContinuousOn (fun y ↦ principal (f y - f x)) (K ∩ U) := by
      intro y hy
      have hh : f y - f x ≠ ((1 / 2 : ℝ) : Turn) := hu ⟨hy.2, hy.1⟩
      exact (principal_continuousAt hh).comp_continuousWithinAt
        (f := fun z ↦ f z - f x) (((hf y hy.1).mono inter_subset_left).sub
          continuousWithinAt_const)
    exact ⟨U, ho, hx', _, he.add (continuousOn_const (c := principal (f x))),
      fun _ _ ↦ by simp⟩
  exact ⟨Kᶜ, hk.isOpen_compl, hx, fun _ ↦ 0, continuousOn_const,
    fun _ h ↦ (h.2 h.1).elim⟩

/-- Every circle map on a closed subset of the unit interval lifts. -/
theorem lift_interval {K : Set I} (hk : IsClosed K) {f : I → Turn}
    (hf : ContinuousOn f K) : LiftsOn f K := by
  choose U ho hx hl using local_lift hk hf
  obtain ⟨t, h0, ht, ⟨n, hn⟩, hs⟩ :=
    exists_monotone_Icc_subset_open_cover_unitInterval ho (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  have h (m : ℕ) : LiftsOn f (K ∩ Iic (t m)) := by
    induction m with
    | zero =>
      refine (hl 0).mono fun x h ↦ ⟨h.1, ?_⟩
      have he : x = 0 := le_antisymm (h0 ▸ (show x ≤ t 0 from h.2)) x.property.1
      rw [he]
      exact hx _
    | succ m ih =>
      obtain ⟨i, hi⟩ := hs m
      have he : K ∩ Iic (t (m + 1)) =
          K ∩ Iic (t m) ∪ K ∩ Icc (t m) (t (m + 1)) := by
        rw [← inter_union_distrib_left, Iic_union_Icc_eq_Iic (ht (Nat.le_succ m))]
      rw [he]
      refine ih.union (hk.inter isClosed_Iic) (hk.inter isClosed_Icc) ?_
        ((hl i).mono (inter_subset_inter_right K hi))
      apply Set.Subsingleton.isPreconnected
      intro x hx' y hy'
      apply Subtype.ext
      exact (le_antisymm hx'.1.2 hx'.2.2.1).trans (le_antisymm hy'.1.2 hy'.2.2.1).symm
  exact (h n).mono fun x hx' ↦ ⟨hx', by rw [hn n le_rfl]; exact x.property.2⟩

/-- The same conclusion on a closed subset of a simple arc. -/
theorem lift_subarc {X : Type*} [TopologicalSpace X] [T2Space X]
    {a : I → X} (ha : Continuous a) (hi : Injective a)
    {K : Set X} (hk : IsClosed K) (hs : K ⊆ range a) {f : X → Turn}
    (hf : ContinuousOn f K) : LiftsOn f K := by
  obtain ⟨g, hg, he⟩ := lift_interval (hk.preimage ha)
    (hf.comp ha.continuousOn (mapsTo_preimage _ _))
  obtain ⟨u, hu, eu⟩ := descend (hk.preimage ha).isCompact ha.continuousOn hg
    (fun _ _ _ _ e ↦ congrArg g (hi e))
  refine ⟨u, hu.mono ?_, ?_⟩
  · rw [image_preimage_eq_of_subset hs]
  · intro x hx
    obtain ⟨t, rfl⟩ := hs hx
    rw [eu t hx]
    exact he t hx

end

/-! ## Limits of lifted graphs

For an arbitrary family of coordinates it is convenient to work along a single
ultrafilter of observation points.
-/

section

open Set Filter Topology

/-- Membership in a graph closure expressed with a common ultrafilter. -/
theorem mem_graph_closure {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} {s : Set X} {x : X} {y : Y} :
    (x, y) ∈ closure ((fun t ↦ (t, f t)) '' s) ↔
      ∃ U : Ultrafilter X, s ∈ U ∧ ↑U ≤ 𝓝 x ∧ Tendsto f U (𝓝 y) := by
  let g (z : X) := (z, f z)
  have he : (x, y) ∈ closure (g '' s) ↔ MapClusterPt (x, y) (𝓟 s) g := by
    rw [MapClusterPt, map_principal, mem_closure_iff_clusterPt]
  rw [he, mapClusterPt_iff_ultrafilter]
  constructor
  · rintro ⟨U, hU, h⟩
    have ht : Tendsto id (↑U : Filter X) (𝓝 x) := (continuous_fst.tendsto (x, y)).comp h
    exact ⟨U, le_principal_iff.mp hU, tendsto_id'.mp ht, (continuous_snd.tendsto (x, y)).comp h⟩
  rintro ⟨U, hU, hx, hy⟩
  have ht : Tendsto id (↑U : Filter X) (𝓝 x) := tendsto_id'.mpr hx
  exact ⟨U, le_principal_iff.mpr hU, ht.prodMk_nhds hy⟩

end

/-! ## Winding at the frontier of a separating open set

A real lift of a difference of arguments on a separating frontier would extend one
of the two angular functions into the bounded side. This contradicts winding on a
large circle.
-/

section

open Set Filter Function Topology Complex

/-- Extend real functions off closed subsets. -/
theorem extend_real {X : Type*} [TopologicalSpace X] [NormalSpace X]
    {s : Set X} (hs : IsClosed s) {f : X → ℝ} (hf : ContinuousOn f s) :
    ∃ g : X → ℝ, Continuous g ∧ EqOn g f s := by
  let F : C(s, ℝ) := ⟨s.domRestrict f, continuousOn_iff_continuous_domRestrict.mp hf⟩
  obtain ⟨g, hg⟩ := F.exists_extension hs.isClosedEmbedding_subtypeVal
  exact ⟨g, g.continuous, fun x hx ↦ DFunLike.congr_fun hg ⟨x, hx⟩⟩

theorem bearing_circleMap (p : ℂ) {r : ℝ} (hr : 0 < r) (θ : ℝ) :
    bearing p (circleMap p r θ) = ((θ / (2 * Real.pi) : ℝ) : Turn) := by
  unfold bearing direction
  rw [circleMap_sub_center, circleMap_zero, Complex.exp_mul_I]
  have e := arg_mul_cos_add_sin_mul_I_coe_angle hr (θ : Real.Angle)
  rw [Real.Angle.cos_coe, Real.Angle.sin_coe] at e
  rw [← Complex.ofReal_cos, ← Complex.ofReal_sin, e]
  exact (AddCircle.equivAddCircle_apply_mk (2 * Real.pi) (1 : ℝ) Real.two_pi_pos.ne'
    one_ne_zero θ).trans (by rw [mul_one, div_eq_mul_inv])

theorem plane_lift {f : ℂ → Turn} (hf : Continuous f) :
    ∃ g : ℂ → ℝ, Continuous g ∧ ∀ z, (g z : Turn) = f z := by
  let H : C(unitInterval × ℂ, Turn) :=
    ⟨fun q ↦ f (q.1.val • q.2), hf.comp
      ((continuous_subtypeVal.comp continuous_fst).smul continuous_snd)⟩
  have h : ∀ x, H (0, x) = (principal (f 0) : Turn) := by simp [H]
  let F := turn_cover.liftHomotopy H (.const ℂ (principal (f 0))) h
  refine ⟨fun x ↦ F (1, x), F.continuous.comp (continuous_const.prodMk continuous_id), ?_⟩
  intro x
  have e := congrFun (turn_cover.liftHomotopy_lifts H (.const ℂ (principal (f 0))) h) (1, x)
  simpa [F, H] using e

/-- Outside a bounded set the argument cannot coincide with any map on the whole plane. -/
theorem not_extend_bearing (p : ℂ) {U : Set ℂ} (hu : Bornology.IsBounded U)
    {f : ℂ → Turn} (hf : Continuous f) (he : EqOn f (bearing p) Uᶜ) : False := by
  obtain ⟨g, hg, hg'⟩ := plane_lift hf
  obtain ⟨r, hr, hsub⟩ := hu.subset_ball_lt 0 p
  have hc : Continuous (circleMap p r) := by unfold circleMap; fun_prop
  have h (θ : ℝ) : (g (circleMap p r θ) : Turn) = ((θ / (2 * Real.pi) : ℝ) : Turn) := by
    rw [hg', he (show circleMap p r θ ∈ Uᶜ from
      fun h ↦ circleMap_notMem_ball p r θ (hsub h)), bearing_circleMap p hr]
  have he' := turn_sub_const isPreconnected_univ (hg.comp hc).continuousOn
    (continuous_id.div_const (2 * Real.pi)).continuousOn (fun θ _ ↦ h θ) (mem_univ 0)
    (mem_univ (2 * Real.pi))
  have hp : circleMap p r (2 * Real.pi) = circleMap p r 0 := by
    simpa using periodic_circleMap p r 0
  simp [hp, Real.pi_ne_zero] at he'
  linarith

/-- The two bearings on the frontier differ by a map which does not lift. -/
theorem barrier {p q : ℂ} {U : Set ℂ} (hU : IsOpen U) (hb : Bornology.IsBounded U)
    (hp : p ∈ U) (hq : q ∉ closure U) :
    ¬ LiftsOn (fun z ↦ bearing p z - bearing q z) (frontier U) := by
  classical
  rintro ⟨g, hg, he⟩
  obtain ⟨f, hf, hfg⟩ := extend_real isClosed_frontier hg
  have hc : ContinuousOn (fun x ↦ (f x : Turn) + bearing q x) (closure U) :=
    (turn_cover.continuous.comp hf).continuousOn.add (fun x hx ↦
      (bearing_at (show x ≠ q from fun e ↦ hq (e ▸ hx))).continuousWithinAt)
  have hd : ContinuousOn (bearing p) (closure Uᶜ) := by
    rw [hU.isClosed_compl.closure_eq]
    exact fun x hx ↦ (bearing_at (show x ≠ p from fun e ↦ hx (e ▸ hp))).continuousWithinAt
  have eq (x) (hx : x ∈ frontier U) : (f x : Turn) + bearing q x = bearing p x := by
    rw [hfg hx, he x hx, sub_add_cancel]
  exact not_extend_bearing p hb (continuous_piecewise eq hc hd)
    (fun _ hx ↦ piecewise_eq_of_notMem _ _ _ hx)

end

/-! ## Connecting points by an argument test

If the difference of two arguments has a lift outside a bounded open set, the
punctures lie in the same path component whenever both are inside.
-/

section

open Set Filter Function Topology Complex unitInterval

/-- A barrier criterion for joining points within a bounded open set. -/
theorem joined_of_lift {p q : ℂ} {U : Set ℂ} (hU : IsOpen U) (hb : Bornology.IsBounded U)
    (hp : p ∈ U) (hq : q ∈ U)
    (h : LiftsOn (fun x ↦ bearing p x - bearing q x) Uᶜ) : JoinedIn U p q := by
  by_contra hn
  let V := pathComponentIn U p
  have ho : IsOpen V := hU.pathComponentIn p
  have hv : p ∈ V := JoinedIn.refl hp
  have out (x : ℂ) (hx : x ∈ U) (h' : x ∈ closure V) : x ∈ V := by
    have hx' : x ∈ pathComponentIn U x := JoinedIn.refl hx
    obtain ⟨y, hy, hz⟩ := mem_closure_iff.mp h' _ (hU.pathComponentIn x) hx'
    exact (show JoinedIn U p y from hz).trans (show JoinedIn U x y from hy).symm
  have hs : frontier V ⊆ Uᶜ := by
    rw [frontier, ho.interior_eq]
    exact fun x hx hxu ↦ hx.2 (out x hxu hx.1)
  obtain ⟨f, hf, he⟩ := h
  exact barrier ho (hb.subset (fun _ h' ↦ (show JoinedIn U p _ from h').target_mem)) hv
    (show q ∉ closure V from fun hq' ↦ hn (out q hq hq'))
    ⟨f, hf.mono hs, fun _ hx ↦ he _ (hs hx)⟩

end

end TopologyByExample.PlaneFixed
