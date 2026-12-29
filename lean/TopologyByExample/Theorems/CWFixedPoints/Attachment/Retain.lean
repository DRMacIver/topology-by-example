/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Attachment.Interior

/-!
# Fixed sets retained through an attachment

Radial projection in the outer collar extends the local interval coordinate.
This preserves the factorization in a neighbourhood of each retained fixed
set in the larger space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.DiskAttachment

variable {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z] [CompactSpace Y]
  [T2Space Z] {m : ℕ} (D : DiskAttachment m Y Z)

local notation "V" => Fin m → ℝ
local notation "S" => sphere (0 : V) 1

theorem eventually_incl {P : Z → Prop} (y : Y)
    (hY : ∀ᶠ u in 𝓝 y, P (D.incl u))
    (hD : ∀ s : S, D.wall s = y → ∀ᶠ x in 𝓝 s.val, ‖x‖ ≤ 1 → P (D.disk x)) :
    ∀ᶠ z in 𝓝 (D.incl y), P z := by
  let q : closedBall (0 : V) 1 → Z := fun x ↦ D.disk x.val
  have hq : Continuous q := D.disk.continuous.comp continuous_subtypeVal
  have hy : ∀ u ∈ D.incl ⁻¹' {D.incl y}, ∀ᶠ v in 𝓝 u, P (D.incl v) := by
    intro u hu
    rw [D.inj hu]
    exact hY
  have hx : ∀ x ∈ q ⁻¹' {D.incl y}, ∀ᶠ v in 𝓝 x, P (q v) := by
    intro x he
    have hn : ‖x.val‖ = 1 :=
      (mem_closedBall_zero_iff.mp x.property).eq_of_not_lt (fun h ↦ D.disk_ne h y he)
    let s : S := ⟨x.val, mem_sphere_zero_iff_norm.mpr hn⟩
    have hs : D.wall s = y := D.inj ((D.seam s).symm.trans he)
    exact ((continuous_subtypeVal.tendsto x).eventually (hD s hs)).mono
      (fun v hv ↦ hv (mem_closedBall_zero_iff.mp v.property))
  filter_upwards [D.incl.continuous.isClosedMap.eventually_nhds_fiber _ hy,
    hq.isClosedMap.eventually_nhds_fiber _ hx] with z hz hz'
  rcases D.cases z with ⟨u, rfl⟩ | ⟨x, hx, rfl⟩
  · exact hz u rfl
  exact hz' ⟨x, mem_closedBall_zero_iff.mpr hx.le⟩ rfl

variable [NeZero m] (C : Collar)

theorem extend_scalar (c : C(Y, ℝ)) :
    ∃ b : C(Z, ℝ), (∀ y, b (D.incl y) = c y) ∧
      ∀ x, ‖x‖ ≤ 1 → C.stop ≤ ‖x‖ → b (D.disk x) = c (D.wall (direction x)) := by
  let g : V → ℝ := fun x ↦ (ramp C.start C.stop ‖x‖ : ℝ) * c (D.wall (direction x))
  have he {x : V} (hx : C.stop ≤ ‖x‖) : g x = c (D.wall (direction x)) := by
    simp only [g, ramp_one C.lt_stop hx, show ((1 : I) : ℝ) = 1 from rfl, one_mul]
  have hg : Continuous g := by
    rw [continuous_iff_continuousAt]
    intro x
    by_cases hx : x = 0
    · subst x
      refine (continuousAt_const (y := (0 : ℝ))).congr ?_
      filter_upwards [continuous_norm.continuousAt.eventually
        (gt_mem_nhds (show ‖(0 : V)‖ < C.start by simpa using C.start_pos))] with z hz
      simp only [g, ramp_zero C.lt_stop (le_of_lt hz), show ((0 : I) : ℝ) = 0 from rfl, zero_mul]
    exact ((continuous_subtypeVal.comp
      ((ramp C.start C.stop).continuous.comp continuous_norm)).continuousAt).mul
        ((c.continuous.comp D.wall.continuous).continuousAt.comp (continuousAt_direction hx))
  obtain ⟨p, hY, hD⟩ := D.paste
    (⟨fun v ↦ c v.2, c.continuous.comp continuous_snd⟩ : C(Unit × Y, ℝ))
    (⟨fun v ↦ g v.2, hg.comp continuous_snd⟩ : C(Unit × V, ℝ)) (by
      intro _ s
      change g s.val = c (D.wall s)
      rw [he (show C.stop ≤ ‖s.val‖ by
        rw [mem_sphere_zero_iff_norm.mp s.property]; exact C.lt_one.le), direction_unit])
  exact ⟨⟨fun z ↦ p ((), z), p.continuous.comp (continuous_const.prodMk continuous_id)⟩,
    hY (), fun x hx hr ↦ (hD () x hx).trans (he hr)⟩

variable {D} [T2Space Y] {f : C(Y, Y)} {R : Set Y}

theorem Lifts.transfer (L : D.Lifts f R) {M : IntervalModel Y} (hM : M.Realized f)
    (hr : M.locus ⊆ R) {g : C(Z, Z)} (hi : ∀ y, g (D.incl y) = L.push (1, y))
    (hg : ∀ x, ‖x‖ ≤ 1 → C.stop ≤ ‖x‖ → g (D.disk x) = L.push (1, D.wall (direction x))) :
    (M.map D.incl).Realized g := by
  obtain ⟨c, hc, hf⟩ := hM
  obtain ⟨b, hY, hD⟩ := D.extend_scalar C c
  refine ⟨b, fun t ↦ (hY (M.path t)).trans (hc t), ?_⟩
  rw [M.locus_map]
  rintro _ ⟨y, hy, rfl⟩
  have he : ∀ᶠ u in 𝓝 y, L.push (1, u) = D.incl (M.path (clamp (c u))) := by
    filter_upwards [hf y hy, L.off y (hr hy)] with u hu hu'
    exact (L.push_off 1 hu').trans (congrArg D.incl hu)
  refine D.eventually_incl (P := fun z ↦ g z = D.incl (M.path (clamp (b z)))) y ?_ ?_
  · filter_upwards [he] with u hu
    rw [hi, hu, hY]
  intro s hs
  have hn := mem_sphere_zero_iff_norm.mp s.property
  have hq : Tendsto (D.wall ∘ direction) (𝓝 s.val) (𝓝 y) := by
    rw [← hs]
    simpa only [ContinuousAt, Function.comp_apply, direction_unit] using
      (D.wall.continuous.continuousAt.comp
        (continuousAt_direction (norm_ne_zero_iff.mp (hn.trans_ne one_ne_zero))))
  filter_upwards [hq.eventually he, continuous_norm.continuousAt.eventually
    (lt_mem_nhds (show C.stop < ‖s.val‖ from C.lt_one.trans_eq hn.symm))] with x hx hr'
  intro hx'
  simp only [Function.comp_apply] at hx
  rw [hg x hx' (le_of_lt hr'), hx, hD x hx' (le_of_lt hr')]

end TopologyByExample.FixedPointIndex.DiskAttachment
