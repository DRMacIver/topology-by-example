/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHomologySupport
import all TopologyByExample.Theorems.CompactHomologySupport
import all TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Compact support for bounding chains

The image of the original map and the images of the simplices in a
bounding chain together form a compact subspace. The chain lifts to
that subspace and still witnesses vanishing there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set CategoryTheory Convexity

namespace TopologyByExample

universe u

variable {R : Type} [CommRing R] {A X : Type u} [TopologicalSpace A] [TopologicalSpace X]

open CompactHomologySupport in
/-- A map with compact domain killing a homology class already kills it in some compact
subspace of the target. Neither space needs a separation assumption. -/
theorem compact_boundary_support [CompactSpace A] (f : C(A, X)) (n : ℕ)
    (v : SingularHomology R A n) (h : singularHomologyMap R f n v = 0) :
    ∃ K : Set X, IsCompact K ∧
      ∃ g : C(A, K), (∀ a, (g a).val = f a) ∧ singularHomologyMap R g n v = 0 := by
  obtain ⟨z, hz⟩ :=
    (ModuleCat.epi_iff_surjective ((concreteSingularChainComplex R A).homologyπ n)).mp
      inferInstance ((singularHomologyIsoConcrete R A n).hom v)
  obtain ⟨c, hc⟩ := (map_zero_iff f n v z hz).mp h
  let K := range f ∪ ⋃ s : ↥c.support, range s.val
  have hk : IsCompact K :=
    (isCompact_range f.continuous).union (isCompact_iUnion fun s ↦ isCompact_range s.val.continuous)
  let g : C(A, K) := ⟨fun a ↦ ⟨f a, Or.inl (mem_range_self a)⟩, f.continuous.subtype_mk _⟩
  let ι := mvInclUToX K
  have hl : c ∈ LinearMap.range (concreteMapChain R ι (n + 1)) := by
    have he : c = ∑ s ∈ c.support, Finsupp.single s (c s) := c.sum_single.symm
    rw [he]
    refine Submodule.sum_mem _ fun s hs ↦ ?_
    let t : C(StdSimplex ℝ (Fin (n + 1 + 1)), K) :=
      ⟨fun x ↦ ⟨s x, Or.inr (mem_iUnion.mpr ⟨⟨s, hs⟩, mem_range_self x⟩)⟩,
        s.continuous.subtype_mk _⟩
    exact ⟨Finsupp.single t (c s), by rw [concreteMapChain_single]; rfl⟩
  obtain ⟨d, hd⟩ := hl
  refine ⟨K, hk, g, fun _ ↦ rfl, (map_zero_iff g n v z hz).mpr ⟨d, ?_⟩⟩
  apply concreteMapChain_injective R (f := ι) Subtype.val_injective n
  rw [← LinearMap.comp_apply, ← concreteBoundary_comp_mapChain, LinearMap.comp_apply, hd, hc,
    ← LinearMap.comp_apply (concreteMapChain R ι n), ← concreteMapChain_comp]
  rfl

end TopologyByExample
