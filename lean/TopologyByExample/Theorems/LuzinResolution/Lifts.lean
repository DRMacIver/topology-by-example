/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Space
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FunProp

/-!
# Lifting points and testing convergence in the resolution

A point of the prism has a unique lift unless it lies on the axis at a
site. At an exceptional point only one extra coordinate is needed to
test convergence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

variable {E : Set ℝ}

/-- Numerator and denominator of an attachment ratio. -/
private theorem bounded (x : ℝ) (b : Box) (hb : Good b) :
    |b.2.1 + signal x b.1| ≤ b.2.2 + |b.1 - x| :=
  (abs_add_le _ _).trans (add_le_add hb.2.1 (abs_signal _ _))

/-- Use the freely assigned value precisely at zero denominator. -/
noncomputable def coord (x : ℝ) (b : Box) (c : ℝ) : ℝ :=
  if b.2.2 + |b.1 - x| = 0 then c else
    (b.2.1 + signal x b.1) / (b.2.2 + |b.1 - x|)

theorem coord_spec (x : ℝ) (b : Box) (hb : Good b) (c : ℝ) (hc : |c| ≤ 1) :
    |coord x b c| ≤ 1 ∧ (b.2.2 + |b.1 - x|) * coord x b c = b.2.1 + signal x b.1 := by
  have hw := bounded x b hb
  unfold coord
  split
  next h =>
    rw [h, zero_mul]
    exact ⟨hc, (abs_eq_zero.mp (le_antisymm (hw.trans_eq h) (abs_nonneg _))).symm⟩
  next h =>
    have hp := lt_of_le_of_ne ((abs_nonneg _).trans hw) (Ne.symm h)
    rw [abs_div, abs_of_pos hp, div_le_one hp]
    exact ⟨hw, mul_div_cancel₀ _ h⟩

/-- Lift a point of the prism, with c specifying the free coordinate
if there is one. -/
noncomputable def lift (E : Set ℝ) (b : Box) (hb : Good b) (c : ℝ) (hc : |c| ≤ 1) :
    Space E :=
  ⟨(b, fun x ↦ coord x b c), hb, fun x ↦ coord_spec x b hb c hc⟩

@[simp] theorem base_lift (b : Box) (hb : Good b) (c : ℝ) (hc : |c| ≤ 1) :
    base (lift E b hb c hc) = b := rfl

/-- The canonical lift away from the exceptional fibres. -/
noncomputable def up (E : Set ℝ) (b : Box) (hb : Good b) : Space E :=
  lift E b hb 0 (by simp)

@[simp] theorem base_up (b : Box) (hb : Good b) : base (up E b hb) = b := rfl

/-- Even a resolution with no sites contains the axis. -/
instance : Nonempty (Space E) :=
  ⟨up E (0, 0, 0) (by simp [Good])⟩

/-- Every value in the interval occurs in the fibre of p. -/
theorem Over.exists_value {p : Space E} {x : E} (hp : Over p x)
    (c : ℝ) (hc : |c| ≤ 1) : ∃ q : Space E, Over q x ∧ z x q = c := by
  refine ⟨lift E (base p) (good p) c hc, hp, ?_⟩
  change coord x (base p) c = c
  have hd : v p + |t p - x| = 0 := by rw [hp.1, hp.2, sub_self, abs_zero, add_zero]
  unfold coord
  exact ite_eq_left hd

/-- Every site in the parameter interval has a nonempty fibre. -/
theorem exists_over (x : E) (hx : |(x : ℝ)| ≤ 1) : ∃ p : Space E, Over p x :=
  ⟨up E (x, 0, 0) ⟨hx, by simp⟩, rfl, rfl⟩

/-- Everywhere else the equation gives an explicit ratio. -/
theorem ratio {p : Space E} {x : E} (hp : ¬Over p x) :
    z x p = (u p + signal x (t p)) / (v p + |t p - x|) :=
  (eq_div_iff (denominator_pos hp).ne').mpr ((mul_comm _ _).trans (law x p))

/-- Convergence of the projected points determines convergence of all
but the possibly free coordinate at the limit. -/
theorem tendsto_of_coordinates {M : Type*} {l : Filter M} {f : M → Space E} {p : Space E}
    (hb : Tendsto (base ∘ f) l (𝓝 (base p)))
    (hz : ∀ x, Over p x → Tendsto (z x ∘ f) l (𝓝 (z x p))) :
    Tendsto f l (𝓝 p) := by
  rw [IsEmbedding.subtypeVal.tendsto_nhds_iff]
  refine hb.prodMk_nhds (tendsto_pi_nhds.mpr ?_)
  intro x
  by_cases hp : Over p x
  · exact hz x hp
  have ht : Tendsto (t ∘ f) l (𝓝 (t p)) := hb.fst_nhds
  have hu : Tendsto (u ∘ f) l (𝓝 (u p)) := hb.snd_nhds.fst_nhds
  have hv : Tendsto (v ∘ f) l (𝓝 (v p)) := hb.snd_nhds.snd_nhds
  have hd : Tendsto (fun m ↦ v (f m) + |t (f m) - x|) l (𝓝 (v p + |t p - x|)) :=
    hv.add (ht.sub tendsto_const_nhds).abs
  change Tendsto (z x ∘ f) l (𝓝 (z x p))
  rw [ratio hp]
  refine ((hu.add (((continuous_signal x).tendsto _).comp ht)).div hd
    (denominator_pos hp).ne').congr' ?_
  filter_upwards [hd.eventually (Ioi_mem_nhds (denominator_pos hp))] with m hm
  exact (ratio (p := f m) (x := x) fun h ↦
    (ne_of_gt hm) (by rw [h.1, h.2, sub_self, abs_zero, add_zero])).symm

/-- On the positive-height part the projection alone tests continuity. -/
theorem continuous_positive {M : Type*} [TopologicalSpace M] {f : M → Space E}
    (hb : Continuous (base ∘ f)) (hv : ∀ m, 0 < v (f m)) : Continuous f :=
  continuous_iff_continuousAt.mpr fun m ↦
    tendsto_of_coordinates (hb.tendsto m) (fun _ h ↦ ((hv m).ne' h.2).elim)

end TopologyByExample.LuzinResolution
