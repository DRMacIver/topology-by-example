/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.CentralReachability
public import TopologyByExample.Theorems.MaltsevCompact.K.Obstruction
public import TopologyByExample.Theorems.MaltsevCompact.ScalarMatrix

/-!
# A compact Mal'tsev space that is no compact group retract

The orbit space for the initial order seven carries a continuous
Mal'tsev operation. A retraction would provide an equivariant map to
the three-sphere on a compact connected matrix group. Zero winding
gives reachability, contradicting the quaternion obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

theorem no_scalar_action {H : Type} [TopologicalSpace H] [Group H]
    [IsTopologicalGroup H] [CompactSpace H] [ConnectedSpace H]
    {ι : Type} [Fintype ι] [DecidableEq ι] (R : Lie.Model H ι) {u : Circle}
    (hu : u ^ 7 = 1) (hn : u ≠ 1) : ¬ ScalarAction H 7 u := by
  rintro ⟨c, hp, hc, hw, F, hf, he⟩
  exact K.quaternion_obstruction (R.reachable hp hc hw) hu hn hf he

private theorem seventh_root : ∃ u : Circle, u ^ 7 = 1 ∧ u ≠ 1 := by
  let t := 2 * Real.pi / 7
  have ht : 0 < t := by unfold t; positivity
  refine ⟨Circle.exp t, ?_, fun h ↦ ?_⟩
  · rw [← Circle.exp_natCast_mul, show (↑(7 : ℕ) : ℝ) * t = 2 * Real.pi by
      unfold t; norm_num; ring, Circle.exp_two_pi]
  · have hlt : t - 0 < 2 * Real.pi := by unfold t; linarith [Real.pi_pos]
    exact ht.ne (Circle.exp_injOn_Icc hlt (left_mem_Icc.mpr ht.le)
      (right_mem_Icc.mpr ht.le) (Circle.exp_zero.trans h.symm))

theorem not_retract_orbit {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [T2Space G] {e : Orbit 7 → G} {r : G → Orbit 7}
    (he : Continuous e) (hr : Continuous r) : ¬ LeftInverse r e := by
  intro hre
  obtain ⟨u, hu, hn⟩ := seventh_root
  obtain ⟨H, t, g, tg, _, hc, hd, h, ι, hι, hi, f, hf, hj⟩ :=
    matrix_of_retract (by decide : 0 < 7) hu he hr hre
  exact no_scalar_action (Lie.Model.ofUnitary f hf hj) hu hn h

end TopologyByExample.MaltsevCompact
