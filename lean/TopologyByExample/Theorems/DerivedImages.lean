/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.DerivedSet
public import Mathlib.Topology.MetricSpace.Bounded
import Mathlib.Topology.Constructions

/-!
# Transporting accumulation points and approximating closed sets

Accumulation in a subspace agrees with ambient accumulation of a
subset. Hence an injective continuous map on a subspace which
preserves a set also preserves its ambient accumulation points
wherever it is defined. A separate diameter criterion puts limits
of small sets meeting a closed target in that target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Metric Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Restricting the ambient space does not affect accumulation at
its points if the whole test set lies in the subspace. -/
theorem derivedSet_preimage_subtype_val {S K : Set X} (hs : S ⊆ K) :
    derivedSet ((Subtype.val : K → X) ⁻¹' S) = Subtype.val ⁻¹' derivedSet S := by
  ext x
  simp only [mem_derivedSet, mem_preimage, accPt_iff_nhds]
  constructor
  · intro h U hu
    obtain ⟨y, hy, hn⟩ := h (Subtype.val ⁻¹' U)
      (continuous_subtypeVal.continuousAt.preimage_mem_nhds hu)
    exact ⟨y, ⟨hy.1, hy.2⟩, fun he ↦ hn (Subtype.ext he)⟩
  · intro h V hv
    obtain ⟨U, hu, huv⟩ := (mem_nhds_subtype K x V).mp hv
    obtain ⟨y, hy, hn⟩ := h U hu
    exact ⟨⟨y, hs hy.2⟩, ⟨huv hy.1, hy.2⟩, fun he ↦ hn (congrArg Subtype.val he)⟩

/-- A continuous injection on a subspace taking one set into another
also takes their accumulation points into one another. -/
theorem mapsTo_derivedSet_of_subtype {S K : Set X} {B : Set Y} {f : K → Y}
    (hs : S ⊆ K) (hf : Continuous f) (hi : Injective f)
    (h : MapsTo f (Subtype.val ⁻¹' S) B) :
    MapsTo f (Subtype.val ⁻¹' derivedSet S) (derivedSet B) := by
  rw [← derivedSet_preimage_subtype_val hs]
  exact image_subset_iff.mp ((hf.image_derivedSet hi).trans (derivedSet_mono _ _ h.image_subset))

/-- A point common to arbitrarily small bounded sets meeting a closed
target belongs to that target. The approximating sets need not be nested. -/
theorem mem_closed_of_tendsto_diam {Z ι : Type*} [PseudoMetricSpace Z] {l : Filter ι}
    [l.NeBot] {F : Set Z} {C : ι → Set Z} {z : Z} (hf : IsClosed F)
    (hd : Tendsto (fun i ↦ diam (C i)) l (𝓝 0))
    (hb : ∀ᶠ i in l, Bornology.IsBounded (C i)) (hz : ∀ᶠ i in l, z ∈ C i)
    (h : ∀ᶠ i in l, (C i ∩ F).Nonempty) : z ∈ F := by
  rw [← hf.closure_eq, Metric.mem_closure_iff]
  intro ε hε
  obtain ⟨i, hi, hzi, ⟨y, hy, hyf⟩, hdi⟩ :=
    (hb.and (hz.and (h.and (hd.eventually (gt_mem_nhds hε))))).exists
  exact ⟨y, hyf, lt_of_le_of_lt (dist_le_diam_of_mem hi hzi hy) hdi⟩

end TopologyByExample
