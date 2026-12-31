/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoBisequential
public import TopologyByExample.Theorems.AlphaTwoTests
import all TopologyByExample.Theorems.AlphaTwoPointwise
import Mathlib.Topology.MetricSpace.Pseudo.Pi

/-!
# Two-value tests give Ramsey triangles

Test the simultaneous errors in the first finitely many rows, comparing
each to its own limit. Apply the fourth α-property and thin recursively,
choosing each column beyond the last row controlled by the test. The
indices so chosen are also used as the row indices of the triangle.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace Metric

namespace TopologyByExample

namespace Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Ramsey selection passes to subspaces and induced topologies. -/
theorem Ramsey.inducing (h : Ramsey Y) {f : X → Y} (hf : IsInducing f) : Ramsey X := by
  intro x s y hs hy
  obtain ⟨M, hi, hm⟩ := h (f x) (fun n ↦ f ∘ s n) (f ∘ y)
    (fun n ↦ hf.tendsto_nhds_iff.mp (hs n)) (hf.tendsto_nhds_iff.mp hy)
  refine ⟨M, hi, fun V hv ↦ ?_⟩
  rw [hf.nhds_eq_comap] at hv
  obtain ⟨U, hu, hs⟩ := mem_comap.mp hv
  obtain ⟨k, hk⟩ := hm U hu
  exact ⟨k, fun i hi j hj hki hij ↦ hs (hk i hi j hj hki hij)⟩

end Alpha

namespace PointwiseFunctionSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
variable {Z : Type*} [PseudoMetricSpace Z]

/-- The filter on pairs of indices whose first index tends to infinity. -/
private def tailFilter : Filter (ℕ × ℕ) := comap Prod.fst atTop

/-- A sequence of triangles, parametrized by the earlier index and
the gap before the next index, suffices for the Ramsey condition. -/
private theorem of_tail {W : Type*} [TopologicalSpace W] {w : W}
    {s : ℕ → ℕ → W} {u : ℕ → ℕ} (hu : StrictMono u)
    (ht : Tendsto (fun q : ℕ × ℕ ↦ s (u q.1) (u (q.1 + q.2 + 1))) tailFilter (𝓝 w)) :
    ∃ M : Set ℕ, M.Infinite ∧ ∀ V ∈ 𝓝 w, ∃ k : ℕ,
      ∀ i ∈ M, ∀ j ∈ M, k < i → i < j → s i j ∈ V := by
  refine ⟨range u, infinite_range_of_injective hu.injective, fun V hv ↦ ?_⟩
  obtain ⟨S, hS, hs⟩ := mem_comap.mp (ht hv)
  obtain ⟨k, hk⟩ := eventually_atTop.1 (eventually_mem_set.mpr hS)
  refine ⟨u k, ?_⟩
  rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hka hab
  have hl := hu.lt_iff_lt.mp hab
  have he : a + (b - a - 1) + 1 = b := by omega
  have hg : s (u a) (u (a + (b - a - 1) + 1)) ∈ V :=
    hs (a := (a, b - a - 1)) (hk a (hu.lt_iff_lt.mp hka).le)
  rwa [he] at hg

