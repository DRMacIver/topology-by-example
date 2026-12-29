/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SlowBranches.Cutoff
import Mathlib.Analysis.Normed.Group.FunctionSeries

/-!
# A slowly varying sequence in the cube of node readings

Each coordinate reads the interpolation at the weighted gap to its ancestors,
with a vanishing lower bound chosen from the earlier coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting work directed by Deklan Webster.
-/

open Uniformity Set Filter Topology Function TopologicalSpace

@[expose] public noncomputable section

namespace TopologyByExample.IntervalSplitting.Slow

/-- The ambient cube of all readings. -/
abbrev Cube := Node → unitInterval

/-- Weighted distance from the prescribed readings at the ancestors. -/
def delta (D : Colouring) (t : Node) (v : Iio t.1 → unitInterval) : ℝ :=
  ∑' j, D.weight t.1 j * dist (v j) (t.2 j)

theorem delta_cont (D : Colouring) (t : Node) : Continuous (delta D t) := by
  refine continuous_tsum (fun i ↦ continuous_const.mul
    ((continuous_apply i).dist continuous_const)) (D.summable_weight t.1) ?_
  intro i v
  rw [Real.norm_of_nonneg (mul_nonneg (D.weight_pos _ i).le dist_nonneg)]
  exact mul_le_of_le_one_right (D.weight_pos _ i).le (Colouring.dist_mem_Icc _ _).2

theorem delta_mem (D : Colouring) (t : Node) (v : Iio t.1 → unitInterval) :
    delta D t v ∈ Icc (0 : ℝ) 1 := by
  have h0 (j : Iio t.1) := mul_nonneg (D.weight_pos t.1 j).le
    (dist_nonneg : 0 ≤ dist (v j) (t.2 j))
  have hle (j : Iio t.1) := mul_le_of_le_one_right (D.weight_pos t.1 j).le
    (Colouring.dist_mem_Icc (v j) (t.2 j)).2
  have h := D.summable_weight t.1
  exact ⟨tsum_nonneg h0, ((h.of_nonneg_of_le h0 hle).tsum_le_tsum hle h).trans
    (D.tsum_weight_le _)⟩

theorem delta_gentle (D : Colouring) (t : Node) (v : ℕ → Iio t.1 → unitInterval)
    (hs : ∀ j, Gentle (fun n ↦ v n j)) : Gentle (fun n ↦ delta D t (v n)) := by
  have hv : Tendsto (fun n ↦ (v (n + 1), v n)) atTop (𝓤 (Iio t.1 → unitInterval)) := by
    rw [Pi.uniformity, tendsto_iInf]
    intro j
    rw [tendsto_comap_iff, tendsto_uniformity_iff_dist_tendsto_zero]
    exact hs j
  have h := CompactSpace.uniformContinuous_of_continuous (delta_cont D t)
  exact tendsto_uniformity_iff_dist_tendsto_zero.mp (Tendsto.comp h hv)

open Classical in
/-- Choose the cutoff independently of the new labels. -/
def clipped (g : ℕ → ℝ) (n : ℕ) : ℝ :=
  if h : (∀ m, g m ∈ Icc (0 : ℝ) 1) ∧ Gentle g then
    max ((exists_cutoff h.1 h.2).choose n) (g n)
  else 1

theorem clipped_spec {g : ℕ → ℝ} (hg : ∀ m, g m ∈ Icc (0 : ℝ) 1) (hs : Gentle g) :
    (∀ n, 0 < clipped g n) ∧ (∀ lab, Gentle (fun n ↦ shape lab (clipped g n))) ∧
    ∀ {ι : Type} {u : Filter ι} {m : ι → ℕ} {x : ℝ}, Tendsto m u atTop →
      Tendsto (g ∘ m) u (𝓝 x) → 0 ≤ x → Tendsto (clipped g ∘ m) u (𝓝 x) := by
  have h := (exists_cutoff hg hs).choose_spec
  simp only [comp_def, clipped, dite_eq_left (And.intro hg hs)]
  refine ⟨fun n ↦ lt_max_of_lt_left (h.1 n), h.2.2, ?_⟩
  intro ι u m x hm hx h0
  have hh := (h.2.1.comp hm).max hx
  rw [max_eq_right h0] at hh
  exact hh

