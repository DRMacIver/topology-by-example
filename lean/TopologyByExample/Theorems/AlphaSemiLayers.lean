/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.SubmetaLayers
public import TopologyByExample.Theorems.DiscreteCoversUnions
import TopologyByExample.Theorems.DiscreteCoversCompactSets

/-!
# Discrete layers on locally countable submetacompact spaces

Locally countable families of singletons split into countably
many locally finite families. These layers have finite neighbourhoods
without any separation assumption.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Develop

variable {X : Type*} [TopologicalSpace X] [SubmetacompactSpace X] [LocallyCountableSpace X]

private theorem point_layers :
    ∃ D : ℕ → Set X, (⋃ n, D n) = univ ∧
      ∀ n, LocallyFinite (fun d : D n ↦ ({d.val} : Set X)) := by
  obtain ⟨L, he, hl⟩ := SubmetacompactSpace.singleton_layers (D := (univ : Set X)) fun x ↦ by
    obtain ⟨U, hu, hc⟩ := LocallyCountableSpace.out x
    exact ⟨U, hu, hc.mono inter_subset_right⟩
  let D (n : ℕ) := {x : X | {x} ∈ L n}
  refine ⟨D, eq_univ_of_forall fun x ↦ ?_, fun n ↦ ?_⟩
  · have hx : {x} ∈ ⋃ n, L n := he.symm ▸ mem_image_of_mem _ (mem_univ x)
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨n, hn⟩
  let f (d : D n) : L n := ⟨{d.val}, d.property⟩
  have hi : Function.Injective f := fun x y h ↦
    Subtype.ext (singleton_injective (congrArg Subtype.val h))
  exact (hl n).comp_injective hi

/-- The layers are σ-discrete even when points need not be closed. -/
theorem discrete_of_local_countable : SigmaDiscreteSpace X := by
  obtain ⟨D, he, hl⟩ := point_layers (X := X)
  refine SigmaDiscreteSpace.of_iUnion D (fun n ↦ ?_) he
  have : LocallyFiniteSpace (D n) := by
    constructor
    intro x
    obtain ⟨U, hu, hf⟩ := hl n x.val
    refine ⟨Subtype.val ⁻¹' U, continuous_subtypeVal.continuousAt.preimage_mem_nhds hu, ?_⟩
    exact hf.subset fun y hy ↦ ⟨y.val, rfl, hy⟩
  exact SigmaDiscreteSpace.of_locallyFinite

end TopologyByExample.Develop