/-- If one target can test simultaneous distances in another target,
the fourth α-property for the testing space gives Ramsey selection
for the other space. -/
theorem ramsey_of_tests {a b : Y} {U : Set Y} (ha : U ∈ 𝓝 a) (hb : b ∉ U)
    (ht : Tests X Z a b) [Alpha.Space .four (PointwiseFunctionSpace X Y)] :
    Alpha.Ramsey (PointwiseFunctionSpace X Z) := by
  intro f s y hs hy
  let F (n m : ℕ) (x : X) (i : Fin (n + 1)) := (s i.val (n + 1 + m)).toFun x
  let G (n : ℕ) (x : X) (i : Fin (n + 1)) := (y i.val).toFun x
  have hf (n m) : Continuous (F n m) := continuous_pi fun i ↦
    (s i.val (n + 1 + m)).toContinuousMap.continuous
  have hg (n) : Continuous (G n) := continuous_pi fun i ↦ (y i.val).toContinuousMap.continuous
  let r (n : ℕ) : ℝ := 1 / (n + 1)
  have hr (n) : 0 < r n := by unfold r; positivity
  have hzero : Tendsto (fun n ↦ 2 * r n) atTop (𝓝 0) := by
    simpa only [mul_zero] using tendsto_const_nhds (x := (2 : ℝ)) |>.mul
      tendsto_one_div_add_atTop_nhds_zero_nat
  choose p hp hq using fun n m ↦ ht (n + 1) (F n m) (G n) (hf n m) (hg n) (r n) (hr n)
  let c : PointwiseFunctionSpace X Y := ⟨ContinuousMap.const X a⟩
  have hlim (n) : Tendsto (p n) atTop (𝓝 c) := by
    refine isEmbedding_toFun.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun x ↦ ?_)
    have hshift : Tendsto (fun m : ℕ ↦ n + 1 + m) atTop atTop :=
      tendsto_atTop_mono (fun m ↦ Nat.le_add_left m (n + 1)) tendsto_id
    have h : Tendsto (fun m ↦ F n m x) atTop (𝓝 (G n x)) := tendsto_pi_nhds.mpr fun i ↦
      (tendsto_pi_nhds.mp (isEmbedding_toFun.tendsto_nhds_iff.mp (hs i.val)) x).comp hshift
    refine (tendsto_const_nhds (x := a)).congr' ?_
    filter_upwards [Metric.tendsto_nhds.mp h _ (hr n)] with m hm
    exact (hp n m x hm.le).symm
  obtain ⟨i, j, hi, hj⟩ := Alpha.sequence_diagonal hlim
  let u (n : ℕ) := Nat.rec (motive := fun _ ↦ ℕ) 0 (fun _ k ↦ i k + 1 + j k) n
  have hu : StrictMono u := strictMono_nat_of_lt_succ fun n ↦
    ((hi.id_le (u n)).trans_lt (Nat.lt_succ_self _)).trans_le (Nat.le_add_right _ _)
  refine of_tail hu (isEmbedding_toFun.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun x ↦ ?_))
  have huv : ∀ᶠ n in atTop, (p (i n) (j n)).toFun x ∈ U :=
    (tendsto_pi_nhds.mp (isEmbedding_toFun.tendsto_nhds_iff.mp hj) x).eventually ha
  have hd : Tendsto (fun q : ℕ × ℕ ↦ u (q.1 + q.2)) tailFilter atTop :=
    hu.tendsto_atTop.comp (tendsto_atTop_mono (fun q ↦ Nat.le_add_right q.1 q.2)
      (show Tendsto Prod.fst tailFilter atTop from tendsto_comap))
  have hyx := (tendsto_pi_nhds.mp (isEmbedding_toFun.tendsto_nhds_iff.mp hy) x).comp
    (hu.tendsto_atTop.comp (show Tendsto Prod.fst tailFilter atTop from tendsto_comap))
  refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  have hε' := half_pos hε
  filter_upwards [hd.eventually huv, ((hzero.comp hi.tendsto_atTop).comp hd).eventually
    (gt_mem_nhds hε'), Metric.tendsto_nhds.mp hyx _ hε'] with q hq' he hy'
  let k := u (q.1 + q.2)
  have hl : u q.1 ≤ i k := (hu.monotone (Nat.le_add_right _ _)).trans (hi.id_le _)
  have hdist : dist (F (i k) (j k) x) (G (i k) x) < 2 * r (i k) := by
    by_contra! hbig
    exact hb ((hq _ _ _ hbig) ▸ (show (p (i k) (j k)).toFun x ∈ U from hq'))
  have hd' := (dist_le_pi_dist (F (i k) (j k) x) (G (i k) x)
    ⟨u q.1, Nat.lt_succ_of_le hl⟩).trans_lt (hdist.trans he)
  exact (dist_triangle _ ((y (u q.1)).toFun x) _).trans_lt
    ((add_lt_add hd' hy').trans_eq (add_halves ε))

end PointwiseFunctionSpace

end TopologyByExample
