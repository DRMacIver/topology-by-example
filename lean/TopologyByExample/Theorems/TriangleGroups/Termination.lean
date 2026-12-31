/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Game
public import TopologyByExample.Theorems.TriangleGroups.Corners
import Mathlib.Topology.Order.MonotoneConvergence
import Mathlib.Order.WellFounded

/-!
# Termination of the triangle reflection game

Every vertex height decreases weakly along a play. Convergence leaves at
least one wall coordinate positive on a tail, where only a finite group
can act. The sum of the heights decreases strictly, ruling this out.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.TriangleGroups

namespace Signature

variable {t : Signature} {f : ℕ → t.Game}

private theorem converge (hf : ∀ n, t.Step (f n) (f (n + 1))) :
    ∃ x ∈ t.sheet, Tendsto (fun n ↦ (f n).1) atTop (𝓝 x) := by
  let a (i) (n : ℕ) := t.height i (f n).1
  let b (i) := ⨅ n, a i n
  have lim (i) : Tendsto (a i) atTop (𝓝 (b i)) := by
    refine tendsto_atTop_ciInf (antitone_nat_of_succ_le (fun n ↦ (hf n).le i)) ⟨0, ?_⟩
    rintro _ ⟨n, rfl⟩
    exact (height_of_mem (hf n).1 i).le
  let x : Coord := fun i ↦
    (b i - t.co (i + 2) * b (i + 1) - t.co (i + 1) * b (i + 2)) / (-t.gap)
  have ht : Tendsto (fun n ↦ (f n).1) atTop (𝓝 x) := by
    rw [tendsto_pi_nhds]
    intro i
    simp_rw [fun n ↦ t.recover (f n).1 i]
    exact (((lim i).sub (tendsto_const_nhds.mul (lim (i + 1)))).sub
      (tendsto_const_nhds.mul (lim (i + 2)))).div_const _
  exact ⟨x, t.closed_sheet.mem_of_tendsto ht (.of_forall fun n ↦ (hf n).1), ht⟩

private theorem confined (hf : ∀ n, t.Step (f n) (f (n + 1)))
    (i : Fin 3) (N : ℕ) (hN : ∀ n ≥ N, 0 < (f n).1 i) (k : ℕ) :
    (f (N + k)).1 ∈ (fun w ↦ t.act w (f N).1) '' (t.corner i : Set t.W) := by
  induction k with
  | zero => exact ⟨1, Subgroup.one_mem _, t.act_one _⟩
  | succ k ih =>
    obtain ⟨w, hw, he⟩ := ih
    obtain ⟨_, j, hj, hs⟩ := hf (N + k)
    have hn : j ≠ i := fun h ↦ by subst j; exact (hN _ (Nat.le_add_right N k)).not_gt hj
    refine ⟨t.s j * w, Subgroup.mul_mem _ (t.corner_mem hn) hw, ?_⟩
    dsimp only at he ⊢
    rw [t.act_mul, he, ← Nat.add_assoc, hs]
    rfl

/-- Every sequence of legal moves terminates. -/
theorem wellFounded (t : Signature) : WellFounded (Function.swap t.Step) := by
  rw [wellFounded_iff_isEmpty_descending_chain]
  refine ⟨fun ⟨f, hf⟩ ↦ ?_⟩
  change ∀ n, t.Step (f n) (f (n + 1)) at hf
  obtain ⟨x, hx, ht⟩ := converge hf
  obtain ⟨i, hi⟩ := t.has_positive hx
  obtain ⟨N, hN⟩ := eventually_atTop.1
    ((tendsto_pi_nhds.mp ht i).eventually (lt_mem_nhds hi))
  have hd : StrictAnti (fun k ↦ t.total (f (N + k)).1) :=
    strictAnti_nat_of_succ_lt (fun k ↦ (hf (N + k)).lt)
  have hinj : Function.Injective (fun k ↦ (f (N + k)).1) :=
    fun _ _ he ↦ hd.injective (congrArg t.total he)
  exact infinite_of_injective_forall_mem hinj (confined hf i N hN)
    ((t.corner_finite i).image _)

end Signature

end TopologyByExample.TriangleGroups
