/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpPiMap
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Approximating a point in the image by vertices

A dense set in an uncountable product need not be sequentially dense.
Use the filter of samples approximating the desired point, together with
an independent index tending to infinity. The latter ensures that the
width goes to zero and every fixed marker is eventually copied.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CpPi

public theorem visits (d : Data) (hd : DenseRange d) (a : Source) :
    ∃ (l : Filter (ℕ × ℕ)) (N : ℕ × ℕ → ℕ), l.NeBot ∧
      (∀ i, 0 < N i) ∧ Tendsto (fun i ↦ width (N i)) l (𝓝 0) ∧
      Tendsto (fun i j ↦ marker d j (N i)) l (𝓝 (marks d a)) ∧
      ∀ x, Tendsto (fun i ↦ corner d x (N i)) l (𝓝 (output d a x)) := by
  obtain ⟨k, r, _, ht⟩ := segment a.1.val a.1.property
  let p : Sample := (r, a.2)
  let l₀ := comap d (𝓝 p)
  have : l₀.NeBot := comap_neBot_iff_frequently.mpr (mem_closure_iff_frequently.mp (hd p))
  let l := l₀ ×ˢ (atTop : Filter ℕ)
  let u (i : ℕ × ℕ) := Nat.pair k (Nat.pair i.1 i.2)
  have hu : Tendsto u l atTop :=
    tendsto_atTop_mono (fun i ↦ (Nat.right_le_pair i.1 i.2).trans
      (Nat.right_le_pair k (Nat.pair i.1 i.2))) tendsto_snd
  have hd' : Tendsto (fun i ↦ sample d (u i)) l (𝓝 p) := by
    have h : Tendsto (fun i : ℕ × ℕ ↦ d i.1) l (𝓝 p) := tendsto_comap.comp tendsto_fst
    simpa only [sample, u, Nat.unpair_pair] using h
  have hr : Tendsto (fun i ↦ (sample d (u i)).1.val) l (𝓝 r.val) :=
    (continuous_subtypeVal.tendsto r).comp hd'.fst_nhds
  have ho (f : ℕ → ℝ) : Tendsto (fun i ↦ old d (u i) f) l (𝓝 (line f a.1.val)) := by
    rw [ht, line_eq _ _ _ r.property]
    refine Tendsto.congr' ?_ ((((tendsto_const_nhds (x := (1 : ℝ))).sub hr).mul_const (f k)).add
      (hr.mul_const (f (k + 1))))
    exact Eventually.of_forall fun i ↦ by simp only [old, start, u, Nat.unpair_pair]
  have hw : Tendsto (fun i ↦ width (u i + 2)) l (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat.comp
      (tendsto_atTop_mono (fun i ↦ Nat.le_add_right (u i) 2) hu)
  refine ⟨l, fun i ↦ u i + 2, inferInstance, fun _ ↦ Nat.succ_pos _, hw, ?_, ?_⟩
  · apply tendsto_pi_nhds.mpr
    intro j
    refine (ho (marker d j)).congr' ?_
    exact (hu.eventually (eventually_gt_atTop j)).mono fun i hi ↦
      (marker_step d j (u i) (by omega)).symm
  · intro x
    have hh : Tendsto (fun i ↦ Real.sigmoid ((sample d (u i)).2 x)) l
        (𝓝 (Real.sigmoid (a.2 x))) :=
      (continuous_sigmoid.tendsto _).comp (((continuous_apply x).tendsto p.2).comp hd'.snd_nhds)
    have h := (ho (corner d x)).add (((ho width).sub hw).mul hh)
    rw [sub_zero] at h
    exact h.congr' (Eventually.of_forall fun i ↦ (corner_step d x (u i)).symm)

end TopologyByExample.OpenProblems.Resolved.CpPi
