/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.Chains
public import TopologyByExample.Theorems.BoundaryGerms.Strata
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Tactic.TypeStar

/-!
# Open fibres in a closed subspace force infinite dimension

Suppose a map restricted to a closed subspace factors
continuously through a perfect Baire metrizable space.
If the first factor is onto and has open fibres over a
dense set, we obtain arbitrarily long chains of images
of disjoint closed sets. If the original map is open
with fibres of size at most one above a dense set, the
domain has infinite dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

variable {X Y P Z : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace P] [TopologicalSpace Z] [MetrizableSpace Z]
    [BaireSpace Z] [PerfectSpace Z] [Nonempty Z]
    {f : X → Y} {j : P → X} {q : P → Z} {g : Z → Y}

theorem open_fibres_dimension
    (ho : IsOpenMap f) (hd : Dense {y | (f ⁻¹' {y}).Subsingleton})
    (hj : IsClosedEmbedding j) (hq : Continuous q) (hs : Surjective q)
    (ha : Dense {z | IsOpen (q ⁻¹' {z})}) (hg : Continuous g)
    (he : f ∘ j = g ∘ q) : ¬ FiniteDimensionalSpace X := by
  let := metrizableSpaceMetric Z
  obtain ⟨C, hc, -, hu, hm, h₀, hn⟩ := strata ha
  have hopen (i) : IsOpen (q ⁻¹' C i) := by
    refine isOpen_iff_mem_nhds.mpr fun p hp ↦ ?_
    have ho' : IsOpen (q ⁻¹' {q p}) := hu i hp
    exact mem_of_superset (ho'.mem_nhds (show p ∈ q ⁻¹' {q p} from rfl))
      (preimage_mono (singleton_subset_iff.mpr hp))
  let L (i) := C (i + 1) \ C i
  let E (i) := j '' (q ⁻¹' L i)
  have him (i) : f '' E i = g '' L i := by
    unfold E
    rw [image_image]
    change (f ∘ j) '' (q ⁻¹' L i) = _
    rw [he, image_comp, image_preimage_eq _ hs]
  have hdis {i k : ℕ} (h : i < k) : Disjoint (E i) (E k) := by
    apply disjoint_left.mpr
    rintro _ ⟨p, hp, rfl⟩ ⟨u, ht, hpu⟩
    obtain rfl := hj.injective hpu
    exact ht.2 (hm h hp.1)
  rintro ⟨n, hd'⟩
  apply chain_obstruction ho hd (E := fun i : Fin (n + 2) ↦ E i.val) _ _ _ _ hd'
  · obtain ⟨x, hx⟩ := h₀
    obtain ⟨z, -, hz⟩ := mem_closure_iff.mp (hn 0 hx) univ isOpen_univ (mem_univ _)
    obtain ⟨p, rfl⟩ := hs z
    exact ⟨j p, p, hz, rfl⟩
  · intro i
    exact hj.isClosedMap _ (((hc _).preimage hq).sdiff (hopen _))
  · intro i k h
    rcases h.lt_or_gt with hl | hl
    · exact hdis hl
    exact (hdis hl).symm
  intro i
  rw [him, him]
  exact (image_mono (sdiff_subset.trans (hn (i.val + 1)))).trans
    (image_closure_subset_closure_image hg)

end TopologyByExample.BoundaryGerms
