/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.Kernel
public import TopologyByExample.Theorems.HereditaryNss.Generators
public import TopologyByExample.Theorems.HereditaryNss.FiniteTrace
public import TopologyByExample.Theorems.HereditaryNss.LimitTags

/-!
# Finiteness of the central kernel and absence of small subgroups

Infinitely many distinct central factors in the kernel give subgroups
with finite traces in the kernel, yet every factor is a quotient of two
points of these traces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

variable [T2Space G] [ConnectedSpace G] [LocallyCompactSpace G]

/-- The central compact kernel obtained from the hereditary test is finite. -/
theorem finite_kernel (h : LocalTest G) (K : Subgroup G) [K.Normal]
    (hk : IsCompact (K : Set G)) (hs : Small (G ⧸ K))
    (he : component K = ⊥) (hc : K ≤ Subgroup.center G) :
    (K : Set G).Finite := by
  by_cases hn : K = ⊤
  · have ht : (univ : Set G) ⊆ component K :=
      subset_component (by rw [hn]; exact Subset.rfl) (mem_univ _) isPreconnected_univ
    rw [he] at ht
    exact (finite_singleton (1 : G)).subset ((subset_univ _).trans ht)
  by_contra hi
  let t := fun n ↦ ((Set.Infinite.natEmbedding _ hi n : K) : G)
  have ht : Injective t := Subtype.val_injective.comp (Set.Infinite.natEmbedding _ hi).injective
  have hm (n : ℕ) : t n ∈ K := (Set.Infinite.natEmbedding _ hi n).property
  obtain ⟨V, hv, h₁, hp⟩ := compact_test K hk hs
  obtain ⟨D, E, hd, he', hD⟩ := pair_generators K hk hs hn hc
    (mem_interior_iff_mem_nhds.mp (h₁ K.one_mem)) t hm
  exact infinite_range_of_injective ht
    (finite_tags (finite_trace h hk he hc D hd) (finite_trace h hk he hc E he')
      fun i ↦ paired_limits hv hp (hm i) (hD i))

/-- A connected locally compact Hausdorff group with hereditary local tests
and small compact kernels with NSS quotients has no small subgroups. -/
theorem small_of_tests (h : AllTest G) (hk : Kernels G) : Small G := by
  obtain ⟨K, _, hK, hs, he, hc⟩ := central_kernel h hk
  exact small_of_finite K hs
    (finite_kernel (h (MonoidHom.id G) IsEmbedding.id) K hK hs he hc)

end TopologyByExample.HereditaryNss
