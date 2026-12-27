/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Logic.Equiv.List
import TopologyByExample.Theorems.SparseTwin010

/-!
# Second countability under proper surjections

The sets of points whose fibres lie in a given finite union of basic open
sets form a base on the target. Together with preservation of normality
and of the T₁ axiom under continuous closed surjections this keeps proper
images of second countable metrizable spaces metrizable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- A proper surjective image of a second countable space is second countable. -/
theorem secondCountable_of_proper_surjective [SecondCountableTopology X]
    (hf : IsProperMap f) (hs : Function.Surjective f) : SecondCountableTopology Y := by
  obtain ⟨U, hu⟩ := exists_seq_basis X
  let V (s : Finset ℕ) := kernImage f (⋃ i ∈ s, U i)
  have ho (i : ℕ) : IsOpen (U i) := hu.isOpen (mem_range_self _)
  suffices h : IsTopologicalBasis (range V) from h.secondCountableTopology (countable_range _)
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨s, rfl⟩
    exact (isClosedMap_iff_kernImage.mp hf.isClosedMap)
      (isOpen_biUnion fun i _ ↦ ho i)
  · intro y W hy hw
    have hk : IsCompact (f ⁻¹' {y}) := hf.isCompact_preimage isCompact_singleton
    let S := {i | U i ⊆ f ⁻¹' W}
    have hcov : f ⁻¹' {y} ⊆ ⋃ i ∈ S, U i := by
      intro x hx
      have he : f x = y := hx
      have hm : x ∈ f ⁻¹' W := show f x ∈ W from he.symm ▸ hy
      obtain ⟨_, ⟨i, rfl⟩, hxi, hi⟩ :=
        hu.exists_subset_of_mem_open hm (hw.preimage hf.continuous)
      exact mem_iUnion₂.mpr ⟨i, hi, hxi⟩
    obtain ⟨t, ht, hfin, hsub⟩ := hk.elim_finite_subcover_image (fun i _ ↦ ho i) hcov
    refine ⟨V hfin.toFinset, mem_range_self _, ?_, ?_⟩
    · intro x he
      simpa using (hsub (show x ∈ f ⁻¹' {y} from he))
    · intro z hz
      obtain ⟨x, rfl⟩ := hs z
      obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (hz (show f x = f x from rfl))
      exact ht (hfin.mem_toFinset.mp hi) hx

/-- A proper surjective image of a second countable metrizable space
is metrizable, with no separation hypothesis on the target. -/
theorem metrizable_of_proper_surjective [SecondCountableTopology X] [MetrizableSpace X]
    (hf : IsProperMap f) (hs : Function.Surjective f) : MetrizableSpace Y := by
  let _ := metrizableSpaceMetric X
  have : SecondCountableTopology Y := secondCountable_of_proper_surjective hf hs
  have : NormalSpace Y :=
    normalSpace_of_closed_continuous_surjective hf.continuous hf.isClosedMap hs
  have : T1Space Y := by
    refine ⟨fun y ↦ ?_⟩
    obtain ⟨x, rfl⟩ := hs y
    simpa only [image_singleton] using hf.isClosedMap {x} isClosed_singleton
  infer_instance

/-- The map onto the range of a proper map is proper. -/
theorem proper_rangeFactorization (hf : IsProperMap f) :
    IsProperMap (Set.rangeFactorization f) :=
  isProperMap_of_comp_of_inj hf.continuous.rangeFactorization continuous_subtypeVal
    hf Subtype.val_injective

end TopologyByExample
