/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.IntermediateValue

/-!
# A compact countable transversal for pairwise intersecting real intervals

A bounded family of pairwise intersecting nonempty real intervals has a common
point in their closures. A two-sided convergent sequence through that point
then meets every nontrivial interval in the family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.Conj5ClosedCoreMap

/-- Pairwise intersecting bounded real intervals have a common point in their closures. -/
theorem exists_common_closure {ι : Type*} [Nonempty ι] (s : ι → Set ℝ) {a b : ℝ}
    (hconn : ∀ i, IsPreconnected (s i)) (hne : ∀ i, (s i).Nonempty)
    (hbound : ∀ i, s i ⊆ Icc a b)
    (hinter : ∀ i j, (s i ∩ s j).Nonempty) :
    ∃ c : ℝ, ∀ i, c ∈ closure (s i) := by
  let K (i : ι) := closure (s i)
  have hKbound (i : ι) : K i ⊆ Icc a b := closure_minimal (hbound i) isClosed_Icc
  have hKne (i : ι) : (K i).Nonempty := (hne i).mono subset_closure
  have hKbelow (i : ι) : BddBelow (K i) := ⟨a, fun _ hx ↦ (hKbound i hx).1⟩
  have hKabove (i : ι) : BddAbove (K i) := ⟨b, fun _ hx ↦ (hKbound i hx).2⟩
  have hlo (i : ι) : sInf (K i) ∈ K i := isClosed_closure.csInf_mem (hKne i) (hKbelow i)
  have hhi (i : ι) : sSup (K i) ∈ K i := isClosed_closure.csSup_mem (hKne i) (hKabove i)
  let L := range fun i ↦ sInf (K i)
  have hLne : L.Nonempty := range_nonempty _
  have hLabove : BddAbove L := ⟨b, by
    rintro x ⟨i, rfl⟩
    exact (hKbound i (hlo i)).2⟩
  refine ⟨sSup L, fun i ↦ (hconn i).closure.Icc_subset (hlo i) (hhi i) ⟨?_, ?_⟩⟩
  · exact le_csSup hLabove (mem_range_self i)
  · apply csSup_le hLne
    rintro x ⟨j, rfl⟩
    obtain ⟨z, hzj, hzi⟩ := hinter j i
    exact (csInf_le (hKbelow j) (subset_closure hzj)).trans
      (le_csSup (hKabove i) (subset_closure hzi))

/-- A compact countable two-sided sequence meets every nontrivial real interval whose
closure contains its limit. -/
theorem exists_compact_countable_transversal (c : ℝ) :
    ∃ L : Set ℝ, IsCompact L ∧ L.Countable ∧
      ∀ s : Set ℝ, IsPreconnected s → s.Nontrivial → c ∈ closure s → (s ∩ L).Nonempty := by
  let plus (n : ℕ) := c + 1 / ((n : ℝ) + 1)
  let minus (n : ℕ) := c - 1 / ((n : ℝ) + 1)
  have hp : Filter.Tendsto plus Filter.atTop (𝓝 c) := by
    simpa only [add_zero] using
      tendsto_const_nhds.add (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  have hm : Filter.Tendsto minus Filter.atTop (𝓝 c) := by
    simpa only [sub_zero] using
      tendsto_const_nhds.sub (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  let L := insert c (range plus) ∪ insert c (range minus)
  refine ⟨L, hp.isCompact_insert_range.union hm.isCompact_insert_range,
    ((countable_range plus).insert c).union ((countable_range minus).insert c), ?_⟩
  intro s hsc hsn hcl
  obtain ⟨x, hx, hxc⟩ := hsn.exists_ne c
  rcases lt_or_gt_of_ne hxc with hxc | hcx
  · obtain ⟨n, hn⟩ := (hm.eventually (eventually_gt_nhds hxc)).exists
    have hmc : minus n < c := sub_lt_self c (by positivity)
    obtain ⟨y, hy, hys⟩ := mem_closure_iff.mp hcl (Ioi (minus n)) isOpen_Ioi hmc
    exact ⟨minus n, hsc.Icc_subset hx hys ⟨hn.le, hy.le⟩,
      Or.inr (mem_insert_of_mem _ (mem_range_self n))⟩
  · obtain ⟨n, hn⟩ := (hp.eventually (eventually_lt_nhds hcx)).exists
    have hcp : c < plus n := lt_add_of_pos_right c (by positivity)
    obtain ⟨y, hy, hys⟩ := mem_closure_iff.mp hcl (Iio (plus n)) isOpen_Iio hcp
    exact ⟨plus n, hsc.Icc_subset hys hx ⟨hy.le, hn.le⟩,
      Or.inl (mem_insert_of_mem _ (mem_range_self n))⟩

/-- A bounded pairwise intersecting family of nontrivial intervals has a compact countable
set meeting each interval. -/
theorem exists_compact_countable_meeting_intervals {ι : Type*} [Nonempty ι]
    (s : ι → Set ℝ) {a b : ℝ} (hconn : ∀ i, IsPreconnected (s i))
    (hne : ∀ i, (s i).Nontrivial) (hbound : ∀ i, s i ⊆ Icc a b)
    (hinter : ∀ i j, (s i ∩ s j).Nonempty) :
    ∃ L : Set ℝ, IsCompact L ∧ L.Countable ∧ ∀ i, (s i ∩ L).Nonempty := by
  obtain ⟨c, hc⟩ := exists_common_closure s hconn (fun i ↦ (hne i).nonempty) hbound hinter
  obtain ⟨L, hLc, hLn, hL⟩ := exists_compact_countable_transversal c
  exact ⟨L, hLc, hLn, fun i ↦ hL (s i) (hconn i) (hne i) (hc i)⟩

end TopologyByExample.Conj5ClosedCoreMap
