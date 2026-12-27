/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.SchurBasic
public import TopologyByExample.Theorems.Banach.Sequence.SchurTests
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Tactic.Linarith

/-!
# The Schur property for arbitrary ℓ¹ sums

A weakly null sequence in an ℓ¹ sum converges in norm if its individual
coordinates do. Baire category applied to the product of the dual unit
balls leaves only finitely many coordinates to control. In particular
an ℓ¹ sum of Schur spaces is Schur.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Metric Filter Topology
open scoped lp

namespace TopologyByExample.Banach

open Schur

variable {ι : Type*} {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)]
  [∀ i, NormedSpace ℝ (E i)]

/-- In an ℓ¹ sum, weak convergence to zero together with norm convergence
to zero in each coordinate implies norm convergence to zero. -/
theorem tendsto_zero_l1_of_weak_of_coord {x : ℕ → lp E 1}
    (hw : ∀ f : lp E 1 →L[ℝ] ℝ, Tendsto (fun n ↦ f (x n)) atTop (𝓝 0))
    (hc : ∀ i, Tendsto (fun n ↦ x n i) atTop (𝓝 0)) : Tendsto x atTop (𝓝 0) := by
  have (i : ι) : CompactSpace (Schur.Ball (E i)) :=
    isCompact_iff_compactSpace.mp (WeakDual.isCompact_closedBall 0 1)
  have : Nonempty (Tests E) := ⟨fun _ ↦ ⟨0, mem_closedBall_zero_iff.mpr
    ((norm_zero (E := StrongDual ℝ _)).le.trans zero_le_one)⟩⟩
  refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  obtain ⟨s, a, N, hN⟩ := exists_finset_of_tendsto_on_pi
    (fun n b ↦ test b (x n)) (fun n ↦ continuous_test (x n))
    (fun b ↦ hw (test b)) (half_pos hε)
  have ht : Tendsto (fun n ↦ ∑ i ∈ s, ‖x n i‖) atTop (𝓝 0) := by
    simpa using tendsto_finsetSum s fun i _ ↦ (hc i).norm
  filter_upwards [eventually_ge_atTop N, ht.eventually_lt_const (by positivity : 0 < ε / 4)]
    with n hn hsmall
  rw [dist_zero_right]
  obtain ⟨b, hb, hle⟩ := exists_test_agree a (x n) s
  linarith only [hN b hb n hn, hsmall, hle]

/-- The Schur property is preserved by arbitrary ℓ¹ sums. -/
theorem hasSchurProperty_l1 (h : ∀ i, HasSchurProperty (E i)) :
    HasSchurProperty (lp E 1) := by
  intro x hx
  exact tendsto_zero_l1_of_weak_of_coord hx fun i ↦
    h i _ fun f ↦ hx (f.comp (lp.evalCLM ℝ E 1 i))

/-- Schur's theorem for real ℓ¹ on an arbitrary set. -/
theorem hasSchurProperty_l1_real (I : Type*) : HasSchurProperty ℓ¹(I, ℝ) :=
  hasSchurProperty_l1 fun _ ↦ hasSchurProperty_real

end TopologyByExample.Banach
