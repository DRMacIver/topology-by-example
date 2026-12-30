/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Poles
import Mathlib.Tactic.Linarith

/-!
# The intervals that meet a small neighbourhood

In finite strip coordinates only finitely many blocks are relevant.
The cut intervals in any one block are also locally finite away
from coordinate two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

open Circles

variable {D : Type} [Countable D]

/-- The strip coordinate of a point in a numbered block. -/
def offset (i : D) (u : ℝ) := 8 * (number i : ℝ) + u

theorem nearby (t : ℝ) : ∃ N, ∀ᶠ u in 𝓝 t, ∀ i : D, ∀ s : ℝ,
    -2 ≤ s → offset i s = u → number i < N := by
  obtain ⟨N, hN⟩ := exists_nat_gt (t + 3)
  refine ⟨N, ?_⟩
  filter_upwards [Iio_mem_nhds (show t < t + 1 by linarith)] with u hu i s hs he
  change u < t + 1 at hu
  unfold offset at he
  by_contra! h
  have h' : (N : ℝ) ≤ number i := by exact_mod_cast h
  linarith [Nat.cast_nonneg (α := ℝ) (number i)]

theorem gaps {t : ℝ} (a b : ℝ) (ha : -2 ≤ a)
    (ht : ∀ i : D, t ∉ Icc (offset i a) (offset i b)) :
    ∀ᶠ u in 𝓝 t, ∀ i : D, ∀ s ∈ Icc a b, offset i s ≠ u := by
  obtain ⟨N, hn⟩ := nearby (D := D) t
  have hU : IsClosed (⋃ i ∈ {i : D | number i < N}, Icc (offset i a) (offset i b)) :=
    (few N).isClosed_biUnion (fun _ _ ↦ isClosed_Icc)
  have ht' : t ∈ (⋃ i ∈ {i : D | number i < N}, Icc (offset i a) (offset i b))ᶜ := by
    simp only [mem_compl_iff, mem_iUnion, not_exists]
    exact fun i _ ↦ ht i
  filter_upwards [hn, hU.isOpen_compl.mem_nhds ht'] with u hu hu' i s hs he
  apply hu'
  refine mem_biUnion (show i ∈ {j : D | number j < N} from hu i s (ha.trans hs.1) he) ?_
  rw [← he]
  exact ⟨add_le_add_right hs.1 _, add_le_add_right hs.2 _⟩

theorem cut_gaps {t : ℝ} (ht : t ≠ 2) (hp : ∀ i : D, t ∉ Icc (lower i) (cut i)) :
    ∀ᶠ u in 𝓝 t, ∀ i : D, u ∉ Icc (lower i) (cut i) := by
  rcases ht.lt_or_gt with h | h
  · filter_upwards [Iio_mem_nhds h] with u hu i hi
    exact (show u < 2 from hu).not_ge ((lower_gt i).le.trans hi.1)
  obtain ⟨N, hn⟩ := Route.step_cofinal (show 3 - t < 1 by linarith)
  have hU : IsClosed (⋃ i ∈ {i : D | number i < N}, Icc (lower i) (cut i)) :=
    (few N).isClosed_biUnion (fun _ _ ↦ isClosed_Icc)
  have ht' : t ∈ (⋃ i ∈ {i : D | number i < N}, Icc (lower i) (cut i))ᶜ := by
    simp only [mem_compl_iff, mem_iUnion, not_exists]
    exact fun i _ ↦ hp i
  filter_upwards [Ioi_mem_nhds (show 3 - Route.step N < t by linarith),
    hU.isOpen_compl.mem_nhds ht'] with u hu hu' i hi
  apply hu'
  refine mem_biUnion (show i ∈ {j : D | number j < N} from ?_) hi
  change number i < N
  by_contra! hle
  have hs := Route.step_mono.monotone hle
  exact (show 3 - Route.step N < u from hu).not_ge
    (hi.2.trans (sub_le_sub_left hs _))

end Bands

end TopologyByExample.HalfLineBridges
