/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneFixed.Arguments
import Mathlib.Tactic.Linarith

/-!
# The two banks of a plane arc

The change of argument along a simple arc has exactly two limiting values at each
interior point. They differ by one turn. Ordered secants control the oscillation
and the barrier criterion rules out a unique limit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PlaneFixed

/-! ## Continuous directions of ordered secants

Contracting every ordered pair of parameters towards the endpoints supplies a single
continuous argument on the upper parameter triangle.
-/

section

open Set Filter Function Topology Complex unitInterval

/-- A real argument for forward chords of a simple curve. -/
structure Secants (a : I → ℂ) where
  /-- Values are used only for increasing pairs. -/
  val : I → I → ℝ
  /-- Dependence on the two endpoints. -/
  cont : ContinuousOn (fun q : I × I ↦ val q.1 q.2) {q | q.1 < q.2}
  /-- Reduction modulo a turn gives the direction of the secant. -/
  angle : ∀ {s t}, s < t → (val s t : Turn) = direction (a t - a s)

variable {a : I → ℂ}

/-- Lifting the homotopy from the chord joining the endpoints. -/
theorem exists_secants (ha : Continuous a) (hi : Injective a) : Nonempty (Secants a) := by
  classical
  let P := {q : I × I // q.1 < q.2}
  let l (x : I × P) := x.1 * x.2.val.1
  let r (x : I × P) := σ (x.1 * σ x.2.val.2)
  have lt (x : I × P) : l x < r x := by
    have h : x.2.val.2 ≤ r x := by
      simpa only [symm_symm] using
        (strictAnti_symm.antitone (mul_le_right (x := x.1) (y := σ x.2.val.2)))
    exact (mul_le_right.trans_lt x.2.property).trans_le h
  have hl : Continuous l := continuous_fst.mul
    (continuous_fst.comp (continuous_subtypeVal.comp continuous_snd))
  have hr : Continuous r := continuous_symm.comp <| continuous_fst.mul <|
    continuous_symm.comp (continuous_snd.comp (continuous_subtypeVal.comp continuous_snd))
  let H : C(I × P, Turn) := ⟨fun x ↦ direction (a (r x) - a (l x)), by
    apply continuous_iff_continuousAt.mpr
    intro x
    exact (direction_continuousAt (sub_ne_zero.mpr (hi.ne (lt x).ne'))).comp
      (f := fun y ↦ a (r y) - a (l y)) ((ha.comp hr).sub (ha.comp hl)).continuousAt⟩
  let b := principal (direction (a 1 - a 0))
  have h0 : ∀ q : P, H (0, q) = (b : Turn) := by simp [H, l, r, b]
  let F := turn_cover.liftHomotopy H (.const P b) h0
  let v (s t : I) : ℝ := if h : s < t then F (1, ⟨(s, t), h⟩) else 0
  have eq (q : P) : v q.val.1 q.val.2 = F (1, q) := by
    unfold v
    rw [dite_eq_left q.property]
  refine ⟨v, ?_, ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    exact (F.continuous.comp (continuous_const.prodMk continuous_id)).congr fun q ↦ (eq q).symm
  · intro s t h
    rw [eq (⟨(s, t), h⟩ : P)]
    have e := congrFun (turn_cover.liftHomotopy_lifts H (.const P b) h0)
      (1, (⟨(s, t), h⟩ : P))
    simpa [F, H, l, r] using e

namespace Secants

variable (F : Secants a)

theorem left (t : I) : ContinuousOn (fun s ↦ F.val s t) (Iio t) :=
  F.cont.comp (continuous_id.prodMk continuous_const).continuousOn (fun _ h ↦ h)

theorem right (s : I) : ContinuousOn (F.val s) (Ioi s) :=
  F.cont.comp (continuous_const.prodMk continuous_id).continuousOn (fun _ h ↦ h)

/-- The lower of the two limiting arguments at an interior parameter. -/
def lower (s : I) : ℝ := F.val s 1 - F.val 0 s - 1 / 2

theorem lower_continuousAt {s : I} (hs : s ∈ Ioo (0 : I) 1) :
    ContinuousAt F.lower s :=
  ((F.left 1 |>.continuousAt (Iio_mem_nhds hs.2)).sub
    (F.right 0 |>.continuousAt (Ioi_mem_nhds hs.1))).sub continuousAt_const

theorem lower_coe (hi : Injective a) {s : I} (hs : s ∈ Ioo (0 : I) 1) :
    (F.lower s : Turn) = direction (a s - a 1) - direction (a s - a 0) := by
  have h : ((1 / 2 : ℝ) : Turn) + ((1 / 2 : ℝ) : Turn) = 0 := by
    rw [← AddCircle.coe_add, show (1 / 2 + 1 / 2 : ℝ) = 1 by norm_num, turn_one]
  rw [lower, AddCircle.coe_sub, AddCircle.coe_sub, F.angle hs.2, F.angle hs.1,
    ← neg_sub (a 1) (a s), direction_neg (sub_ne_zero.mpr (hi.ne hs.2.ne'))]
  rw [sub_eq_add_neg, ← eq_neg_of_add_eq_zero_right h]
  abel

end Secants

end

/-! ## Comparing first chords on the two sides of a point

At first hits of a small circle centred on the curve, the two lifted secants differ
by less than a half-turn, even for a curve with no tangent.
-/

section

open Set Filter Function Topology Complex unitInterval

variable {a : I → ℂ}

/-- First hits to the left and right of an interior minimum. -/
theorem both_hits {d : I → ℝ} (hd : Continuous d) {s : I} {ρ : ℝ}
    (hs : d s < ρ) (h₀ : ρ ≤ d 0) (h₁ : ρ ≤ d 1) :
    ∃ u v, u < s ∧ s < v ∧ d u = ρ ∧ d v = ρ ∧
      (∀ t ∈ Icc u s, d t ≤ ρ) ∧ ∀ t ∈ Icc s v, d t ≤ ρ := by
  let A := {t | d t = ρ}
  have hc : IsClosed A := isClosed_eq hd continuous_const
  obtain ⟨p, hp, he⟩ := intermediate_value_Icc' (show (0 : I) ≤ s from s.property.1)
    hd.continuousOn ⟨hs.le, h₀⟩
  obtain ⟨q, hq, hf⟩ := intermediate_value_Icc (show s ≤ (1 : I) from s.property.2)
    hd.continuousOn ⟨hs.le, h₁⟩
  obtain ⟨u, ⟨hu, hu'⟩, hmax⟩ :=
    (hc.inter (isClosed_Iic (a := s))).isCompact.exists_isGreatest ⟨p, he, hp.2⟩
  obtain ⟨v, ⟨hv, hv'⟩, hmin⟩ :=
    (hc.inter (isClosed_Ici (a := s))).isCompact.exists_isLeast ⟨q, hf, hq.1⟩
  have huρ : d u = ρ := hu
  have hvρ : d v = ρ := hv
  refine ⟨u, v, lt_of_le_of_ne hu' (fun e ↦ hs.ne (e ▸ huρ)),
    lt_of_le_of_ne hv' (fun e ↦ hs.ne (e ▸ hvρ)), huρ, hvρ, ?_, ?_⟩
  · intro t ht
    by_contra! h
    obtain ⟨r, hr, her⟩ := intermediate_value_Icc' ht.2 hd.continuousOn ⟨hs.le, h.le⟩
    have e := le_antisymm (hr.1.trans (hmax (a := r) ⟨her, hr.2⟩)) ht.1
    exact h.ne (huρ.symm.trans (congrArg d e.symm))
  · intro t ht
    by_contra! h
    obtain ⟨r, hr, her⟩ := intermediate_value_Icc ht.1 hd.continuousOn ⟨hs.le, h.le⟩
    have e := le_antisymm ((hmin (a := r) ⟨her, hr.1⟩).trans hr.2) ht.2
    exact h.ne (hvρ.symm.trans (congrArg d e))

theorem Secants.hits (F : Secants a) (hi : Injective a) {u s v : I} {ρ : ℝ}
    (hu : u < s) (hv : s < v) (heu : ‖a u - a s‖ = ρ) (hev : ‖a v - a s‖ = ρ)
    (hlu : ∀ t ∈ Icc u s, ‖a t - a s‖ ≤ ρ)
    (hlv : ∀ t ∈ Icc s v, ‖a t - a s‖ ≤ ρ) :
    |F.val u s - F.val s v| < 1 / 2 := by
  have h₁ : |F.val u v - F.val s v| < 1 / 4 := by
    refine lift_acute isPreconnected_Icc ((F.left v).mono (fun _ h ↦ h.2.trans_lt hv))
      (right_mem_Icc.mpr hu.le) (left_mem_Icc.mpr hu.le) ?_
    intro t ht
    have h := ht.2.trans_lt hv
    rw [F.angle h, F.angle hv]
    apply acute (sub_ne_zero.mpr (hi.ne h.ne')) (sub_ne_zero.mpr (hi.ne hv.ne'))
    right
    rw [sub_sub_sub_cancel_left, norm_sub_rev, hev]
    exact hlu t ht
  have h₂ : |F.val u v - F.val u s| < 1 / 4 := by
    refine lift_acute isPreconnected_Icc ((F.right u).mono (fun _ h ↦ hu.trans_le h.1))
      (left_mem_Icc.mpr hv.le) (right_mem_Icc.mpr hv.le) ?_
    intro t ht
    have h := hu.trans_le ht.1
    rw [F.angle h, F.angle hu]
    apply acute (sub_ne_zero.mpr (hi.ne h.ne')) (sub_ne_zero.mpr (hi.ne hu.ne'))
    right
    rw [sub_sub_sub_cancel_right, norm_sub_rev (a s), heu]
    exact hlv t ht
  rw [abs_lt] at h₁ h₂ ⊢
  constructor <;> linarith

/-- The lifted angle from a point outside the curve changes by less than a
quarter turn over a subarc contained in the corresponding nearest-point disk. -/
theorem angleLift_inside (ha : Continuous a) {z : ℂ} (hz : z ∉ range a)
    {J : Set I} (hc : IsPreconnected J) {s t : I} (hs : s ∈ J) (ht : t ∈ J)
    (hJ : ∀ r ∈ J, ‖a r - a s‖ ≤ ‖z - a s‖) :
    |angleLift (fun p ↦ bearing (a p) z) t - angleLift (fun p ↦ bearing (a p) z) s| <
      1 / 4 := by
  have hn (r : I) : z - a r ≠ 0 := sub_ne_zero.mpr fun e ↦ hz ⟨r, e.symm⟩
  have hf := angle_continuous ha hz
  refine lift_acute hc (angleLift_continuous hf).continuousOn hs ht ?_
  intro r hr
  rw [angleLift_coe hf, angleLift_coe hf]
  apply acute (hn r) (hn s)
  right
  rw [sub_sub_sub_cancel_left, norm_sub_rev]
  exact hJ r hr

end

/-! ## The two possible sides of a simple curve

At a nearest point compare the angular lift to the secants on either side. First-hit
chords determine the two possible integer offsets without a smoothness assumption.
-/

section

open Set Filter Function Topology Complex unitInterval

variable {a : I → ℂ}

/-- The error of an endpoint angle when viewed from a nearby point. -/
def err (p x z : ℂ) := principal (bearing p z - bearing p x)

theorem err_acute {z x p : ℂ} (hz : z ≠ p) (hx : x ≠ p) (h : ‖z - x‖ ≤ ‖z - p‖) :
    |err p x z| < 1 / 4 := by
  apply acute (sub_ne_zero.mpr hz) (sub_ne_zero.mpr hx)
  left
  rwa [sub_sub_sub_cancel_right]

theorem corrected_secant (ha : Continuous a) (hi : Injective a)
    {z : ℂ} (hz : z ∉ range a) {s : I} (hmin : ∀ t, ‖z - a s‖ ≤ ‖z - a t‖)
    {J : Set I} (hj : IsConnected J) (hjs : s ∉ J) {f : I → ℝ}
    (hf : ContinuousOn f J) (hf' : ∀ t ∈ J, (f t : Turn) = direction (a s - a t)) :
    ∃ n : ℤ, ∀ t ∈ J,
      angleLift (fun p ↦ bearing (a p) z) t - f t = n + err (a t) (a s) z := by
  have hc := angle_continuous ha hz
  let G := angleLift (fun p ↦ bearing (a p) z)
  have eg (t) (ht : t ∈ J) :
      principal ((G t - f t : ℝ) : Turn) = err (a t) (a s) z := by
    rw [AddCircle.coe_sub, hf' t ht, angleLift_coe hc]
    rfl
  obtain ⟨k, hk⟩ := lift_nearest hj ((angleLift_continuous hc).continuousOn.sub hf)
    (fun t ht ↦ by
      rw [Pi.sub_apply, eg t ht]
      exact err_acute (fun e ↦ hz ⟨t, e.symm⟩) (hi.ne (fun e ↦ hjs (e ▸ ht))) (hmin t))
  refine ⟨k, fun t ht ↦ ?_⟩
  rw [← eg t ht]
  exact hk t ht

theorem Secants.change_nearest (F : Secants a) (ha : Continuous a) (hi : Injective a)
    {z : ℂ} (hz : z ∉ range a) {s : I} (hmin : ∀ t, ‖z - a s‖ ≤ ‖z - a t‖)
    (h₀ : ‖z - a s‖ ≤ ‖a 0 - a s‖) (h₁ : ‖z - a s‖ ≤ ‖a 1 - a s‖) :
    change a z - err (a 1) (a s) z + err (a 0) (a s) z - F.lower s ∈ ({0, 1} : Set ℝ) := by
  have hn (r : I) : z ≠ a r := fun e ↦ hz ⟨r, e.symm⟩
  have hp : ‖a s - a s‖ < ‖z - a s‖ := by
    rw [sub_self, norm_zero]
    exact norm_pos_iff.mpr (sub_ne_zero.mpr (hn s))
  obtain ⟨u, v, hu, hv, heu, hev, hlu, hlv⟩ :=
    both_hits (ha.sub continuous_const).norm hp h₀ h₁
  have hs₀ := (show (0 : I) ≤ u from u.property.1).trans_lt hu
  have hs₁ := hv.trans_le (show v ≤ (1 : I) from v.property.2)
  obtain ⟨k, hk⟩ := corrected_secant ha hi hz hmin (J := Iio s)
    ⟨⟨0, hs₀⟩, isPreconnected_Iio⟩
    (lt_irrefl _) (F.left s) (fun _ ht ↦ F.angle ht)
  obtain ⟨l, hl⟩ := corrected_secant ha hi hz hmin (J := Ioi s)
    ⟨⟨1, hs₁⟩, isPreconnected_Ioi⟩
    (lt_irrefl _) ((F.right s).add (continuousOn_const (c := (1 / 2 : ℝ))))
    (fun t ht ↦ by
      rw [Pi.add_apply, AddCircle.coe_add, F.angle ht, ← neg_sub (a t) (a s),
        direction_neg (sub_ne_zero.mpr (hi.ne (show s < t from ht).ne'))])
  have hm : -2 < l - k ∧ l - k < 1 := by
    have ha₁ := angleLift_inside ha hz isPreconnected_Icc (right_mem_Icc.mpr hu.le)
      (left_mem_Icc.mpr hu.le) hlu
    have ha₂ := angleLift_inside ha hz isPreconnected_Icc (left_mem_Icc.mpr hv.le)
      (right_mem_Icc.mpr hv.le) hlv
    have he₁ := err_acute (hn u) (hi.ne hu.ne') (hmin u)
    have he₂ := err_acute (hn v) (hi.ne hv.ne) (hmin v)
    have hf := F.hits hi hu hv heu hev hlu hlv
    have hlu' := hk u hu
    have hlv' := hl v hv
    simp only [Pi.add_apply] at hlv'
    rw [abs_lt] at ha₁ ha₂ he₁ he₂ hf
    have h : -2 < (l : ℝ) - k ∧ (l : ℝ) - k < 1 := by constructor <;> linarith
    exact_mod_cast h
  have he₀ := hk 0 hs₀
  have he₁ := hl 1 hs₁
  simp only [Pi.add_apply] at he₁
  have h : l - k = -1 ∨ l - k = 0 := by omega
  simp only [change, increment, lower, mem_insert_iff, mem_singleton_iff]
  rcases h with h | h
  · left
    have h' : (l : ℝ) - k = -1 := by exact_mod_cast h
    linarith
  · right
    have h' : (l : ℝ) - k = 0 := by exact_mod_cast h
    linarith

end

/-! ## Local argument formulas at an interior point

The nearest-point formula stabilizes as the observation point approaches a specified
interior point. Only the selected bank may still vary.
-/

section

open Set Filter Function Topology Complex unitInterval

variable {a : I → ℂ}

/-- A choice of nearest parameter for every point of the plane. -/
theorem exists_nearest (ha : Continuous a) :
    ∃ f : ℂ → I, ∀ z t, ‖z - a (f z)‖ ≤ ‖z - a t‖ := by
  have h (z : ℂ) : ∃ s, ∀ t, ‖z - a s‖ ≤ ‖z - a t‖ := by
    obtain ⟨s, -, hs⟩ := isCompact_univ.exists_isMinOn univ_nonempty
      ((continuous_const (y := z)).sub ha).norm.continuousOn
    exact ⟨s, fun t ↦ hs (mem_univ t)⟩
  exact Classical.skolem.mp h

theorem nearest_tendsto (ha : Continuous a) (hi : Injective a) {f : ℂ → I}
    (h : ∀ z t, ‖z - a (f z)‖ ≤ ‖z - a t‖) (s : I) :
    Tendsto f (𝓝 (a s)) (𝓝 s) := by
  rw [(ha.isClosedEmbedding hi).isEmbedding.tendsto_nhds_iff, tendsto_iff_norm_sub_tendsto_zero]
  have h' : Tendsto (fun z : ℂ ↦ ‖z - a s‖ + ‖z - a s‖) (𝓝 (a s)) (𝓝 0) := by
    simpa using ((tendsto_id.sub (tendsto_const_nhds (x := a s))).norm.add
      (tendsto_id.sub (tendsto_const_nhds (x := a s))).norm :
        Tendsto _ (𝓝 (a s)) _)
  apply squeeze_zero (fun z ↦ norm_nonneg _) _ h'
  intro z
  have ht := dist_triangle (a (f z)) z (a s)
  rw [dist_comm _ z] at ht
  simp only [dist_eq_norm] at ht
  exact ht.trans (add_le_add_left (h z s) _)

theorem Secants.change_local (F : Secants a) (ha : Continuous a) (hi : Injective a)
    {s : I} (hs : s ∈ Ioo (0 : I) 1) :
    ∀ᶠ z in 𝓝 (a s), z ∉ range a →
      change a z - (F.lower s + stepAngle (a 0) (a 1) (a s) z) ∈ ({0, 1} : Set ℝ) := by
  obtain ⟨f, h⟩ := exists_nearest ha
  have ht := nearest_tendsto ha hi h s
  have ht' : Tendsto (fun z ↦ a (f z)) (𝓝 (a s)) (𝓝 (a s)) := ha.continuousAt.tendsto.comp ht
  have h₀ := hi.ne hs.1.ne'
  have h₁ := hi.ne hs.2.ne
  have hl := ((F.lower_continuousAt hs).tendsto.comp ht).add
    (stepAngle_tendsto ht' tendsto_id h₀ h₁)
  have hr := (tendsto_const_nhds (x := F.lower s)).add
    (stepAngle_tendsto tendsto_const_nhds tendsto_id h₀ h₁)
  rw [add_zero] at hl hr
  have hsmall (p : ℂ) (hp : a s ≠ p) :
      ∀ᶠ z in 𝓝 (a s), ‖z - a (f z)‖ < ‖p - a (f z)‖ :=
    Tendsto.eventually_lt (tendsto_id.sub ht').norm
      (tendsto_const_nhds.sub ht').norm
      (by simpa using norm_pos_iff.mpr (sub_ne_zero.mpr hp.symm))
  filter_upwards [eventually_turn_eq hl hr, ht.eventually (Ioo_mem_nhds hs.1 hs.2),
    hsmall _ h₀, hsmall _ h₁] with z he hi' hz₀ hz₁
  intro hz
  have e := he (by
    simp only [Function.comp_apply, AddCircle.coe_add, F.lower_coe hi hi', F.lower_coe hi hs,
      stepAngle_coe, bearing]
    abel)
  simp only [Function.comp_apply, id_eq] at e
  rw [← e]
  have hm := F.change_nearest ha hi hz (h z) hz₀.le hz₁.le
  convert hm using 1
  simp only [stepAngle, err]
  abel

end

/-! ## Why argument increments jump at every interior point

A locally continuous extension through one point would lift the difference of
arguments on a separating frontier.
-/

section

open Set Filter Function Topology Complex unitInterval

/-- The argument increment along a simple arc cannot extend continuously
through any neighborhood of an interior point. -/
theorem no_extension {a : I → ℂ} (ha : Continuous a) (hi : Injective a)
    {s : I} (hs : s ∈ Ioo (0 : I) 1) {f : ℂ → ℝ}
    (h : ∀ᶠ z in 𝓝 (a s), ContinuousAt f z ∧
      (f z : Turn) = bearing (a 1) z - bearing (a 0) z ∧ (z ∉ range a → f z = change a z)) :
    False := by
  classical
  have hn : ∀ᶠ z in 𝓝 (a s), z ≠ a 0 ∧ z ≠ a 1 :=
    (eventually_ne_nhds (hi.ne hs.1.ne')).and (eventually_ne_nhds (hi.ne hs.2.ne))
  obtain ⟨O, ho, op, hs'⟩ := mem_nhds_iff.mp (h.and hn)
  let A := (a '' Ici s) \ O
  let B := (a '' Iic s) \ O
  have hp : a 1 ∈ A :=
    ⟨⟨1, hs.2.le, rfl⟩, fun h' ↦ (ho h').2.2 rfl⟩
  have hq : a 0 ∈ B :=
    ⟨⟨0, hs.1.le, rfl⟩, fun h' ↦ (ho h').2.1 rfl⟩
  have hc : IsCompact A := (isClosed_Ici.isCompact.image ha).diff op
  have hd : IsClosed B := (isClosed_Iic.isCompact.image ha).isClosed.sdiff op
  have hdis : A ⊆ Bᶜ := by
    rintro _ ⟨⟨t, ht, rfl⟩, ht'⟩ ⟨⟨u, hu, hue⟩, -⟩
    obtain rfl := hi hue
    exact ht' ((show u = s from le_antisymm hu ht) ▸ hs')
  obtain ⟨r, hr⟩ := hc.isBounded.subset_ball (0 : ℂ)
  obtain ⟨U, hu, hau, hub⟩ := normal_exists_closure_subset hc.isClosed
    (hd.isOpen_compl.inter Metric.isOpen_ball) (subset_inter hdis hr)
  apply barrier hu (Metric.isBounded_ball.subset (subset_closure.trans
    (hub.trans inter_subset_right))) (hau hp) (show a 0 ∉ closure U from fun h' ↦ (hub h').1 hq)
  let g := O.piecewise f (change a)
  have eq (z) (hz : z ∉ range a) : g z = change a z := by
    by_cases h' : z ∈ O
    · exact (piecewise_eq_of_mem _ _ _ h').trans ((ho h').1.2.2 hz)
    exact piecewise_eq_of_notMem _ _ _ h'
  have out {z} (hz : z ∈ frontier U) (hz' : z ∉ O) : z ∉ range a := by
    rintro ⟨t, rfl⟩
    rcases le_total s t with ht | ht
    · exact hz.2 (hu.interior_eq.symm ▸ hau ⟨⟨t, ht, rfl⟩, hz'⟩)
    exact (hub hz.1).1 ⟨⟨t, ht, rfl⟩, hz'⟩
  refine ⟨g, fun z hz ↦ ContinuousAt.continuousWithinAt ?_, fun z hz ↦ ?_⟩
  · by_cases h' : z ∈ O
    · exact (ho h').1.1.congr <| (op.eventually_mem h').mono fun _ hx ↦
        (piecewise_eq_of_mem _ _ _ hx).symm
    exact (change_continuousAt ha (out hz h')).congr <|
      ((isCompact_range ha).isClosed.isOpen_compl.eventually_mem (out hz h')).mono
        fun x hx ↦ (eq x hx).symm
  · by_cases h' : z ∈ O
    · rw [show g z = f z from piecewise_eq_of_mem _ _ _ h']
      exact (ho h').1.2.1
    rw [eq z (out hz h'), change_coe ha (out hz h')]

end

/-! ## The two banks of a planar arc

The argument increment of a simple arc has two local formulas near an interior
point. Each is realized in every neighborhood. The argument does not require
straightening the arc.
-/

section

open Set Filter Function Topology Complex unitInterval

/-- A bank index is zero or one. We use real indices in the lifting formulas. -/
def isBit (x : ℝ) : Prop := x = 0 ∨ x = 1

theorem isBit.turn {k : ℝ} (hk : isBit k) : (k : Turn) = 0 :=
  hk.elim (fun h ↦ by rw [h, AddCircle.coe_zero]) (fun h ↦ h ▸ turn_one)

theorem isBit.other {k : ℝ} (hk : isBit k) : isBit (1 - k) := by
  rcases hk with rfl | rfl <;> simp [isBit]

theorem isBit.alternative {m k : ℝ} (hm : isBit m) (hk : isBit k) (h : m ≠ k) :
    m = 1 - k := by
  rcases hm with rfl | rfl <;> rcases hk with rfl | rfl
  · exact (h rfl).elim
  · exact (sub_self _).symm
  · exact (sub_zero _).symm
  exact (h rfl).elim

theorem stepAngle_eventually {o p x : ℂ} (ho : x ≠ o) (hp : x ≠ p) :
    ∀ᶠ z in 𝓝 x, ContinuousAt (stepAngle o p x) z := by
  have ht (q : ℂ) (hq : x ≠ q) :
      ∀ᶠ z in 𝓝 x, ContinuousAt (fun z ↦ principal (bearing q z - bearing q x)) z := by
    have h := (bearing_at hq).tendsto.sub (tendsto_const_nhds (x := bearing q x))
    rw [sub_self] at h
    filter_upwards [h.eventually (eventually_ne_nhds half_ne_zero.symm),
      eventually_ne_nhds hq] with z hz hz'
    exact (principal_continuousAt hz).comp (f := fun t ↦ bearing q t - bearing q x)
      ((bearing_at hz').sub continuousAt_const)
  exact ((ht p hp).and (ht o ho)).mono (fun z h ↦ h.1.sub h.2)

/-- Local argument formulas. The reference lift u is normalized to the lower bank. -/
structure Banks (a : I → ℂ) (x : ℂ) (u : ℝ) : Prop where
  /-- First endpoint is distinct. -/
  start : x ≠ a 0
  /-- Last endpoint is distinct. -/
  finish : x ≠ a 1
  /-- Correct residue modulo one. -/
  coe : (u : Turn) = bearing (a 1) x - bearing (a 0) x
  /-- Only these two values can occur near x. -/
  bound : ∀ᶠ z in 𝓝 x, z ∉ range a →
    isBit (change a z - (u + stepAngle (a 0) (a 1) x z))
  /-- At an interior point of the cut both values occur arbitrarily close. -/
  sides : x ∈ range a → ∀ k : ℝ, isBit k →
    ∃ᶠ z in 𝓝 x, z ∉ range a ∧ change a z - (u + stepAngle (a 0) (a 1) x z) = k

variable {a : I → ℂ}

theorem Secants.banks (F : Secants a) (ha : Continuous a) (hi : Injective a)
    {s : I} (hs : s ∈ Ioo (0 : I) 1) : Banks a (a s) (F.lower s) := by
  have h₀ := hi.ne hs.1.ne'
  have h₁ := hi.ne hs.2.ne
  have hb : ∀ᶠ z in 𝓝 (a s), z ∉ range a →
      isBit (change a z - (F.lower s + stepAngle (a 0) (a 1) (a s) z)) :=
    F.change_local ha hi hs
  refine ⟨h₀, h₁, F.lower_coe hi hs, hb, fun _ k hk ↦ ?_⟩
  by_contra hn
  have h := not_frequently.mp hn
  apply no_extension ha hi hs (f := fun z ↦
    (1 - k) + (F.lower s + stepAngle (a 0) (a 1) (a s) z))
  filter_upwards [h, hb, stepAngle_eventually h₀ h₁] with z hz hzb hz'
  refine ⟨continuousAt_const.add (continuousAt_const.add hz'), ?_, fun hzr ↦ ?_⟩
  · rw [AddCircle.coe_add, hk.other.turn, zero_add, AddCircle.coe_add,
      stepAngle_coe, F.lower_coe hi hs]
    unfold bearing
    abel
  exact (sub_eq_iff_eq_add.mp ((hzb hzr).alternative hk (fun e ↦ hz ⟨hzr, e⟩))).symm

theorem banks_outside (ha : Continuous a) {z : ℂ} (hz : z ∉ range a) {u : ℝ}
    (h : isBit (change a z - u)) : Banks a z u := by
  have he := h.turn
  rw [AddCircle.coe_sub, change_coe ha hz, sub_eq_zero] at he
  refine ⟨fun e ↦ hz ⟨0, e.symm⟩, fun e ↦ hz ⟨1, e.symm⟩, he.symm, ?_,
    fun h' ↦ (hz h').elim⟩
  filter_upwards [change_eq_near ha hz] with y hy
  intro _
  rwa [hy, add_sub_add_right_eq_sub]

end

/-! ## Approaching the banks from a dense set

An ultrafilter chooses a single bank of every cut at once. Conversely either
bank of a given cut at an interior point can be observed from any dense set.
-/

section

open Set Filter Function Topology Complex unitInterval

namespace Banks

variable {a : I → ℂ} {x : ℂ} {u : ℝ}

/-- On one ultrafilter the limiting bank is determined. -/
theorem select (h : Banks a x u) {U : Ultrafilter ℂ} (hx : ↑U ≤ 𝓝 x)
    (hs : ∀ᶠ z in U, z ∉ range a) :
    ∃ k : ℝ, isBit k ∧ Tendsto (change a) U (𝓝 (u + k)) := by
  let d (z) := change a z - (u + stepAngle (a 0) (a 1) x z)
  have hd : ∀ᶠ z in U, d z = 0 ∨ d z = 1 :=
    hs.mp (h.bound.filter_mono hx)
  obtain ⟨k, hk, he⟩ : ∃ k : ℝ, isBit k ∧ ∀ᶠ z in U, d z = k := by
    rcases Ultrafilter.eventually_or.mp hd with h' | h'
    · exact ⟨0, .inl rfl, h'⟩
    exact ⟨1, .inr rfl, h'⟩
  have hc := (stepAngle_continuousAt h.start h.finish).tendsto.mono_left hx
  rw [stepAngle_self] at hc
  have ht := (tendsto_const_nhds (x := u)).add hc
  rw [add_zero] at ht
  refine ⟨k, hk, (ht.add (tendsto_const_nhds (x := k))).congr' ?_⟩
  exact he.mono fun z hz ↦ by
    dsimp only [d] at hz
    exact (sub_eq_iff_eq_add'.mp hz).symm

/-- Realization of either bank with observation points in the chosen dense set. -/
theorem observe (h : Banks a x u) (ha : Continuous a) (hx : x ∈ range a)
    {R : Set ℂ} (hd : Dense R) {b : ℝ} (hb : isBit b) :
    ∃ U : Ultrafilter ℂ, R ∈ U ∧ ↑U ≤ 𝓝 x ∧ Tendsto (change a) U (𝓝 (u + b)) := by
  rw [← mem_graph_closure, mem_closure_iff]
  intro V hv hxy
  have hc : ContinuousAt (fun z ↦ (z, b + (u + stepAngle (a 0) (a 1) x z))) x :=
    continuousAt_id.prodMk (continuousAt_const.add (continuousAt_const.add
      (stepAngle_continuousAt h.start h.finish)))
  have he : ∀ᶠ z in 𝓝 x, (z, b + (u + stepAngle (a 0) (a 1) x z)) ∈ V := by
    apply hc.tendsto.eventually
    exact hv.eventually_mem (by simpa [add_comm] using hxy)
  obtain ⟨z, ⟨hz, heq⟩, hzv⟩ := ((h.sides hx b hb).and_eventually he).exists
  rw [← sub_eq_iff_eq_add.mp heq] at hzv
  have h' := continuousAt_id.prodMk (change_continuousAt ha hz)
  obtain ⟨W, hw, ho, hwz⟩ := mem_nhds_iff.mp (h'.preimage_mem_nhds (hv.mem_nhds hzv))
  obtain ⟨w, hww, hwr⟩ := hd.inter_open_nonempty W ho ⟨_, hwz⟩
  exact ⟨_, hw hww, w, hwr, rfl⟩

/-- Local boundedness of increments, also at the cut itself. -/
theorem bounded (h : Banks a x u) :
    ∀ᶠ z in 𝓝 x, z ∉ range a → |change a z| ≤ |u| + 2 := by
  filter_upwards [h.bound] with z hz
  intro hr
  have h₁ := principal_mem (bearing (a 1) z - bearing (a 1) x)
  have h₀ := principal_mem (bearing (a 0) z - bearing (a 0) x)
  specialize hz hr
  unfold stepAngle at hz
  rcases hz with h | h <;> rw [abs_le] <;> constructor <;>
    linarith [le_abs_self u, neg_le_abs u]

end Banks

end

end TopologyByExample.PlaneFixed
