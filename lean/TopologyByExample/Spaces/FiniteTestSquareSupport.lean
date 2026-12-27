/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestHull
public import TopologyByExample.Spaces.FiniteTestBasis

/-!
# A countable set of tests for a diagonal neighbourhood

A single sampled patch can be made to meet both of two prescribed
patches at tips agreeing on the selected countable set of columns.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Filter Topology

variable (D : Data)

open Space

theorem square_patches {U : Set (D.Space × D.Space)}
    (ho : IsOpen U) (hd : diagonal D.Space ⊆ U) (y : D.Y) :
    ∃ J k, D.patch y J k ×ˢ D.patch y J k ⊆ U := by
  have hm : (tip y, tip y) ∈ U := hd rfl
  obtain ⟨V, hv, W, hw, h⟩ := mem_nhds_prod_iff.mp (ho.mem_nhds hm)
  obtain ⟨J, k, hp⟩ := D.patch_subset_nhds (inter_mem hv hw)
  exact ⟨J, k, fun _ hs ↦ h ⟨(hp hs.1).1, (hp hs.2).2⟩⟩

variable {D}

theorem SmallColumns.support (hc : D.SmallColumns) {U : Set (D.Space × D.Space)}
    (ho : IsOpen U) (hd : diagonal D.Space ⊆ U) :
    ∃ L : Set D.I, L.Countable ∧ ∀ x y,
      (∀ i ∈ L, D.label i x = D.label i y) → (tip x, tip y) ∈ closure U := by
  choose h k hh using D.square_patches ho hd
  obtain ⟨L, hl, hs⟩ := hc.hull h univ
  refine ⟨L, hl, fun x y he ↦ mem_closure_iff_nhds.mpr fun O hO ↦ ?_⟩
  obtain ⟨V, hv, W, hw, hu⟩ := mem_nhds_prod_iff.mp hO
  obtain ⟨J, j, hj⟩ := D.patch_subset_nhds hv
  obtain ⟨K, l, hl⟩ := D.patch_subset_nhds hw
  let H := ((↑J : Set D.I) ∪ ↑K) ∩ L
  have hf : H.Finite := (J.finite_toSet.union K.finite_toSet).inter_of_left _
  obtain ⟨t, _, ht, he'⟩ := hs H hf inter_subset_right x x (mem_univ x) (fun _ _ _ ↦ rfl)
  have hn : ¬ D.Conflict t x (h t) J := by
    rintro ⟨i, hi, hi', hne⟩
    exact hne (he' i ⟨Or.inl hi', ht hi⟩ hi)
  have hn' : ¬ D.Conflict t y (h t) K := by
    rintro ⟨i, hi, hi', hne⟩
    exact hne ((he' i ⟨Or.inr hi', ht hi⟩ hi).trans (he i (ht hi)))
  obtain ⟨p, hp, hp'⟩ := not_disjoint_iff.mp
    (mt (D.disjoint_iff (k := k t) (l := j)).mp hn)
  obtain ⟨q, hq, hq'⟩ := not_disjoint_iff.mp
    (mt (D.disjoint_iff (k := k t) (l := l)).mp hn')
  exact ⟨(p, q), hu ⟨hj hp', hl hq'⟩, hh t ⟨hp, hq⟩⟩

end TopologyByExample.FiniteTests.Data
