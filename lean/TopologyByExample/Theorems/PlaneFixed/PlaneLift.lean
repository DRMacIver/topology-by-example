/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import TopologyByExample.Theorems.PlaneFixed.Arguments
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-!
# Lifting circle maps on compact plane sets

Filling one disk at a time reduces the lifting problem for every circle map to
arguments about a dense family of punctures in the complement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PlaneFixed

/-! ## Planar representatives of turns

We extend circle-valued maps to complex-valued maps, and parametrize the circle
around a puncture by one-turn coordinates.
-/

section

open Set Filter Function Topology Complex

/-- Unit vector in a prescribed direction. -/
def ray (t : Turn) : ℂ := t.toCircle

theorem ray_continuous : Continuous ray :=
  continuous_subtypeVal.comp AddCircle.continuous_toCircle

@[simp] theorem ray_norm (t : Turn) : ‖ray t‖ = 1 := Circle.norm_coe _

theorem ray_coe (x : ℝ) :
    ray x = exp (↑(2 * Real.pi * x) * Complex.I) := by
  rw [ray, AddCircle.toCircle_apply_mk, Circle.coe_exp, div_one]

/-- The point with a given polar coordinate. -/
def orbit (p : ℂ) (r : ℝ) (t : Turn) : ℂ := p + r * ray t

theorem orbit_continuous (p : ℂ) (r : ℝ) : Continuous (orbit p r) :=
  continuous_const.add (continuous_const.mul ray_continuous)

theorem orbit_mem (p : ℂ) {r : ℝ} (hr : 0 < r) (t : Turn) :
    orbit p r t ∈ Metric.sphere p r := by
  rw [Metric.mem_sphere, dist_eq_norm, orbit, add_sub_cancel_left, norm_mul, ray_norm,
    mul_one, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hr]

