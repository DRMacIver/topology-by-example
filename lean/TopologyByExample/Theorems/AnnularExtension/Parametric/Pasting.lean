/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AnnularExtension.Parametric.Family
public import TopologyByExample.Theorems.AnnularExtension.Control
import Mathlib.Tactic.Linarith

/-!
# Joint continuity of the filling operation

The same open sheets work for every parameter, and geometric decay
is uniform over the whole family of innermost shells.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set Metric Filter Topology

namespace TopologyByExample.FixedPointIndex.CollarFill.Family

variable {T : Type*} [TopologicalSpace T] {V : Type*} [NormedAddCommGroup V]
    {h : T → OpenPartialHomeomorph V V} {k : T → V ≃ₜ V}

private theorem continuous_iterate (hc : Continuous fun p : T × V ↦ k p.1 p.2)
    (n : ℕ) : Continuous fun p : T × V ↦ (k p.1)^[n] p.2 := by
  induction n with
  | zero => exact continuous_snd
  | succ n ih =>
    simp only [iterate_succ_apply']
    exact hc.comp (continuous_fst.prodMk ih)

variable [NormedSpace ℝ V]

/-- Uniform contraction gives joint continuity at the centre of each filled ball. -/
theorem fill_at_zero (hh : Family h) (hk : ∀ t, Shrink (h t) (k t)) (t : T) :
    ContinuousAt (fun p : T × V ↦ fill (h p.1) (k p.1) p.2) (t, 0) := by
  rw [ContinuousAt, fill_zero, Metric.tendsto_nhds]
  intro ε hε
  have hr : 0 < (91 / 10 : ℝ) := by norm_num
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (div_pos hε hr) (show (9 / 10 : ℝ) < 1 by norm_num)
  have hc : Continuous fun p : T × V ↦ ‖dilate^[n] p.2‖ :=
    ((dilate.continuous.iterate n).comp continuous_snd).norm
  have he : ‖dilate^[n] (0 : V)‖ < 6 := by rw [norm_dilate_iterate]; norm_num
  filter_upwards [(isOpen_lt hc continuous_const).mem_nhds he] with p hp
  rw [dist_zero_right]
  by_cases hx : p.2 = 0
  · simpa [hx, fill_zero] using hε
  have hd : n < depth p.2 := lt_of_not_ge fun hle ↦
    (depth_lower hx).not_gt ((dilate_mono p.2 hle).trans_lt hp)
  exact ((hk p.1).bound (hh.small _) hx ((Nat.zero_le n).trans_lt hd) hd.le).trans_lt
    ((lt_div_iff₀ hr).mp hn)

/-- Away from zero, the depth can be kept constant in a neighbourhood for
the purpose of computing the formula. -/
theorem fill_at (hh : Family h) (hk : ∀ t, Shrink (h t) (k t))
    (hc : Continuous fun p : T × V ↦ k p.1 p.2) (t : T) {x : V} (hx : ‖x‖ < 10) :
    ContinuousAt (fun p : T × V ↦ fill (h p.1) (k p.1) p.2) (t, x) := by
  by_cases hn : x = 0
  · exact hn.symm ▸ hh.fill_at_zero hk t
  have hl := depth_lower hn
  have hu := depth_lt hx
  let v (p : T × V) := dilate^[depth x] p.2
  have hv : Continuous v := (dilate.continuous.iterate _).comp continuous_snd
  have hw : ContinuousAt (fun p : T × V ↦ (p.1, v p)) (t, x) :=
    (continuous_fst.prodMk hv).continuousAt
  have hm : ContinuousAt (fun p : T × V ↦ h p.1 (v p)) (t, x) := by
    have hy : 1 < ‖v (t, x)‖ := by dsimp [v]; linarith
    exact (hh.varies t (v (t, x)) ⟨hy, hu⟩).comp (f := fun p ↦ (p.1, v p)) hw
  have hi : ContinuousAt (fun p : T × V ↦ (k p.1)^[depth x] (h p.1 (v p))) (t, x) :=
    (continuous_iterate hc _).continuousAt.comp (continuousAt_fst.prodMk hm)
  refine hi.congr ?_
  have hd : ∀ᶠ p in 𝓝 (t, x), ‖v p‖ < 9 ∨ depth x = 0 := by
    rcases (depth x).eq_zero_or_pos with h₀ | h₀
    · exact Eventually.of_forall fun _ ↦ Or.inr h₀
    · filter_upwards [(isOpen_lt hv.norm continuous_const).mem_nhds (depth_upper h₀)] with p hp
      exact Or.inl hp
  have hl' : 59 / 10 < ‖v (t, x)‖ := by dsimp [v]; linarith
  filter_upwards [(isOpen_lt continuous_const hv.norm).mem_nhds hl', hd] with p hp hp'
  exact ((hk p.1).fill_eq (hh.small _) hp hp').symm

end TopologyByExample.FixedPointIndex.CollarFill.Family
