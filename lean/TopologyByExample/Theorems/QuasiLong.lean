/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiTransfers
public import TopologyByExample.Spaces.LongLine
import Mathlib.Tactic.Linarith

/-!
# Quasi-metrics on long orders

In a conditionally complete linear order with no last point where every
sequence is bounded above, each neighbourhood assignment contains arbitrarily
long left intervals with a fixed lower endpoint. Apply this to forward balls
at countably many scales. Some point belongs to arbitrarily small balls
centred arbitrarily far above it. Choosing the centres in increasing order
gives a limit strictly above the point with zero directed distance to it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter

namespace TopologyByExample

section

variable {X : Type*} [ConditionallyCompleteLinearOrder X] [Nonempty X] [NoMaxOrder X]
  [TopologicalSpace X] [OrderTopology X]

private theorem unbounded_left_intervals (hb : ∀ s : Set X, s.Countable → BddAbove s)
    (U : X → Set X) (hu : ∀ x, U x ∈ 𝓝 x) :
    ∃ a, ∀ b : X, ∃ y > b, Ioc a y ⊆ U y := by
  by_contra! h
  choose f hf using h
  have step (x : X) : ∃ y, x < y ∧ f x < y := by
    obtain ⟨y, hy⟩ := exists_gt (max x (f x))
    exact ⟨y, max_lt_iff.mp hy⟩
  choose g hg using step
  let u : ℕ → X := Nat.rec (Classical.arbitrary X) (fun _ x ↦ g x)
  have hm : StrictMono u := strictMono_nat_of_lt_succ fun n ↦ (hg (u n)).1
  have hbd := hb _ (countable_range u)
  let y := ⨆ n, u n
  have hy : (Iio y).Nonempty := ⟨u 0, (hm Nat.zero_lt_one).trans_le (le_ciSup hbd 1)⟩
  obtain ⟨z, hz, hs⟩ := exists_Ioc_subset_of_mem_nhds (hu y) hy
  obtain ⟨n, hn⟩ := exists_lt_of_lt_ciSup hz
  have hlt : f (u n) < y := (hg (u n)).2.trans_le (le_ciSup hbd (n + 1))
  exact hf _ _ hlt ((Ioc_subset_Ioc_left hn.le).trans hs)

/-- In a quasi-metrizable conditionally complete linear order without a last point
some countable subset must be unbounded above. -/
theorem not_quasiMetrizable_of_bddAbove_of_countable
    (hb : ∀ s : Set X, s.Countable → BddAbove s) : ¬ QuasiMetrizableSpace X := by
  rintro ⟨q⟩
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have hr (n : ℕ) : 0 < r n := by unfold r; positivity
  choose a ha using fun n ↦ unbounded_left_intervals hb (fun x ↦ {y | q.d x y < r n})
    (fun x ↦ (q.basis x).mem_of_mem (hr n))
  obtain ⟨b, hb'⟩ := hb _ (countable_range a)
  obtain ⟨c, hc⟩ := exists_gt b
  have step (n : ℕ) (x : X) : ∃ y, x < y ∧ q.d y c < r n := by
    obtain ⟨y, hy, hs⟩ := ha n (max x c)
    exact ⟨y, (max_lt_iff.mp hy).1, hs ⟨(hb' (mem_range_self n)).trans_lt hc,
      (max_lt_iff.mp hy).2.le⟩⟩
  choose f hf using step
  let u : ℕ → X := Nat.rec c f
  have hm : StrictMono u := strictMono_nat_of_lt_succ fun n ↦ (hf n (u n)).1
  have hbd := hb _ (countable_range u)
  let y := ⨆ n, u n
  have hy : c < y := (hm Nat.zero_lt_one).trans_le (le_ciSup hbd 1)
  obtain ⟨ε, he, he'⟩ := (q.basis y).mem_iff.mp (Ioi_mem_nhds hy)
  have hlim : Tendsto u atTop (𝓝 y) := tendsto_atTop_ciSup hm.monotone hbd
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hlim.eventually
    ((q.basis y).mem_of_mem (half_pos he)))
  obtain ⟨m, hm'⟩ := exists_nat_one_div_lt (half_pos he)
  let n := max N m
  have h₁ : q.d y (u (n + 1)) < ε / 2 :=
    hN (n + 1) ((le_max_left N m).trans (Nat.le_succ _))
  have h₂ : q.d (u (n + 1)) c < r n := (hf n (u n)).2
  have h₃ : r n < ε / 2 := by
    refine lt_of_le_of_lt (one_div_le_one_div_of_le (by positivity) ?_) hm'
    exact add_le_add_left (Nat.cast_le.mpr (le_max_right N m)) _
  have hd : q.d y c < ε := by linarith [q.triangle y (u (n + 1)) c]
  exact (lt_irrefl c) (he' hd)

end

/-- The countable ordinals with their order topology admit no compatible quasi-metric. -/
theorem OmegaOne.not_quasiMetrizable : ¬ QuasiMetrizableSpace OmegaOne :=
  not_quasiMetrizable_of_bddAbove_of_countable fun _ ↦ bddAbove_of_countable

/-- The long ray admits no compatible quasi-metric. -/
theorem LongRay.not_quasiMetrizable : ¬ QuasiMetrizableSpace LongRay :=
  not_quasiMetrizable_of_bddAbove_of_countable fun _ ↦ bddAbove_of_countable

/-- The open long ray admits no compatible quasi-metric. -/
theorem OpenLongRay.not_quasiMetrizable : ¬ QuasiMetrizableSpace OpenLongRay :=
  not_quasiMetrizable_of_bddAbove_of_countable fun _ ↦ bddAbove_of_countable

/-- The long line admits no compatible quasi-metric. -/
theorem LongLine.not_quasiMetrizable : ¬ QuasiMetrizableSpace LongLine :=
  not_quasiMetrizable_of_bddAbove_of_countable fun _ hs ↦ (bddAbove_bddBelow_of_countable hs).1

/-- The closed long ray contains the long ray as an open subspace. -/
theorem ClosedLongRay.not_quasiMetrizable : ¬ QuasiMetrizableSpace (OnePoint LongRay) :=
  fun h ↦ LongRay.not_quasiMetrizable (h.of_embedding OnePoint.isOpenEmbedding_coe.isEmbedding)

end TopologyByExample