theorem bearing_orbit (p : ℂ) {r : ℝ} (hr : 0 < r) (t : Turn) :
    bearing p (orbit p r t) = t := by
  obtain ⟨x, rfl⟩ := (show ∃ x : ℝ, (x : Turn) = t from ⟨principal t, principal_coe _⟩)
  rw [orbit, ray_coe]
  have h := bearing_circleMap p hr (2 * Real.pi * x)
  rw [mul_div_cancel_left₀ x Real.two_pi_pos.ne'] at h
  exact h

theorem orbit_bearing {p z : ℂ} {r : ℝ} (hz : z ∈ Metric.sphere p r) :
    orbit p r (bearing p z) = z := by
  rw [Metric.mem_sphere, dist_eq_norm] at hz
  rw [orbit, bearing, direction_arg, ray_coe, mul_div_cancel₀ _ Real.two_pi_pos.ne',
    ← hz, Complex.norm_mul_exp_arg_mul_I, add_sub_cancel]

/-- A circle-valued map on a closed set extends to a complex-valued map. -/
theorem extend_ray {X : Type*} [TopologicalSpace X] [NormalSpace X]
    {s : Set X} (hs : IsClosed s) {f : X → Turn} (hf : ContinuousOn f s) :
    ∃ g : X → ℂ, Continuous g ∧ ∀ x ∈ s, g x = ray (f x) := by
  have hc := ray_continuous.comp_continuousOn hf
  obtain ⟨u, hu, he⟩ := extend_real hs (continuous_re.comp_continuousOn hc)
  obtain ⟨v, hv, h'⟩ := extend_real hs (continuous_im.comp_continuousOn hc)
  refine ⟨fun x ↦ (u x : ℂ) + v x * Complex.I,
    (continuous_ofReal.comp hu).add ((continuous_ofReal.comp hv).mul continuous_const), ?_⟩
  intro x hx
  dsimp only
  rw [he hx, h' hx]
  exact Complex.re_add_im _

@[simp] theorem direction_ray (t : Turn) : direction (ray t) = t := by
  simpa [orbit, bearing] using bearing_orbit 0 zero_lt_one t

end

/-! ## Correcting one winding number

A circle map defined on a closed subset of a circumference lifts after subtraction
of an integral multiple of the argument about its centre.
-/

section

open Set Filter Function Topology Complex unitInterval

/-- Angular parameter on a full turn. -/
def turnAt (t : I) : Turn := (t.val : Turn)

theorem turnAt_continuous : Continuous turnAt :=
  turn_cover.continuous.comp continuous_subtypeVal

theorem turnAt_surjective : Surjective turnAt := by
  intro t
  have h : t ∈ ((↑) : ℝ → Turn) '' Icc 0 1 := by
    simpa using (show t ∈ ((↑) : ℝ → Turn) '' Icc 0 (0 + 1) from by
      rw [AddCircle.coe_image_Icc_eq]; exact mem_univ _)
  obtain ⟨x, hx, rfl⟩ := h
  exact ⟨⟨x, hx⟩, rfl⟩

theorem turnAt_cases {s t : I} (h : turnAt s = turnAt t) :
    s = t ∨ (s = 0 ∧ t = 1) ∨ (s = 1 ∧ t = 0) := by
  by_cases he : |s.val - t.val| < 1
  · exact .inl (Subtype.ext (turn_eq_of_abs h he))
  rw [abs_lt, not_and_or] at he
  have h₀ : (0 : I).val = 0 := rfl
  have h₁ : (1 : I).val = 1 := rfl
  right
  rcases he with he | he
  · left
    constructor <;> apply Subtype.ext <;> linarith [s.property.1, t.property.2]
  · right
    constructor <;> apply Subtype.ext <;> linarith [s.property.2, t.property.1]

theorem integer_correction {K : Set I} {g : I → ℝ}
    (h : ∀ x ∈ K, ∀ y ∈ K, turnAt x = turnAt y → (g x : Turn) = (g y : Turn)) :
    ∃ n : ℤ, ∀ x ∈ K, ∀ y ∈ K, turnAt x = turnAt y →
      g x - n * x.val = g y - n * y.val := by
  have hn : ∃ n : ℤ, (0 : I) ∈ K → (1 : I) ∈ K → (n : ℝ) = g 1 - g 0 := by
    by_cases h' : (0 : I) ∈ K ∧ (1 : I) ∈ K
    · have e : turnAt 1 = turnAt 0 := by simp [turnAt, turn_one]
      obtain ⟨n, hn⟩ := turn_integer.mp (show ((g 1 - g 0 : ℝ) : Turn) = 0 by
        simp [h _ h'.2 _ h'.1 e])
      exact ⟨n, fun _ _ ↦ hn⟩
    exact ⟨0, fun h₀ h₁ ↦ (h' ⟨h₀, h₁⟩).elim⟩
  obtain ⟨n, hn⟩ := hn
  refine ⟨n, fun x hx y hy he ↦ ?_⟩
  rcases turnAt_cases he with rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rfl
  · simp [hn hx hy]
  · simp [hn hy hx]

theorem correct_sphere {p : ℂ} {r : ℝ} (hr : 0 < r) {K : Set ℂ} (hk : IsClosed K)
    (hs : K ⊆ Metric.sphere p r) {f : ℂ → Turn} (hf : ContinuousOn f K) :
    ∃ n : ℤ, LiftsOn (fun z ↦ f z - n • bearing p z) K := by
  let a (t : I) := orbit p r (turnAt t)
  have ha : Continuous a := (orbit_continuous _ _).comp turnAt_continuous
  have hka : K ⊆ range a := by
    intro z hz
    obtain ⟨t, ht⟩ := turnAt_surjective (bearing p z)
    exact ⟨t, by rw [show a t = orbit p r (turnAt t) from rfl, ht, orbit_bearing (hs hz)]⟩
  obtain ⟨g, hg, he⟩ := lift_interval (hk.preimage ha)
    (hf.comp ha.continuousOn (mapsTo_preimage _ _))
  obtain ⟨n, hn⟩ := integer_correction (g := g) (K := a ⁻¹' K) (fun x hx y hy h ↦ by
    rw [he x hx, he y hy, Function.comp_apply, Function.comp_apply]
    exact congrArg f (congrArg (orbit p r) h))
  have hca : ContinuousOn (fun t ↦ g t - n * t.val) (a ⁻¹' K) :=
    hg.sub (continuous_const.mul continuous_subtypeVal).continuousOn
  obtain ⟨u, hu, eu⟩ := descend (hk.preimage ha).isCompact ha.continuousOn hca
    (fun x hx y hy e ↦ hn x hx y hy (by
      simpa only [a, bearing_orbit _ hr] using congrArg (bearing p) e))
  rw [image_preimage_eq_of_subset hka] at hu
  refine ⟨n, u, hu, fun z hz ↦ ?_⟩
  obtain ⟨t, rfl⟩ := hka hz
  dsimp only
  rw [eu t hz, AddCircle.coe_sub, he t hz, ← zsmul_eq_mul, AddCircle.coe_zsmul,
    show bearing p (a t) = turnAt t from bearing_orbit p hr _]
  rfl

end

/-! ## Filling the complement of a compact plane set

Suppose all arguments around punctures lift after pullback. Extend a map over a
closed disk away from the compact set after correcting its winding number on
the part of the circumference already covered.
-/

section

open Set Filter Function Topology Complex

open Metric

variable {Y : Type*} [TopologicalSpace Y] {L : Set Y} {π : Y → ℂ}
    {f : ℂ → Turn} {K S : Set ℂ}

/-- The map has been extended to S, allowing summands that lift after pullback. -/
def Filled (K : Set ℂ) (π : Y → ℂ) (L : Set Y) (f : ℂ → Turn) (S : Set ℂ) : Prop :=
  IsClosed S ∧ K ⊆ S ∧
    ∃ g : ℂ → Turn, ContinuousOn g S ∧ LiftsOn (fun t ↦ f (π t) - g (π t)) L

theorem Filled.attach (h : Filled K π L f S) (hπ : MapsTo π L K)
    {p : ℂ} {r : ℝ} (hr : 0 < r) (hd : ball p r ⊆ Kᶜ)
    (hp : LiftsOn (fun t ↦ bearing p (π t)) L) :
    Filled K π L f (S ∪ closedBall p r) := by
  obtain ⟨hs, hk, g, hg, he⟩ := h
  let D := S \ ball p r
  have hc : IsClosed D := hs.sdiff isOpen_ball
  have hdc := hc.inter (isClosed_closedBall (x := p) (ε := r))
  have hh : D ∩ closedBall p r ⊆ sphere p r := by
    rw [← closedBall_sdiff_ball]
    exact fun _ hx ↦ ⟨hx.2, hx.1.2⟩
  obtain ⟨n, w, hw, hew⟩ := correct_sphere hr hdc hh
    (hg.mono (inter_subset_left.trans sdiff_subset))
  obtain ⟨u, hu, heu⟩ := extend_real hdc hw
  let G (x : ℂ) := g x - n • bearing p x
  have hb : ContinuousOn (bearing p) D := fun x hx ↦
    (bearing_at (show x ≠ p from fun e ↦ hx.2 (e ▸ mem_ball_self hr))).continuousWithinAt
  have hG : ContinuousOn G D := (hg.mono sdiff_subset).sub (hb.const_smul n)
  obtain ⟨v, hv, hev, -⟩ := glue hc isClosed_closedBall hG
    (turn_cover.continuous.comp hu).continuousOn (fun x hx ↦ by
      change G x = (u x : Turn)
      rw [heu hx, hew x hx])
  have hs' : S ∪ closedBall p r ⊆ D ∪ closedBall p r := by
    rintro x (hx | hx)
    · by_cases h : x ∈ ball p r
      · exact .inr (ball_subset_closedBall h)
      exact .inl ⟨hx, h⟩
    exact .inr hx
  refine ⟨hs.union isClosed_closedBall, hk.trans subset_union_left, v, hv.mono hs', ?_⟩
  apply (he.add (hp.zsmul n)).congr
  intro t ht
  have ht' : π t ∈ D := ⟨hk (hπ ht), fun hx ↦ hd hx (hπ ht)⟩
  dsimp only
  rw [hev ht']
  unfold G
  abel

theorem Filled.finish (h : Filled K π L f S) (hs : univ ⊆ S) (hπ : ContinuousOn π L) :
    LiftsOn (fun t ↦ f (π t)) L := by
  obtain ⟨-, -, g, hg, he⟩ := h
  obtain ⟨u, hu, heu⟩ := plane_lift (continuousOn_univ.mp (hg.mono hs))
  have hu' : LiftsOn (fun t ↦ g (π t)) L :=
    ⟨_, hu.comp_continuousOn hπ, fun t _ ↦ heu _⟩
  exact (he.add hu').congr (fun _ _ ↦ sub_add_cancel _ _)

theorem start_filling (hk : IsCompact K) (hf : ContinuousOn f K) (π : Y → ℂ) (L : Set Y)
    (hπ : MapsTo π L K) :
    ∃ S, Filled K π L f S ∧ IsCompact (interior S)ᶜ ∧ K ⊆ interior S := by
  obtain ⟨r, hr⟩ := hk.isBounded.subset_ball 0
  have h₀ : IsClosed (ball (0 : ℂ) r)ᶜ := isOpen_ball.isClosed_compl
  obtain ⟨g, hg, he, -⟩ := glue hk.isClosed h₀ hf (continuousOn_const (c := (0 : Turn)))
    (fun _ hx ↦ (hx.2 (hr hx.1)).elim)
  obtain ⟨u, hu, heu⟩ := extend_ray (hk.isClosed.union h₀) hg
  let S := {x | (1 : ℝ) / 2 ≤ ‖u x‖}
  have hs : K ∪ (ball (0 : ℂ) r)ᶜ ⊆ interior S := by
    intro x hx
    apply mem_interior_iff_mem_nhds.mpr
    exact hu.norm.continuousAt (le_mem_nhds (by rw [heu x hx, ray_norm]; norm_num))
  have hku := subset_union_left.trans hs
  have hks := hku.trans interior_subset
  have hc : IsCompact (interior S)ᶜ := by
    apply (isCompact_closedBall (0 : ℂ) r).of_isClosed_subset isOpen_interior.isClosed_compl
    exact fun _ hx ↦ ball_subset_closedBall
      (Classical.byContradiction fun hn ↦ hx (hs (.inr hn)))
  refine ⟨S, ⟨isClosed_le continuous_const hu.norm, hks, direction ∘ u, ?_,
    fun _ ↦ 0, continuousOn_const, ?_⟩, hc, hku⟩
  · intro x hx
    have h : (1 : ℝ) / 2 ≤ ‖u x‖ := hx
    exact ((direction_continuousAt (norm_pos_iff.mp (lt_of_lt_of_le (by norm_num) h))).comp
      hu.continuousAt).continuousWithinAt
  · intro t ht
    simp [heu _ (.inl (hπ ht)), he (hπ ht)]

end

/-! ## A lifting criterion for compact plane sets

A continuous map of a compact plane set into the circle lifts after pullback once
all exterior arguments lift. It is enough to take one point per complementary
domain.
-/

section

open Set Filter Function Topology Complex unitInterval

open Metric

variable {Y : Type*} [TopologicalSpace Y] {L : Set Y} {π : Y → ℂ}
    {f : ℂ → Turn} {K X : Set ℂ}

/-- Fill the remaining compact gap by finitely many disks. -/
theorem planar_lift (hk : IsCompact K) (hf : ContinuousOn f K) (hπ : ContinuousOn π L)
    (hm : MapsTo π L K)
    (hp : ∀ p ∉ K, LiftsOn (fun t ↦ bearing p (π t)) L) :
    LiftsOn (fun t ↦ f (π t)) L := by
  classical
  obtain ⟨S, hs, hc, hi⟩ := start_filling hk hf π L hm
  let A := (interior S)ᶜ
  have hh (a : A) : ∃ r > 0, ball a.val r ⊆ Kᶜ :=
    Metric.isOpen_iff.mp hk.isClosed.isOpen_compl a.val (fun h ↦ a.property (hi h))
  choose r hr hsub using hh
  obtain ⟨s, hcov⟩ := hc.elim_finite_subcover (fun a : A ↦ ball a.val (r a))
    (fun _ ↦ isOpen_ball) (fun x hx ↦
      mem_iUnion.mpr ⟨⟨x, hx⟩, mem_ball_self (hr _)⟩)
  have h (t : Finset A) :
      Filled K π L f (S ∪ ⋃ a ∈ t, closedBall a.val (r a)) := by
    induction t using Finset.induction_on with
    | empty => simpa using hs
    | @insert a t _ ih =>
      rw [Finset.set_biUnion_insert, union_left_comm, union_comm]
      exact ih.attach hm (hr a) (hsub a) (hp _ (fun h ↦ a.property (hi h)))
  apply (h s).finish _ hπ
  intro x _
  by_cases hx : x ∈ interior S
  · exact .inl (interior_subset hx)
  obtain ⟨a, ha⟩ := mem_iUnion.mp (hcov hx)
  obtain ⟨hat, hxa⟩ := mem_iUnion.mp ha
  exact .inr (mem_biUnion hat (ball_subset_closedBall hxa))

/-- Moving a puncture through the complement changes its argument by a liftable map. -/
theorem shift_bearing {p q : ℂ} (h : JoinedIn Kᶜ p q) :
    LiftsOn (fun t ↦ bearing q t - bearing p t) K := by
  obtain ⟨a, ha⟩ := h
  refine ⟨change a, (change_continuousOn a.continuous).mono ?_, ?_⟩
  · rintro _ hx ⟨t, rfl⟩
    exact ha t hx
  · intro t ht
    have hn : t ∉ range a := by rintro ⟨x, rfl⟩; exact ha x ht
    rw [change_coe a.continuous hn, a.source, a.target]

theorem move_lift (hπ : ContinuousOn π L) (hm : MapsTo π L K)
    {p q : ℂ} (hp : LiftsOn (fun t ↦ bearing p (π t)) L) (h : JoinedIn Kᶜ p q) :
    LiftsOn (fun t ↦ bearing q (π t)) L :=
  (((shift_bearing h).comp hπ hm).add hp).congr (fun _ _ ↦ sub_add_cancel _ _)

/-- A fixed ambient compactum of empty interior suffices for all its compact subsets. -/
theorem planar_lift_of_dense (hX : Dense Xᶜ) (hk : IsCompact K) (hf : ContinuousOn f K)
    (hπ : ContinuousOn π L) (hm : MapsTo π L K)
    (hp : ∀ p ∉ X, LiftsOn (fun t ↦ bearing p (π t)) L) :
    LiftsOn (fun t ↦ f (π t)) L := by
  apply planar_lift hk hf hπ hm
  intro q hq
  obtain ⟨r, hr, hs⟩ := Metric.isOpen_iff.mp hk.isClosed.isOpen_compl q hq
  obtain ⟨p, hpb, hpx⟩ := hX.inter_open_nonempty _ isOpen_ball
    ⟨q, mem_ball_self hr⟩
  apply move_lift hπ hm (hp p hpx)
  have hc := (convex_ball q r).isPathConnected ⟨p, hpb⟩
  exact (hc.joinedIn _ hpb _ (mem_ball_self hr)).mono hs

end

end TopologyByExample.PlaneFixed
