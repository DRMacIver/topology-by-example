/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenSetCount
public import TopologyByExample.Theorems.QuasiRegular
import Mathlib.Tactic.TypeStar

/-!
# Regular open and clopen sets

Compare the two families with the topology. In semiregular and
zero-dimensional spaces the respective family is a base. In a
quasi-regular space the nonempty regular open sets form a π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Topology TopologicalSpace Function

namespace TopologyByExample

universe u v

/-- The family of clopen sets is at most countable. -/
abbrev CountablyManyClopenSets (X : Type*) [TopologicalSpace X] : Prop :=
  Countable {U : Set X | IsClopen U}

/-- The family of regular open sets is at most countable. -/
abbrev CountablyManyRegularOpenSets (X : Type*) [TopologicalSpace X] : Prop :=
  Countable {U : Set X | IsRegularOpen U}

namespace Cardinals

/-- The cardinality of the clopen algebra, floored at ℵ₀. -/
noncomputable def clopenCount (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  max ℵ₀ #{U : Set X | IsClopen U}

/-- The cardinality of the regular open algebra, floored at ℵ₀. -/
noncomputable def regularOpenCount (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  max ℵ₀ #{U : Set X | IsRegularOpen U}

/-- The infinite floor for the clopen algebra. -/
theorem aleph0_le_clopenCount (X : Type u) [TopologicalSpace X] :
    (ℵ₀ : Cardinal.{u}) ≤ clopenCount X := le_max_left _ _

/-- The infinite floor for the regular open algebra. -/
theorem aleph0_le_regularOpenCount (X : Type u) [TopologicalSpace X] :
    (ℵ₀ : Cardinal.{u}) ≤ regularOpenCount X := le_max_left _ _

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- The clopen count has its minimum value precisely for countable clopen algebras. -/
theorem clopenCount_eq_aleph0_iff :
    clopenCount X = ℵ₀ ↔ CountablyManyClopenSets X := by
  rw [clopenCount, max_eq_left_iff, Cardinal.mk_le_aleph0_iff]

/-- The countable threshold for the regular open algebra. -/
theorem regularOpenCount_eq_aleph0_iff :
    regularOpenCount X = ℵ₀ ↔ CountablyManyRegularOpenSets X := by
  rw [regularOpenCount, max_eq_left_iff, Cardinal.mk_le_aleph0_iff]

/-- A clopen set is regular open. -/
theorem clopenCount_le_regularOpenCount (X : Type u) [TopologicalSpace X] :
    clopenCount X ≤ regularOpenCount X :=
  max_le_max le_rfl (mk_le_mk_of_subset fun _ hu ↦ IsClopen.isRegularOpen hu)

/-- Regular open sets are open. -/
theorem regularOpenCount_le_openSetCount (X : Type u) [TopologicalSpace X] :
    regularOpenCount X ≤ openSetCount X := by
  rw [openSetCount, mk_opens]
  exact max_le_max le_rfl (mk_le_mk_of_subset fun _ hu ↦ IsRegularOpen.isOpen hu)

/-- A semiregular space has a regular open base. -/
theorem weight_le_regularOpenCount (X : Type u) [TopologicalSpace X] [h : SemiregularSpace X] :
    weight X ≤ regularOpenCount X :=
  (weight_le_iff (aleph0_le_regularOpenCount X)).mpr
    ⟨_, (semiregularSpace_iff_isRegularOpen (X := X)).mp h, le_max_right _ _⟩

/-- In a semiregular space, countably many regular open sets give a countable base. -/
theorem secondCountable_of_countablyManyRegularOpenSets [SemiregularSpace X]
    (h : CountablyManyRegularOpenSets X) : SecondCountableTopology X :=
  weight_eq_aleph0_iff.mp (le_antisymm
    ((weight_le_regularOpenCount X).trans_eq (regularOpenCount_eq_aleph0_iff.mpr h))
    (aleph0_le_weight X))

/-- A clopen base bounds weight in a zero-dimensional space. -/
theorem weight_le_clopenCount (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    weight X ≤ clopenCount X :=
  (weight_le_iff (aleph0_le_clopenCount X)).mpr
    ⟨_, isTopologicalBasis_isClopen, le_max_right _ _⟩

/-- The nonempty regular open sets give a π-base as soon as open sets can be shrunk. -/
theorem piWeight_le_regularOpenCount (h : QuasiRegularSpace X) :
    piWeight X ≤ regularOpenCount X := by
  refine (piWeight_le_iff (aleph0_le_regularOpenCount X)).mpr
    ⟨{U : Set X | IsRegularOpen U ∧ U.Nonempty}, ⟨fun _ hu ↦ ⟨IsRegularOpen.isOpen hu.1,
      hu.2⟩, ?_⟩, ?_⟩
  · intro U hu hne
    obtain ⟨V, hv, hvn, hsub⟩ := h U hu hne
    exact ⟨_, ⟨isRegularOpen_interior_closure V, hvn.mono (interior_maximal subset_closure hv)⟩,
      interior_subset.trans hsub⟩
  refine le_trans (mk_le_mk_of_subset ?_) (le_max_right _ _)
  exact fun _ hu ↦ hu.1

/-- Inverse images along a continuous surjection inject the clopen algebra. -/
theorem clopenCount_le_of_surjective {f : X → Y} (hf : Continuous f) (hs : Surjective f) :
    clopenCount Y ≤ clopenCount X := by
  let p : {U : Set Y | IsClopen U} → {U : Set X | IsClopen U} :=
    fun U ↦ ⟨f ⁻¹' U.val, IsClopen.preimage (show IsClopen U.val from U.property) hf⟩
  exact max_le_max le_rfl (mk_le_of_injective (f := p) fun _ _ h ↦
    Subtype.ext (preimage_injective.mpr hs (congrArg Subtype.val h)))

/-- A continuous open surjection induces an injection of the regular open algebras. -/
theorem regularOpenCount_le_of_open_surjective {f : X → Y} (hf : Continuous f)
    (ho : IsOpenMap f) (hs : Surjective f) : regularOpenCount Y ≤ regularOpenCount X := by
  let p : {U : Set Y | IsRegularOpen U} → {U : Set X | IsRegularOpen U} :=
    fun U ↦ ⟨f ⁻¹' U.val, IsRegularOpen.preimage hf ho U.property⟩
  exact max_le_max le_rfl (mk_le_of_injective (f := p) fun _ _ h ↦
    Subtype.ext (preimage_injective.mpr hs (congrArg Subtype.val h)))

/-- A homeomorphism preserves the clopen algebra's cardinality. -/
theorem clopenCount_homeomorph (e : X ≃ₜ Y) : clopenCount X = clopenCount Y :=
  le_antisymm (clopenCount_le_of_surjective e.symm.continuous e.symm.surjective)
    (clopenCount_le_of_surjective e.continuous e.surjective)

/-- A homeomorphism preserves the size of the regular open algebra. -/
theorem regularOpenCount_homeomorph (e : X ≃ₜ Y) : regularOpenCount X = regularOpenCount Y :=
  le_antisymm (regularOpenCount_le_of_open_surjective e.symm.continuous e.symm.isOpenMap
    e.symm.surjective) (regularOpenCount_le_of_open_surjective e.continuous e.isOpenMap
      e.surjective)

end Cardinals

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- Clopen sets pull back along every continuous map. -/
theorem CountablyManyClopenSets.image {f : X → Y} (hf : Continuous f) (hs : Surjective f)
    [CountablyManyClopenSets X] : CountablyManyClopenSets Y := by
  let p : {U : Set Y | IsClopen U} → {U : Set X | IsClopen U} :=
    fun U ↦ ⟨f ⁻¹' U.val, IsClopen.preimage (show IsClopen U.val from U.property) hf⟩
  exact Injective.countable (f := p) fun _ _ h ↦
    Subtype.ext (preimage_injective.mpr hs (congrArg Subtype.val h))

/-- Open surjections transfer countability of the regular open algebra. -/
theorem CountablyManyRegularOpenSets.image {f : X → Y} (hf : Continuous f)
    (ho : IsOpenMap f) (hs : Surjective f) [CountablyManyRegularOpenSets X] :
    CountablyManyRegularOpenSets Y := by
  let p : {U : Set Y | IsRegularOpen U} → {U : Set X | IsRegularOpen U} :=
    fun U ↦ ⟨f ⁻¹' U.val, IsRegularOpen.preimage hf ho U.property⟩
  exact Injective.countable (f := p) fun _ _ h ↦
    Subtype.ext (preimage_injective.mpr hs (congrArg Subtype.val h))

/-- Homeomorphism invariance of countability of the clopen algebra. -/
theorem CountablyManyClopenSets.invariant (e : X ≃ₜ Y) :
    CountablyManyClopenSets X ↔ CountablyManyClopenSets Y :=
  ⟨fun _ ↦ image e.continuous e.surjective, fun _ ↦ image e.symm.continuous e.symm.surjective⟩

/-- Homeomorphism invariance of countability of the regular open algebra. -/
theorem CountablyManyRegularOpenSets.invariant (e : X ≃ₜ Y) :
    CountablyManyRegularOpenSets X ↔ CountablyManyRegularOpenSets Y :=
  ⟨fun _ ↦ image e.continuous e.isOpenMap e.surjective,
    fun _ ↦ image e.symm.continuous e.symm.isOpenMap e.symm.surjective⟩

end TopologyByExample
