/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4445.Comb
import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Topology.Piecewise
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Superstability and stability at a point of a zero-dimensional metric space

A nondegenerate connected parameter cannot move a point through a totally disconnected
target. At a nonisolated point of a zero-dimensional metric space, one can nevertheless
perturb the identity uniformly by collapsing a small clopen neighborhood to another
point in it. The Cantor space supplies a compact example. The separate comb construction
gives a counterexample to the catalogue's Houston Problem 44 even among planar continua.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Metric Topology Filter
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4445

/-- Every point of a totally disconnected space is superstable. -/
theorem not_pseudoUnstable {X : Type} [TopologicalSpace X] [TotallyDisconnectedSpace X]
    (p : X) : ¬ IsPseudoUnstablePoint p := by
  rintro ⟨C, t, a, F, hC, hF, ha, hmiss⟩
  have : Nontrivial C := hC.1.1
  have : ConnectedSpace C := hC.1.2.2.1
  obtain ⟨b, hba⟩ := exists_ne a
  have heq := TotallyDisconnectedSpace.eq_of_continuous (fun c : C => F (p, c))
    (hF.comp (continuous_const.prodMk continuous_id)) b a
  exact hmiss p b hba (heq.trans (ha p))

/-- In a zero-dimensional metric space, instability of the identity is equivalent to
nonisolation. -/
theorem unstable_iff_not_isOpen {X : Type} [MetricSpace X] [ZeroDimensionalSpace X] (p : X) :
    IsUnstableMapAt (id : X → X) p ↔ ¬ IsOpen ({p} : Set X) := by
  classical
  constructor
  · rintro ⟨_, h⟩ hsing
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 hsing p (mem_singleton p)
    obtain ⟨g, _, hclose, hmiss⟩ := h r hr
    exact hmiss ⟨p, hball (mem_ball'.2 (hclose p))⟩
  · intro hp
    refine ⟨continuous_id, fun ε hε => ?_⟩
    obtain ⟨V, hV, hpV, hsub⟩ := exists_isClopen_mem_of_isOpen isOpen_ball
      (mem_ball_self (half_pos hε) : p ∈ ball p (ε / 2))
    obtain ⟨q, hqV, hqp⟩ : ∃ q ∈ V, q ≠ p := by
      by_contra! hall
      exact hp ((Subset.antisymm (fun x hx => hall x hx) (singleton_subset_iff.2 hpV)) ▸ hV.isOpen)
    refine ⟨V.piecewise (fun _ => q) id, Continuous.piecewise (by simp [hV.frontier_eq])
      continuous_const continuous_id, ?_, ?_⟩
    · intro x
      by_cases hx : x ∈ V
      · rw [piecewise_eq_of_mem _ _ _ hx]
        have hx' : dist x p < ε / 2 := hsub hx
        have hq' : dist q p < ε / 2 := hsub hqV
        exact (dist_triangle_right x q p).trans_lt (by linarith)
      · simpa [piecewise, hx] using hε
    · rintro ⟨x, hx⟩
      by_cases hv : x ∈ V
      · exact hqp (by simpa [piecewise, hv] using hx)
      · have he : x = p := by simpa [piecewise, hv] using hx
        exact hv (he ▸ hpV)

section Cantor

/-- A compatible metric on Cantor space. -/
noncomputable local instance cantorMetric : MetricSpace (ℕ → Bool) :=
  TopologicalSpace.metrizableSpaceMetric _

/-- On the compact Cantor space every point is superstable and unstable. -/
theorem cantor_counterexample : CompactSpace (ℕ → Bool) ∧
    ∀ p : ℕ → Bool, ¬ IsPseudoUnstablePoint p ∧ IsUnstableMapAt id p := by
  refine ⟨inferInstance, fun p => ⟨not_pseudoUnstable p, (unstable_iff_not_isOpen p).2 ?_⟩⟩
  intro hp
  let s (n : ℕ) := Function.update p n (!(p n))
  have hs : Tendsto s atTop (𝓝 p) := by
    refine tendsto_pi_nhds.2 fun k => tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop k] with n hn
    simp [s, Function.update_of_ne hn.ne]
  obtain ⟨n, hn⟩ := (hs.eventually (hp.mem_nhds (mem_singleton p))).exists
  have he : s n = p := hn
  simpa [s] using congrFun he n

end Cantor

/-- The limiting tooth of the comb disproves the assertion even among planar metric continua. -/
theorem disproved : ¬ KuperbergSuperstableImpliesStableMetric :=
  fun h => h CombSpace Comb.midpoint Comb.superstable Comb.unstable

end TopologyByExample.OpenProblems.Solutions.TbeOp4445