variable (D : Colouring)

/-- Read one node using only the earlier levels. -/
def step (i : OmegaOne)
    (prev : ∀ j : OmegaOne, j < i → (Iio j → unitInterval) → ℕ → unitInterval)
    (s : Iio i → unitInterval) (n : ℕ) : unitInterval :=
  shape (D.lab ⟨i, s⟩) (clipped (fun m ↦ delta D ⟨i, s⟩
    (fun j ↦ prev j.val j.property (ancestor ⟨i, s⟩ j).2 m)) n)

/-- Recursive readings organized by level. -/
def rows : ∀ i : OmegaOne, (Iio i → unitInterval) → ℕ → unitInterval :=
  wellFounded_lt.fix (C := fun i ↦ (Iio i → unitInterval) → ℕ → unitInterval) (step D)

/-- The sequence in the ambient cube. -/
def seed (n : ℕ) (t : Node) : unitInterval := rows D t.1 t.2 n

/-- The gap before clipping. -/
def gap (t : Node) (n : ℕ) := delta D t fun j ↦ seed D n (ancestor t j)

theorem seed_eq (n : ℕ) (t : Node) : seed D n t = shape (D.lab t) (clipped (gap D t) n) := by
  unfold seed rows
  rw [wellFounded_lt.fix_eq]
  rfl

theorem seed_gentle (t : Node) : Gentle (fun n ↦ seed D n t) := by
  rcases t with ⟨i, s⟩
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    let t : Node := ⟨i, s⟩
    have hs : Gentle (gap D t) := delta_gentle D t _ fun j ↦
      ih j.val j.property (ancestor t j).2
    simp_rw [seed_eq]
    exact (clipped_spec (fun n ↦ delta_mem D t _) hs).2.1 _

theorem gap_gentle (t : Node) : Gentle (gap D t) :=
  delta_gentle D t _ fun j ↦ seed_gentle D (ancestor t j)

theorem clipped_pos (t : Node) (n : ℕ) : 0 < clipped (gap D t) n :=
  (clipped_spec (fun _ ↦ delta_mem D t _) (gap_gentle D t)).1 n

/-- Readings at lower levels determine the gap, before the current labels are fixed. -/
theorem gap_eq {D' : Colouring} (t : Node) (hn : D.num = D'.num)
    (hl : ∀ u : Node, u.1 < t.1 → D.lab u = D'.lab u) :
    gap D t = gap D' t := by
  rcases t with ⟨i, s⟩
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    let t : Node := ⟨i, s⟩
    change gap D t = gap D' t
    funext n
    unfold gap delta Colouring.weight
    refine tsum_congr fun j ↦ ?_
    have hu : (ancestor t j).1 < i := j.property
    have h := ih j.val j.property (ancestor t j).2 fun u h ↦ hl u (h.trans hu)
    change gap D (ancestor t j) = gap D' (ancestor t j) at h
    dsimp only
    rw [hn, seed_eq, h, hl _ hu, seed_eq]

/-- Limits of the clipped gaps. -/
theorem clipped_tendsto {ι : Type} {u : Filter ι} {m : ι → ℕ} {x : Branch}
    (t : Node) (hm : Tendsto m u atTop)
    (h : ∀ j : Iio t.1, Tendsto (fun i ↦ seed D (m i) (ancestor t j)) u
      (𝓝 (D.read x (ancestor t j)))) :
    Tendsto (clipped (gap D t) ∘ m) u (𝓝 (D.gap x t)) :=
  (clipped_spec (fun _ ↦ delta_mem D t _) (gap_gentle D t)).2.2 hm
    (((delta_cont D t).tendsto _).comp (tendsto_pi_nhds.mpr h)) (D.gap_nonneg _ _)

end TopologyByExample.IntervalSplitting.Slow
