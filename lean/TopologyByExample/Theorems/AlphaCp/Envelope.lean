/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCp.Rates
public import Mathlib.Topology.MetricSpace.Pseudo.Defs
import Mathlib.Topology.Order.Lattice
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas

/-!
# Encoding an entire array in a single null sequence

Take the maximum distance from the limit in the first m rows
at column m, capping the error in row i at the ith accuracy.
The sequence is pointwise null. A quasinormal rate on a subsequence
makes the entries in all sufficiently late rows uniformly small
past a cutoff in those columns, separately at each point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.PointwiseFunctionSpace

open SelectionPrinciples

variable {X Y : Type*} [TopologicalSpace X] [PseudoMetricSpace Y]
  {z : PointwiseFunctionSpace X Y} {s : ℕ → ℕ → PointwiseFunctionSpace X Y}

/-- One null sequence for all the rows, with simultaneous estimates
for every subsequence having a common rate. -/
theorem exists_envelope (hs : ∀ i, Tendsto (s i) atTop (𝓝 z)) :
    ∃ f : ℕ → C(X, ℝ), (∀ x, Tendsto (fun m ↦ f m x) atTop (𝓝 0)) ∧
      ∀ φ : ℕ → ℕ, StrictMono φ → QuasiNull (f ∘ φ) →
        ∃ d : ℕ → ℕ, ∀ x, ∀ᶠ i in atTop, ∀ j ≥ d i,
          dist ((s i (φ j)).toFun x) (z.toFun x) < accuracy i := by
  let E (m i : ℕ) (x : X) := min (dist ((s i m).toFun x) (z.toFun x)) (accuracy i)
  have hc (m i) : Continuous (E m i) :=
    ((s i m).toContinuousMap.continuous.dist z.toContinuousMap.continuous).min continuous_const
  let S (m) := Finset.range (m + 1)
  have hm (m) : (S m).Nonempty := ⟨m, Finset.mem_range.mpr (Nat.lt_succ_self _)⟩
  let f (m : ℕ) : C(X, ℝ) := ⟨fun x ↦ (S m).sup' (hm m) (fun i ↦ E m i x),
    Continuous.finset_sup'_apply (f := E m) (hm m) fun i _ ↦ hc m i⟩
  have hlo (i m) (hi : i ≤ m) (x : X) : E m i x ≤ f m x :=
    Finset.le_sup' (fun k ↦ E m k x) (show i ∈ S m from Finset.mem_range.mpr
      (Nat.lt_succ_of_le hi))
  refine ⟨f, fun x ↦ ?_, fun φ hφ hq ↦ ?_⟩
  · refine Metric.tendsto_nhds.mpr fun ε he ↦ ?_
    obtain ⟨N, hn⟩ := (accuracy_tendsto.eventually_lt_const he).exists_forall_of_atTop
    have hsmall : ∀ᶠ m in atTop, ∀ i ∈ Iio N, dist ((s i m).toFun x) (z.toFun x) < ε :=
      (eventually_all_finite (finite_Iio N)).mpr fun i _ ↦ Metric.tendsto_nhds.mp
        (tendsto_pi_nhds.mp (isEmbedding_toFun.tendsto_nhds_iff.mp (hs i)) x) ε he
    filter_upwards [hsmall] with m h
    have h0 : 0 ≤ f m x :=
      (le_min dist_nonneg (accuracy_pos m).le).trans (hlo m m le_rfl x)
    rw [Real.dist_eq, sub_zero, abs_of_nonneg h0]
    refine (Finset.sup'_lt_iff (hm m)).mpr fun i _ ↦ ?_
    rcases lt_or_ge i N with hi | hi
    · exact (min_le_left _ _).trans_lt (h i hi)
    exact (min_le_right _ _).trans_lt (hn i hi)
  obtain ⟨d, hd⟩ := hq.cutoffs accuracy_pos
  refine ⟨fun i ↦ max i (d i), fun x ↦ ?_⟩
  filter_upwards [hd x] with i hi j hj
  obtain ⟨hji, hjd⟩ := max_le_iff.mp hj
  have hle := (hlo i (φ j) (hji.trans (hφ.id_le j)) x).trans (le_abs_self _)
  exact (min_lt_iff.mp (hle.trans_lt (hi j hjd))).resolve_right (lt_irrefl _)

end TopologyByExample.PointwiseFunctionSpace
