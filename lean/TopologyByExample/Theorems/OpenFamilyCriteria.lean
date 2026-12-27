/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.RegularOpenMaps
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.RegularOpenFiniteness
import Mathlib.Tactic.TypeStar

/-!
# Countability of three families of open sets

Countability of the topology is inherited by subspaces and by
continuous images. The clopen and regular open variants depend on
the corresponding bases and on the nature of the map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample

open Cardinals

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace CountablyManyOpenSets

/-- A finite topology is countable. -/
theorem of_finite (h : Finite (Opens X)) : CountablyManyOpenSets X := by
  let := h
  infer_instance

/-- The topology is itself a base. -/
theorem secondCountable [h : CountablyManyOpenSets X] : SecondCountableTopology X :=
  weight_eq_aleph0_iff.mp (le_antisymm ((weight_le_openSetCount X).trans_eq
    (openSetCount_eq_aleph0_iff.mpr h)) (aleph0_le_weight X))

/-- In a T₀ space distinct points have distinct closures. -/
theorem countable [h : CountablyManyOpenSets X] [T0Space X] : Countable X :=
  card_eq_aleph0_iff.mp (le_antisymm ((card_le_openSetCount X).trans_eq
    (openSetCount_eq_aleph0_iff.mpr h)) (aleph0_le_card X))

/-- Regular open sets are open. -/
theorem regularOpens [h : CountablyManyOpenSets X] : CountablyManyRegularOpenSets X :=
  regularOpenCount_eq_aleph0_iff.mp (le_antisymm ((regularOpenCount_le_openSetCount X).trans_eq
    (openSetCount_eq_aleph0_iff.mpr h)) (aleph0_le_regularOpenCount X))

/-- In a partition topology every open set is clopen. -/
theorem of_partition [PartitionTopologySpace X] [CountablyManyClopenSets X] :
    CountablyManyOpenSets X := by
  let f : Opens X → {U : Set X | IsClopen U} :=
    fun U ↦ ⟨U, PartitionTopologySpace.closed (U : Set X) U.isOpen, U.isOpen⟩
  exact Injective.countable (f := f) fun _ _ e ↦ SetLike.coe_injective (congrArg Subtype.val e)

/-- The opens of an induced topology are exactly the inverse images of opens. -/
theorem of_inducing {f : X → Y} (hf : IsInducing f) [CountablyManyOpenSets Y] :
    CountablyManyOpenSets X := by
  let p : Opens Y → Opens X := fun V ↦ ⟨f ⁻¹' V, V.isOpen.preimage hf.continuous⟩
  apply Surjective.countable (f := p)
  intro U
  obtain ⟨V, ho, he⟩ := hf.isOpen_iff.mp U.isOpen
  exact ⟨⟨V, ho⟩, SetLike.coe_injective he⟩

/-- A continuous surjection embeds the target topology into the source topology. -/
theorem image {f : X → Y} (hf : Continuous f) (hs : Surjective f)
    [CountablyManyOpenSets X] : CountablyManyOpenSets Y := by
  let p : Opens Y → Opens X := fun V ↦ ⟨f ⁻¹' V, V.isOpen.preimage hf⟩
  exact Injective.countable (f := p) fun _ _ h ↦
    SetLike.coe_injective (preimage_injective.mpr hs (congrArg (fun U : Opens X ↦ (U : Set X)) h))

end CountablyManyOpenSets

namespace CountablyManyClopenSets

/-- In a connected space the only clopen sets are the empty set and the whole space. -/
theorem of_preconnected [PreconnectedSpace X] : CountablyManyClopenSets X := by
  refine Set.countable_coe_iff.mpr
    (((Set.finite_singleton (univ : Set X)).insert ∅).countable.mono (fun U hu ↦ ?_))
  exact isClopen_iff.mp hu

/-- A countable clopen algebra is a countable base in a zero-dimensional space. -/
theorem secondCountable [h : CountablyManyClopenSets X] [ZeroDimensionalSpace X] :
    SecondCountableTopology X :=
  weight_eq_aleph0_iff.mp (le_antisymm ((weight_le_clopenCount X).trans_eq
    (clopenCount_eq_aleph0_iff.mpr h)) (aleph0_le_weight X))

/-- A clopen set is regular open. -/
theorem of_regularOpens [h : CountablyManyRegularOpenSets X] : CountablyManyClopenSets X :=
  clopenCount_eq_aleph0_iff.mp (le_antisymm ((clopenCount_le_regularOpenCount X).trans_eq
    (regularOpenCount_eq_aleph0_iff.mpr h)) (aleph0_le_clopenCount X))

end CountablyManyClopenSets

namespace CountablyManyRegularOpenSets

/-- Any continuous map with dense range suffices to pass finite cellularity to the image. -/
theorem dense_image {f : X → Y} (hf : Continuous f) (hd : DenseRange f)
    [CountablyManyRegularOpenSets X] : CountablyManyRegularOpenSets Y :=
  (regularOpen_preimage_injective hf hd).countable

/-- Restriction to open subspaces preserves countability of the regular open algebra. -/
theorem of_open {f : X → Y} (hf : IsOpenEmbedding f) [CountablyManyRegularOpenSets Y] :
    CountablyManyRegularOpenSets X :=
  (regularOpen_image_injective hf.isInducing
    fun U hu ↦ interior_maximal subset_closure (hf.isOpenMap U hu)).countable

/-- Restriction to dense subspaces preserves countability of the regular open algebra. -/
theorem of_dense {f : X → Y} (hf : IsInducing f) (hd : DenseRange f)
    [CountablyManyRegularOpenSets Y] : CountablyManyRegularOpenSets X :=
  (regularOpen_image_injective hf (image_subset_interior_closure hf hd)).countable

end CountablyManyRegularOpenSets

end TopologyByExample
