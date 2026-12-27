/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermPartitions
public import TopologyByExample.Spaces.PointwisePermFence
public import TopologyByExample.Theorems.Refinements

/-!
# Ultraparacompactness of the finitary group

For each cylinder pick a permutation moving only points moved by every
member of the cylinder. Every branch tests only finitely many different
such representatives before reaching a cell in a given open cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

namespace Data

variable (d : Data)

theorem representatives :
    ∃ r : Set d.Space → d.Space,
      ∀ (g : d.Space) (F : Finset d.I),
        r (d.cyl g F) ∈ d.cyl g F ∧ moved (d.act (r (d.cyl g F))) ⊆ moved (d.act g) := by
  have h (C : Set d.Space) : ∃ f : d.Space, ∀ g F, C = d.cyl g F →
      f ∈ C ∧ moved (d.act f) ⊆ moved (d.act g) := by
    by_cases hc : ∃ g F, C = d.cyl g F
    · obtain ⟨g, F, rfl⟩ := hc
      obtain ⟨p, -, hp, ht⟩ := d.approximate g F
      exact ⟨p, fun k S he ↦ ⟨hp, ht k (by rw [he]; exact d.mem_cyl k S)⟩⟩
    exact ⟨1, fun g F he ↦ (hc ⟨g, F, he⟩).elim⟩
  choose r hr using h
  exact ⟨r, fun g F ↦ hr _ g F rfl⟩

theorem finitary_ultraparacompact (h : d.Finitary) : UltraparacompactSpace d.Space := by
  classical
  constructor
  intro U hu hc
  have ht (g : d.Space) : ∃ F, ∃ u ∈ U, d.cyl g F ⊆ u := by
    obtain ⟨u, h, hg⟩ := Refinements.member hc g
    obtain ⟨F, hf⟩ := d.refine ((hu u h).mem_nhds hg)
    exact ⟨F, u, h, hf⟩
  choose D hd using ht
  obtain ⟨r, hr⟩ := d.representatives
  let P : d.Plan := fun C _ ↦ D (r C)
  let Q := fun C : Set d.Space ↦ ∃ u ∈ U, C ⊆ u
  have hq (g : d.Space) : ∃ n, Q (d.cell P g n) := by
    let c (n : ℕ) := r (d.cell P g n)
    have hm (n) : c n ∈ d.cell P g n ∧ c n ∈ d.confined (moved (d.act g)) :=
      hr _ _
    have hn : ¬Function.Injective c := by
      intro h'
      exact (infinite_range_of_injective h') ((d.finite_confined (h g)).subset
        (range_subset_iff.mpr fun n ↦ (hm n).2))
    obtain ⟨n, m, hnm, he⟩ : ∃ n m, n < m ∧ c n = c m := by
      unfold Function.Injective at hn
      push Not at hn
      obtain ⟨i, j, he, hn⟩ := hn
      rcases hn.lt_or_gt with h | h
      · exact ⟨i, j, h, he⟩
      exact ⟨j, i, h, he.symm⟩
    have hm' := d.cell_anti P g (show n + 1 ≤ m from hnm) (hm m).1
    rw [← he] at hm'
    obtain ⟨u, hu, hs⟩ := hd (c n)
    refine ⟨n + 1, u, hu, fun f hf ↦ hs fun x hx ↦ ?_⟩
    exact (d.tested P (le_refl n) hf hx).1.trans (d.tested P (le_refl n) hm' hx).1.symm
  obtain ⟨V, hv, he⟩ := d.partition P Q hq
  refine ⟨fun _ ↦ range V, fun _ ↦ ⟨forall_mem_range.mpr (fun x ↦ (hv x).2.1),
    eq_univ_of_forall (fun x ↦ mem_sUnion.mpr ⟨_, mem_range_self x, (hv x).1⟩),
    forall_mem_range.mpr (fun x ↦ (hv x).2.2)⟩, ?_⟩
  rintro z _ ⟨⟨x, rfl⟩, hx⟩ _ ⟨⟨y, rfl⟩, hy⟩
  exact (he _ _ hx).symm.trans (he _ _ hy)

end Data

end TopologyByExample.PointwisePerm
