/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TrackSpace.Array
public import TopologyByExample.OpenProblems.Resolved.TrackSpace.Group
import Mathlib.Tactic

/-!
# Small transfers

Enlarge the finite set of tests and send the row number to infinity.
Each distinguished coordinate then changes by a quantity tending
uniformly to zero, and each spare coordinate is eventually fixed.
The limiting motion is the identity even if the target point varies
arbitrarily.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.TrackSpace

variable {X : Type} [TopologicalSpace X]

/-- Finite sets of test functions and row numbers. -/
abbrev Index (X : Type) [TopologicalSpace X] := Finset C(X, ℝ) × ℕ

/-- Shrink the tolerance as the row number increases. -/
def probe (u : Index X) : Test C(X, ℝ) :=
  ⟨u.1, 1 / ((u.2 : ℝ) + 1), by positivity⟩

/-- Increase both the number of tests and the precision. -/
def fine (X : Type) [TopologicalSpace X] : Filter (Index X) := atTop ×ˢ atTop

instance : (fine X).NeBot := by
  classical
  unfold fine
  infer_instance

theorem eventually_sample (f : C(X, ℝ)) : ∀ᶠ u in fine X, f ∈ (probe u).sample := by
  classical
  have h : ∀ᶠ s : Finset C(X, ℝ) in atTop, f ∈ s :=
    (eventually_ge_atTop {f}).mono fun _ hs ↦ hs (Finset.mem_singleton_self f)
  exact tendsto_fst.eventually h

theorem tendsto_bound : Tendsto (fun u : Index X ↦ 2 * (probe u).tol) (fine X) (𝓝 0) := by
  have ht : Tendsto (fun u : Index X ↦ (probe u).tol) (fine X) (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat.comp tendsto_snd
  simpa only [mul_zero] using ht.const_mul 2

variable [CompactSpace X]

/-- The actual motion for the given target and precision. -/
def move (x y : X) (u : Index X) : Arena X ≃ₜ Arena X :=
  transfer (probe u) (x, y, u.2)

theorem move_fixed (x y : X) (u : Index X) (p : Arena X) (j : X × X × ℕ)
    (h : j.2.2 < u.2) (k : ℤ) : (move x y u p).2 j k = p.2 j k := by
  have hj : j ≠ (x, y, u.2) := fun e ↦ h.ne (congrArg (fun j ↦ j.2.2) e)
  simp [move, transfer, shift, toggle, exchange, hj]

theorem tendsto_move (x : X) (y : Index X → X) :
    Tendsto (fun u ↦ move x (y u) u) (fine X) (𝓝 1) := by
  apply tendsto_one
  intro z
  have hp : Tendsto Prod.snd (fine X ×ˢ 𝓝 z) (𝓝 z) := tendsto_snd
  have hi : Tendsto Prod.fst (fine X ×ˢ 𝓝 z) (fine X) := tendsto_fst
  rw [← Prod.mk.eta (p := z)]
  refine Tendsto.prodMk_nhds ?_ ?_
  · refine tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun f ↦
      tendsto_pi_nhds.mpr fun t ↦ ?_)
    have hf := (continuous_entry f t).continuousAt.tendsto.comp hp.fst_nhds
    refine hf.congr_dist (squeeze_zero' (.of_forall fun _ ↦ dist_nonneg) ?_
      (tendsto_bound.comp hi))
    filter_upwards [hi.eventually (eventually_sample f)] with p h
    rw [dist_comm]
    exact (probe p.1).flip_bound (p.2.1, p.2.2 (x, y p.1, p.1.2) 0) h t
  · refine tendsto_pi_nhds.mpr fun j ↦ tendsto_pi_nhds.mpr fun k ↦ ?_
    have hc : Continuous fun p : Arena X ↦ p.2 j k := by fun_prop
    refine (hc.continuousAt.tendsto.comp hp).congr' ?_
    have he : ∀ᶠ u in fine X, j.2.2 < u.2 := tendsto_snd.eventually (eventually_gt_atTop _)
    filter_upwards [hi.eventually he] with p h
    exact (move_fixed x (y p.1) p.1 p.2 j h k).symm

end TopologyByExample.OpenProblems.Resolved.TrackSpace
