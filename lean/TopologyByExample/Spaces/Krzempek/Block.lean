/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Krzempek.Waves
public import TopologyByExample.Spaces.Krzempek.Fine
public import TopologyByExample.Theorems.SequentialInverseLimit
public import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Topology.UniformSpace.HeineCantor

/-!
# The endpoint block

When choosing a wave frequency, control its error after every earlier
projection. In the resulting inverse limit, the midpoint thread and the
upper endpoint thread become opposite endpoints of arbitrarily fine
interval approximations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Krzempek

open SequentialInverseLimit unitInterval

/-- Choose a sufficiently high frequency for a finite list of composites. -/
theorem exists_frequency (n : ℕ) (g : ℕ → C(J, J)) :
    ∃ N, 0 < N ∧ ∀ x y, chart N x = chart N y →
      ∀ k ≤ n, dist (g k (wave N x)) (g k (wave N y)) < error n := by
  let f (x : J) (i : Fin (n + 1)) := g i.val x
  have hf : Continuous f := continuous_pi fun i ↦ (g _).continuous
  obtain ⟨δ, hδ, hu⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hf) (error n) (error_pos n)
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt hδ
  refine ⟨m + 1, Nat.succ_pos _, fun x y he k hk ↦ ?_⟩
  have h : dist (wave (m + 1) x) (wave (m + 1) y) < δ :=
    (wave_close (Nat.succ_pos m) he).trans_lt (by simpa only [Nat.cast_succ] using hm)
  exact (dist_le_pi_dist (f _) (f _) ⟨k, by omega⟩).trans_lt (hu h)

/-- All earlier composites at a given stage, chosen recursively. -/
def composites : ℕ → ℕ → C(J, J)
  | 0, _ => ContinuousMap.id J
  | n + 1, k =>
    if k ≤ n then (composites n k).comp (wave (exists_frequency n (composites n)).choose)
    else ContinuousMap.id J

/-- The chosen sequence of frequencies. -/
def frequency (n : ℕ) : ℕ := (exists_frequency n (composites n)).choose

/-- The symmetric inverse sequence. -/
def bonds (n : ℕ) : C(J, J) := wave (frequency n)

/-- A block with a distinguished central thread. -/
abbrev Block := Limit (X := fun _ ↦ J) bonds

/-- A compatible metric on a block. -/
abbrev blockMetric : MetricSpace Block := TopologicalSpace.metrizableSpaceMetric _

/-- A coordinate of the block. -/
abbrev coord (n : ℕ) : C(Block, J) := projection (X := fun _ ↦ J) bonds n

@[simp] theorem coord_bonds (x : Block) (n : ℕ) : bonds n (coord (n + 1) x) = coord n x :=
  x.property n

theorem composite_self (k : ℕ) : composites k k = ContinuousMap.id J := by
  cases k with
  | zero => rfl
  | succ k => rw [composites, ite_eq_right (by omega)]

theorem composite_coord {k n : ℕ} (h : k ≤ n) (x : Block) :
    composites n k (coord n x) = coord k x := by
  induction n, h using Nat.le_induction with
  | base => rw [composite_self]; rfl
  | succ n h ih =>
    rw [composites, ite_eq_left h]
    change composites n k (bonds n (coord (n + 1) x)) = _
    rw [coord_bonds, ih]

/-- Endpoint at the constant central thread. -/
def zero : Block := ⟨fun _ ↦ centre, fun _ ↦ wave_centre _⟩

/-- Endpoint at the constant upper thread. -/
def one : Block := ⟨fun _ ↦ high, fun _ ↦ wave_high _⟩

theorem zero_ne_one_block : zero ≠ one := by
  intro h
  exact zero_ne_one (congrArg (fun x : Block ↦ (coord 0 x).val) h : (0 : ℝ) = 1)

/-- Approximating the block from its central endpoint to its upper endpoint. -/
def read (n : ℕ) : C(Block, I) := (chart (frequency n)).comp (coord (n + 1))

@[simp] theorem read_zero (n : ℕ) : read n zero = 0 := chart_centre _
@[simp] theorem read_one (n : ℕ) : read n one = 1 := chart_high _

theorem read_close {n k : ℕ} (hk : k ≤ n) {x y : Block} (h : read n x = read n y) :
    dist (coord k x) (coord k y) < error n := by
  have he := (exists_frequency n (composites n)).choose_spec.2
    (coord (n + 1) x) (coord (n + 1) y) h k hk
  change dist (composites n k (bonds n (coord (n + 1) x)))
    (composites n k (bonds n (coord (n + 1) y))) < error n at he
  rwa [coord_bonds, coord_bonds, composite_coord hk, composite_coord hk] at he

theorem read_fine : letI := blockMetric
    Fine read := by
  let := blockMetric
  intro ε hε
  obtain ⟨m, hm⟩ := finite_control coord (fun _ _ h ↦ Subtype.ext (funext h)) hε
  exact ⟨m, fun _ hn x y he ↦ hm x y fun _ hk ↦
    (read_close (hk.trans hn) he).le.trans (error_anti hn)⟩

end TopologyByExample.Krzempek
