/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorUltrafilter.Motions
public import TopologyByExample.Theorems.CantorUltrafilter.Dense
public import TopologyByExample.Theorems.CantorUltrafilter.Permute
import TopologyByExample.Spaces.SparseTwin003

/-!
# Countable dense homogeneity for ultrafilter closed extensions

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CantorUltrafilter

open UltrafilterClosedExtension

variable {R : Type*} [TopologicalSpace R] {u : Ultrafilter ℕ}

/-- Two dense sets have a large common part with infinitely many
other common points. -/
theorem shared (hu : (u : Filter ℕ) ≤ cofinite) {A B : Set (UltrafilterClosedExtension R u)}
    (ha : Dense A) (hb : Dense B) :
    ∃ J ⊆ A ∩ B, inr ⁻¹' J ∈ u ∧ ((A ∩ B) \ J).Infinite := by
  let D := inr ⁻¹' (A ∩ B)
  have hd : D ∈ u := inter_mem ((dense_iff _).mp ha) ((dense_iff _).mp hb)
  have hi : D.Infinite := by
    intro hf
    have hc : Dᶜ ∈ u := hu (mem_cofinite.mpr (by rwa [compl_compl]))
    exact Ultrafilter.compl_mem_iff_notMem.mp hc hd
  obtain ⟨S, hs, hi, hn⟩ := exists_infinite_subset_notMem hi u
  refine ⟨inr '' (D \ S), image_subset_iff.mpr sdiff_subset, ?_, ?_⟩
  · rw [preimage_image_eq _ inr_injective]
    exact inter_mem hd (Ultrafilter.compl_mem_iff_notMem.mpr hn)
  refine (hi.image inr_injective.injOn).mono ?_
  rintro _ ⟨n, h, rfl⟩
  refine ⟨hs h, ?_⟩
  rintro ⟨m, hm, he⟩
  exact hm.2 (inr_injective he ▸ h)

theorem cdh (hu : (u : Filter ℕ) ≤ cofinite) [Uncountable R] [DiscreteTopology R] :
    CountableDenseHomogeneousSpace (UltrafilterClosedExtension R u) := by
  have : Uncountable (UltrafilterClosedExtension R u) :=
    ⟨fun _ ↦ not_countable (inl_injective (F := u) (R := R)).countable⟩
  constructor
  intro A B ha hd hb he
  obtain ⟨J, hj, hj', hi⟩ := shared hu hd he
  obtain ⟨e, h, hf⟩ := match_sets ha hb (hj.trans inter_subset_left)
    (hj.trans inter_subset_right) (hi.mono (sdiff_subset_sdiff_left inter_subset_left))
    (hi.mono (sdiff_subset_sdiff_left inter_subset_right))
  exact ⟨permute e (mem_of_superset hj' fun _ h ↦ hf _ h), h⟩

/-- The uncountable discrete remainders are exactly those giving
countable dense homogeneous extensions. -/
theorem cdh_iff (hu : (u : Filter ℕ) ≤ cofinite) :
    CountableDenseHomogeneousSpace (UltrafilterClosedExtension R u) ↔
      Uncountable R ∧ DiscreteTopology R := by
  refine ⟨fun _ ↦ ⟨large_of_cdh hu, discrete_of_cdh (u := u)⟩, ?_⟩
  rintro ⟨_, _⟩
  exact cdh hu

end TopologyByExample.CantorUltrafilter
