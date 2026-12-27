/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionHeights
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames

/-!
# The neighbourhood game on pointwise function spaces

For each finite intersection of past deviation sets, test the next
move on its highest Cantor–Bendixson level. A point witnessing
infinitely many deviations would give a sequence of decreasing
heights.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

namespace Game

variable {K Y : Type*} [TopologicalSpace K] [MetricSpace Y]

/-- Points witnessing a common deviation at a specified threshold. -/
def bad (f : PointwiseFunctionSpace K Y) (j : ℕ) (S : Set (PointwiseFunctionSpace K Y)) : Set K :=
  ⋂ g ∈ S, {x | 1 / (j + 1 : ℝ) ≤ dist (g.toFun x) (f.toFun x)}

theorem bad_closed (f : PointwiseFunctionSpace K Y) (j : ℕ) (S : Set (PointwiseFunctionSpace K Y)) :
    IsClosed (bad f j S) :=
  isClosed_iInter fun g ↦ isClosed_iInter fun _ ↦ isClosed_le continuous_const
    (g.toContinuousMap.continuous.dist f.toContinuousMap.continuous)

/-- Check all thresholds up to n and all subsets of the n previous moves. -/
def move (P : Set K → Set K) (f : PointwiseFunctionSpace K Y) (n : ℕ)
    (t : Fin n → PointwiseFunctionSpace K Y) : Set (PointwiseFunctionSpace K Y) :=
  ⋂ j : Fin (n + 1), ⋂ S : Set (Fin n), ⋂ x ∈ P (bad f j.val (t '' S)),
    {g | dist (g.toFun x) (f.toFun x) < 1 / (j.val + 1 : ℝ)}

theorem move_mem {P : Set K → Set K} (hp : ∀ C, (P C).Finite)
    (f : PointwiseFunctionSpace K Y) (n : ℕ) (t : Fin n → PointwiseFunctionSpace K Y) :
    move P f n t ∈ 𝓝 f := by
  refine iInter_mem.mpr fun j ↦ iInter_mem.mpr fun S ↦
    (biInter_mem (hp _)).mpr fun x _ ↦ ?_
  exact ((continuous_apply x).comp
    PointwiseFunctionSpace.isEmbedding_toFun.continuous).continuousAt.preimage_mem_nhds
      (Metric.ball_mem_nhds _ (by positivity))

/-- After a finite set of rounds the history realises the corresponding set of moves. -/
theorem history {Z : Type*} (s : ℕ → Z) (L : Finset ℕ) {n : ℕ} (hn : L.sup id < n) :
    ∃ S : Set (Fin n), past s n '' S = s '' (L : Set ℕ) := by
  refine ⟨{i | i.val ∈ L}, Subset.antisymm ?_ ?_⟩
  · rintro _ ⟨i, hi, rfl⟩
    exact ⟨i.val, hi, rfl⟩
  rintro _ ⟨i, hi, rfl⟩
  have hle : i ≤ L.sup id := Finset.le_sup (f := id) (show i ∈ L from hi)
  exact ⟨⟨i, hle.trans_lt hn⟩, hi, rfl⟩

end Game

end TopologyByExample.OrdinalFunction
