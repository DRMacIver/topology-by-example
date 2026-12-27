/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Data.Set.Countable
import Mathlib.Data.Finset.Range

/-!
# Removing countably many points from spaces of sequences

In a product of countably many copies of a nontrivial compact Hausdorff
space, every neighbourhood still contains a closed copy of the product
after deleting a countable set. Keep a prescribed initial segment,
avoid one forbidden sequence at each even offset, and use the odd
offsets to record an arbitrary sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Function

namespace TopologyByExample

variable {A X : Type*} [TopologicalSpace A] [Nontrivial A] [CompactSpace A] [T2Space A]

/-- A neighbourhood in a countable power contains a closed copy of
the whole space disjoint from any prescribed countable set. -/
theorem exists_closedEmbedding_sequence_sdiff_countable
    {x : ℕ → A} {U D : Set (ℕ → A)} (hu : U ∈ 𝓝 x) (hd : D.Countable) :
    ∃ f : (ℕ → A) → (ℕ → A), IsClosedEmbedding f ∧ range f ⊆ U \ D := by
  simp only [nhds_pi, Filter.mem_pi'] at hu
  obtain ⟨I, t, htx, htu⟩ := hu
  obtain ⟨N, hN⟩ := Finset.exists_nat_subset_range I
  obtain ⟨d, hD⟩ := countable_iff_exists_subset_range.mp hd
  choose b hb using fun k : ℕ ↦ exists_ne (d k (N + 2 * k))
  let f (y : ℕ → A) (i : ℕ) :=
    if i < N then x i else if (i - N) % 2 = 0 then b ((i - N) / 2) else y ((i - N) / 2)
  have hc : Continuous f := by
    refine continuous_pi fun i ↦ ?_
    simp only [f]
    split_ifs
    · exact continuous_const
    · exact continuous_const
    · exact continuous_apply _
  have hi : Injective f := by
    intro y z he
    funext k
    have e := congrFun he (N + 2 * k + 1)
    simpa only [f, ite_eq_right (show ¬N + 2 * k + 1 < N by omega),
      ite_eq_right (show ¬(N + 2 * k + 1 - N) % 2 = 0 by omega),
      show (N + 2 * k + 1 - N) / 2 = k by omega] using e
  refine ⟨f, hc.isClosedEmbedding hi, ?_⟩
  rintro _ ⟨y, rfl⟩
  refine ⟨htu fun i hi ↦ ?_, fun hy ↦ ?_⟩
  · simpa only [f, ite_eq_left (Finset.mem_range.mp (hN hi))] using mem_of_mem_nhds (htx i)
  · obtain ⟨k, hk⟩ := hD hy
    have e := congrFun hk.symm (N + 2 * k)
    apply hb k
    simpa only [f, ite_eq_right (show ¬N + 2 * k < N by omega),
      ite_eq_left (show (N + 2 * k - N) % 2 = 0 by omega),
      show (N + 2 * k - N) / 2 = k by omega] using e

/-- A closed copy of a countable power contains smaller copies avoiding
countably many points, locally at every point of the original copy. -/
theorem exists_closedEmbedding_in_range_sdiff_countable [TopologicalSpace X]
    {f : (ℕ → A) → X} (hf : IsClosedEmbedding f)
    {x : ℕ → A} {U D : Set X} (hu : U ∈ 𝓝 (f x)) (hd : D.Countable) :
    ∃ g : (ℕ → A) → X, IsClosedEmbedding g ∧ range g ⊆ (range f ∩ U) \ D := by
  obtain ⟨e, he, hm⟩ := exists_closedEmbedding_sequence_sdiff_countable
    (hf.continuous.continuousAt.preimage_mem_nhds hu) (hd.preimage hf.injective)
  refine ⟨f ∘ e, hf.comp he, ?_⟩
  rintro _ ⟨z, rfl⟩
  have h := hm (mem_range_self z)
  exact ⟨⟨mem_range_self _, h.1⟩, h.2⟩

end TopologyByExample
