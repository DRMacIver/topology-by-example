/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FrechetGroups.Metric
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Resolved.RecentProgress2Part02

/-!
# Convergent sequences in Fréchet–Urysohn groups

A countable family of sequences together with their common limit fits in a metrizable
subspace. This gives the α₁ property under Malykhin's principle.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

/-- Under Malykhin's principle, every Hausdorff Fréchet–Urysohn group is α₁. -/
public theorem Malykhin.alpha1 (h : Malykhin) {G : Type} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] [FrechetUrysohnSpace G] :
    RecentProgress2.IsAlpha1Space G := by
  apply Solutions.TbeOp0473.alpha1_of_countable_neighborhoods
  intro x C hC
  have : MetrizableSpace (insert x C : Set G) :=
    h.metrizable_of_isSeparable (hC.insert x).isSeparable
  have : (𝓝[insert x C] x).IsCountablyGenerated := by
    rw [nhdsWithin_eq_map_subtypeVal (mem_insert x C)]
    infer_instance
  have he : 𝓝[C] x = 𝓝[insert x C] x ⊓ 𝓟 C := by
    rw [← nhdsWithin_inter', inter_eq_right.mpr (subset_insert x C)]
  rw [he]
  infer_instance

/-- The α₁ conclusion for countably compact Fréchet–Urysohn groups. -/
public theorem op1571 (h : Malykhin) :
    RecentProgress2.ShakhmatovCountablyCompactFrechetGroupIsAlpha1 := by
  intro G _ _ _ _ _ _
  exact h.alpha1

/-- A sequence containing tails of all the given infinite-range sequences has infinite
intersection with each of their ranges. In particular the proposed failure of α₃ is
impossible under Malykhin's principle. -/
public theorem op679 (h : Malykhin) :
    ¬ PearlTopologyProceedings1.PearlL15FrechetGroupNotAlphaThreeZfc := by
  rintro ⟨G, g, t, hg, ht, hf, hbad⟩
  apply hbad
  intro x s hs
  obtain ⟨u, hu, htail⟩ := h.alpha1 x s (fun n ↦ (hs n).1)
  refine ⟨u, hu, infinite_univ.mono ?_⟩
  intro n _ hfin
  obtain ⟨N, hN⟩ := htail n
  apply (hs n).2
  refine (((finite_Iio N).image (s n)).union hfin).subset ?_
  rintro _ ⟨k, rfl⟩
  rcases lt_or_ge k N with hk | hk
  · exact Or.inl ⟨k, hk, rfl⟩
  · exact Or.inr ⟨hN k hk, mem_range_self k⟩

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
