/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosHereditaryNormal
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DowkerInterval

/-!
# Nyikos's diamond Dowker space on the original carrier

The least block containing a point of a nonempty subset supplies an isolated
point of that subset. The original carrier is therefore scattered. We transfer
the construction's proved properties to the physical ordinal strip and choose
its delayed enumeration and guessing ladders from the standard diamond
principle. Its cardinality is exactly the continuum under diamond.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics

variable (E : StripEnumeration) (G : GuessingLadderSystem)

instance : ScatteredSpace (BlockSpace E G) := by
  refine scatteredSpace_iff_exists_isolated.2 fun S hS ↦ ?_
  obtain ⟨_, ⟨x, hx, rfl⟩, hmin⟩ := wellFounded_lt.has_min _ (hS.image (fun x ↦ x.1))
  refine ⟨x, hx, basic E G x.1 x.2 0,
    (hasBasis_basic E G x.1 x.2).mem_of_mem trivial, ?_⟩
  rintro y ⟨hy, hyS⟩
  rcases basic_support E G x.1 x.2 0 hy with he | he
  · exact he
  · exact False.elim (hmin y.1 ⟨y, hyS, rfl⟩ he.1)

instance : CompletelyNormalSpace (PhysicalSpace E G) :=
  (physicalHomeomorph E G).isInducing.completelyNormalSpace

instance : SeparableSpace (PhysicalSpace E G) :=
  (physicalHomeomorph E G).isOpenEmbedding.separableSpace

instance : ScatteredSpace (PhysicalSpace E G) :=
  ScatteredSpace.of_injective (physicalHomeomorph E G).injective
    (physicalHomeomorph E G).continuous

instance : Nonempty (PhysicalSpace E G) := inferInstanceAs (Nonempty OrdinalStrip)

instance : Infinite (PhysicalSpace E G) :=
  Cardinal.aleph0_le_mk_iff.1 (by
    rw [cardinal_physicalSpace E G]
    exact Cardinal.aleph0_le_aleph 1)

instance : Nontrivial (PhysicalSpace E G) := inferInstance

/-- Every subspace of the original-carrier topology is separable. -/
theorem physical_separableSpace_subspace (S : Set (PhysicalSpace E G)) : SeparableSpace S := by
  let e := (physicalHomeomorph E G).isEmbedding.homeomorphImage S
  let : SeparableSpace (physicalHomeomorph E G '' S) :=
    separableSpace_subspace E G _
  exact e.isOpenEmbedding.separableSpace

/-- Every point in the original carrier has a countable open neighbourhood. -/
theorem physical_exists_countable_open_nhds (x : PhysicalSpace E G) :
    ∃ U : Set (PhysicalSpace E G), U.Countable ∧ IsOpen U ∧ x ∈ U := by
  obtain ⟨U, hc, ho, hx⟩ := exists_countable_open_nhds E G (physicalHomeomorph E G x)
  exact ⟨physicalHomeomorph E G ⁻¹' U, hc.preimage (physicalHomeomorph E G).injective,
    ho.preimage (physicalHomeomorph E G).continuous, hx⟩

/-- The original-carrier space has no point-finite refinement of every countable open cover. -/
theorem physical_not_countablyMetacompactSpace :
    ¬CountablyMetacompactSpace (PhysicalSpace E G) := fun h ↦
  not_countablyMetacompactSpace E G
    ((Homeomorph.countablyMetacompactSpace_iff (physicalHomeomorph E G)).mp h)

/-- The original-carrier space is not countably paracompact. -/
theorem physical_not_countablyParacompactSpace :
    ¬CountablyParacompactSpace (PhysicalSpace E G) := by
  intro h
  let := h
  exact physical_not_countablyMetacompactSpace E G inferInstance

/-- The product of the original-carrier space with the unit interval is not normal. -/
theorem physical_not_normalSpace_prod_unitInterval :
    ¬NormalSpace (PhysicalSpace E G × unitInterval) :=
  not_normalSpace_prod_unitInterval_of_not_countablyParacompactSpace
    (physical_not_countablyParacompactSpace E G)

/-- The delayed enumeration chosen from diamond. -/
def diamondEnumeration (h : Diamond) : StripEnumeration := Classical.choice h.stripEnumeration

/-- The whole-ladder guessing system chosen from diamond. -/
def diamondLadders (h : Diamond) : GuessingLadderSystem := Classical.choice h.guessing_ladders

/-- Nyikos's actual diamond construction on `ω₁ × ℕ`. -/
abbrev Space (h : Diamond) := PhysicalSpace (diamondEnumeration h) (diamondLadders h)

/-- The conditional construction has cardinality exactly `ℵ₁`. -/
theorem cardinal_space (h : Diamond) : Cardinal.mk (Space h) = ℵ₁ :=
  cardinal_physicalSpace _ _

/-- Diamond identifies this cardinality with the continuum. -/
theorem cardinal_space_continuum (h : Diamond) : Cardinal.mk (Space h) = Cardinal.continuum :=
  (cardinal_space h).trans h.continuum_hypothesis.symm

end TopologyByExample.NyikosDowker
