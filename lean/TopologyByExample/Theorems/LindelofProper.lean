/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlsterMaps
public import TopologyByExample.Theorems.LindelofPowers

/-!
# Proper preimages and inducing surjections

Lindelöfness lifts along proper maps. Applying this to products of
proper maps gives the corresponding results on powers and on products
with arbitrary Lindelöf partners.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A proper preimage of a Lindelöf space is Lindelöf. -/
theorem lindelofSpace_of_proper {f : X → Y} (h : IsProperMap f) [LindelofSpace Y] :
    LindelofSpace X := by
  constructor
  intro l _ _ _
  obtain ⟨y, hy⟩ := cluster_point_of_Lindelof (map f l)
  obtain ⟨u, hu, hu'⟩ := mapClusterPt_iff_ultrafilter.mp (show MapClusterPt y l f from hy)
  obtain ⟨x, _, hx⟩ := h.ultrafilter_le_nhds_of_tendsto hu'
  exact ⟨x, trivial, clusterPt_iff_ultrafilter.mpr ⟨u, hu, hx⟩⟩

/-- Productive Lindelöfness lifts along proper maps. -/
theorem ProductivelyLindelof.preimage {f : X → Y} (h : ProductivelyLindelof Y)
    (hf : IsProperMap f) : ProductivelyLindelof X := by
  intro Z _ hz
  have : LindelofSpace (Y × Z) := h.prod_lindelof
  exact lindelofSpace_of_proper (hf.prodMap isProperMap_id)

/-- Powerful Lindelöfness lifts along proper maps. -/
theorem PowerfullyLindelof.preimage {f : X → Y} (h : PowerfullyLindelof Y) (hf : IsProperMap f) :
    PowerfullyLindelof X :=
  lindelofSpace_of_proper (IsProperMap.pi_map (X := fun _ : ℕ ↦ X)
    (Y := fun _ ↦ Y) (f := fun _ ↦ f) fun _ ↦ hf)

/-- Having a Lindelöf square lifts along proper maps. -/
theorem LindelofSquare.preimage {f : X → Y} (h : LindelofSquare Y) (hf : IsProperMap f) :
    LindelofSquare X :=
  lindelofSpace_of_proper (hf.prodMap hf)

variable {f : X → Y}

/-- A surjection inducing the topology of the domain is proper. -/
theorem proper_of_inducing (hf : IsInducing f) (hs : Surjective f) : IsProperMap f := by
  refine isProperMap_iff_isClosedMap_and_compact_fibers.mpr ⟨hf.continuous, ?_, ?_⟩
  · intro S hS
    obtain ⟨T, ht, rfl⟩ := hf.isClosed_iff.mp hS
    rw [image_preimage_eq _ hs]
    exact ht
  intro y
  obtain ⟨x, rfl⟩ := hs y
  refine isCompact_of_finite_subcover fun U ho hu ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hu (a := x) rfl)
  obtain ⟨V, _, hv⟩ := hf.isOpen_iff.mp (ho i)
  refine ⟨{i}, fun z hz ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self _, ?_⟩⟩
  rw [← hv] at hi ⊢
  change f z ∈ V
  rw [show f z = f x from hz]
  exact hi

/-- An inducing surjection preserves and reflects the Alster property. -/
theorem Alster.induced_iff (hf : IsInducing f) (hs : Surjective f) :
    Alster X ↔ Alster Y :=
  ⟨fun h ↦ h.image hf.continuous hs, fun h ↦ h.preimage (proper_of_inducing hf hs)⟩

/-- Productive Lindelöfness is unchanged by inducing surjections. -/
theorem ProductivelyLindelof.induced_iff (hf : IsInducing f) (hs : Surjective f) :
    ProductivelyLindelof X ↔ ProductivelyLindelof Y :=
  ⟨fun h ↦ h.image hf.continuous hs, fun h ↦ h.preimage (proper_of_inducing hf hs)⟩

/-- Powerful Lindelöfness is unchanged by inducing surjections. -/
theorem PowerfullyLindelof.induced_iff (hf : IsInducing f) (hs : Surjective f) :
    PowerfullyLindelof X ↔ PowerfullyLindelof Y :=
  ⟨fun h ↦ image h hf.continuous hs, fun h ↦ preimage h (proper_of_inducing hf hs)⟩

/-- The Lindelöf square property is unchanged by inducing surjections. -/
theorem LindelofSquare.induced_iff (hf : IsInducing f) (hs : Surjective f) :
    LindelofSquare X ↔ LindelofSquare Y :=
  ⟨fun h ↦ image h hf.continuous hs, fun h ↦ preimage h (proper_of_inducing hf hs)⟩

end TopologyByExample
