/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformPaths.Geometry
import Mathlib.Topology.Covering.AddCircle
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-!
# Real lifts of the circular phase

A null-homotopic map gives a continuous lift of its phase to the real line.
On the part of the space of nonzero height the spiral itself supplies an unwrapped
time coordinate. The difference of these lifts is locally constant.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.UniformPaths

open scoped OnePoint unitInterval

/-- A space admits a null-homotopic continuous self-surjection. -/
def NullSurjection (Y : Type*) [TopologicalSpace Y] : Prop :=
  ∃ (f : Y → Y) (o : Y) (H : Y × I → Y),
    Continuous f ∧ Surjective f ∧ Continuous H ∧
    (∀ x, H (x, 0) = f x) ∧ ∀ x, H (x, 1) = o

/-- Lift a null homotopy starting at the constant end. -/
theorem lift_null {Y : Type*} [TopologicalSpace Y] {f : Y → Phase} {o : Phase}
    {H : Y × I → Phase} (hH : Continuous H) (h₀ : ∀ x, H (x, 0) = f x)
    (h₁ : ∀ x, H (x, 1) = o) :
    ∃ F : Y → ℝ, Continuous F ∧ ∀ x, (F x : Phase) = f x := by
  obtain ⟨r, -, hr⟩ := AddCircle.eq_coe_Ico o
  let G : C(I × Y, Phase) := ⟨fun p => H (p.2, σ p.1), hH.comp (by fun_prop)⟩
  let b : C(Y, ℝ) := .const Y r
  have e : ∀ x, G (0, x) = (b x : Phase) := by
    intro x
    change H (x, σ 0) = (r : Phase)
    rw [unitInterval.symm_zero, h₁, hr]
  have cov := AddCircle.isCoveringMap_coe (1 : ℝ)
  let L := cov.liftHomotopy G b e
  refine ⟨fun x => L (1, x), L.continuous.comp (continuous_const.prodMk continuous_id), ?_⟩
  intro x
  have h : (L (1, x) : Phase) = H (x, σ 1) := congrFun (cov.liftHomotopy_lifts G b e) (1, x)
  rw [h, unitInterval.symm_one, h₀]

/-- Unwrapped spiral time, constant on the incident open spokes. -/
def turnTime (x : X) := (1 - radius x) / height x - 1

lemma height_turn_ne (n : ℕ) (k : K) (t : I) : height (turn n k t) ≠ 0 :=
  (div_pos (rate_pos n) (turn_denom _ _)).ne'

lemma time_turn (n : ℕ) (k : K) (t : I) : turnTime (turn n k t) = n + t.val := by
  rw [turnTime, height_turn, radius_turn, rate_nat]
  field_simp
  ring

lemma time_spoke (n : ℕ) (t : I) (ht : 1 - t.val ≠ 0) :
    turnTime (spoke (finiteSlot n) t) = n := by
  change (1 - t.val) / (rate n * (1 - t.val)) - 1 = n
  rw [rate_nat]
  field_simp
  exact add_sub_cancel_right _ _

private lemma nat_phase (n : ℕ) : ((n : ℝ) : Phase) = 0 := by
  rw [AddCircle.coe_eq_zero_iff]
  exact ⟨(n : ℤ), by simp⟩

lemma outer_spoke {p : Slot} {t : I} (h : height (spoke p t) ≠ 0) :
    (∃ n, p = finiteSlot n) ∧ 1 - t.val ≠ 0 := by
  rw [height_spoke, mul_ne_zero_iff] at h
  refine ⟨?_, h.2⟩
  obtain ⟨n, hn⟩ := OnePoint.ne_infty_iff_exists.mp
    (show p.val.1 ≠ ∞ by intro he; exact h.1 (by rw [he, rate_infty]))
  exact ⟨n, eq_finiteSlot hn.symm⟩

lemma time_phase {x : X} (h : height x ≠ 0) : (turnTime x : Phase) = phase x := by
  rcases cases_X x with ⟨i, k, t, rfl⟩ | ⟨p, t, rfl⟩
  · obtain ⟨n, rfl⟩ := OnePoint.ne_infty_iff_exists.mp
      (show i ≠ ∞ by intro he; exact h (by simp [height_turn, he]))
    rw [time_turn, AddCircle.coe_add, nat_phase, zero_add, phase_turn]
  obtain ⟨⟨n, rfl⟩, ht⟩ := outer_spoke h
  rw [time_spoke n t ht, nat_phase, phase_spoke]

lemma spoke_middle {x : X} (h : height x ≠ 0) (r : radius x = 1 / 2) :
    ∃ n, x = spoke (finiteSlot n) half ∧ turnTime x = n := by
  rcases cases_X x with ⟨i, k, t, rfl⟩ | ⟨p, t, rfl⟩
  · norm_num at r
  obtain ⟨⟨n, rfl⟩, ht⟩ := outer_spoke h
  exact ⟨n, congrArg _ (show t = half from Subtype.ext r), time_spoke n t ht⟩

lemma time_locally_constant {A : Type*} [TopologicalSpace A] {g : A → X} {F : A → ℝ}
    (hg : Continuous g) (hF : Continuous F) (e : ∀ y, (F y : Phase) = phase (g y))
    {x : A} (hx : height (g x) ≠ 0) :
    ∀ᶠ y in 𝓝 x, turnTime (g y) - F y = turnTime (g x) - F x := by
  let d := fun y => turnTime (g y) - F y
  have hd : ContinuousAt d x := by
    exact ((((continuous_const.sub (continuous_radius.comp hg)).continuousAt.div
      (continuous_height.comp hg).continuousAt hx).sub continuousAt_const).sub hF.continuousAt)
  have hzero (y : A) (hy : height (g y) ≠ 0) : (d y : Phase) = 0 := by
    rw [show d y = turnTime (g y) - F y from rfl, AddCircle.coe_sub, time_phase hy, e y, sub_self]
  obtain ⟨s, hs, hx', hs'⟩ :=
    (AddCircle.isLocalHomeomorph_coe (1 : ℝ)).isLocallyInjective (d x)
  have h₀ : ∀ᶠ y in 𝓝 x, height (g y) ≠ 0 :=
    (isOpen_ne_fun (continuous_height.comp hg) continuous_const).mem_nhds hx
  filter_upwards [h₀, hd (hs.mem_nhds hx')] with y hy hy'
  exact hs' hy' hx' ((hzero y hy).trans (hzero x hx).symm)

end TopologyByExample.UniformPaths
