/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolLayers
public import TopologyByExample.Spaces.PolPeano
public import TopologyByExample.Theorems.CompactDispersionRemainder
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# A weakly infinite-dimensional Peano continuum of uncountable dimension

Map a Cantor set onto Pol's compactum and extend to the interval while
separating points outside the Cantor set by two coordinates. The new
part is countable-dimensional, as is the old complement of the copy of
the Rubin–Schori–Walsh space. Compactness gives weak infinite dimension
by the partition argument, and countable dimension still fails on the copy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

open ArclessPol PolishSpaces

/-- A point-finite cover as in the fan construction gives a
countable-dimensional complement. -/
theorem ArclessPol.Layered.countable_compl {X : Type*} [TopologicalSpace X]
    {M : Set X} (hM : Layered M) : CountableDimensionalSpace (Mᶜ : Set X) := by
  obtain ⟨F, -, hu, -, hd, -⟩ := hM
  let A (n : ℕ) : Set (Mᶜ : Set X) := Subtype.val ⁻¹' F n
  refine countableDimensional_of_countable_cover A (eq_univ_of_forall fun x ↦ ?_) ?_
  · obtain ⟨n, hn⟩ := mem_iUnion.mp (hu.symm.subset x.property)
    exact mem_iUnion.mpr ⟨n, hn⟩
  · intro n
    have := hd n
    let f : A n → F n := fun x ↦ ⟨x.val.val, x.property⟩
    have hf : IsEmbedding f :=
      (IsEmbedding.of_comp_iff IsEmbedding.subtypeVal).mp
        (show IsEmbedding (fun x : A n ↦ x.val.val) from
          IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal)
    exact countableDimensionalSpace_of_isEmbedding hf

namespace PeanoPol

/-- A Peano continuum containing the Rubin–Schori–Walsh space. -/
structure Model where
  /-- The continuous image of the interval. -/
  Y : Type
  /-- The image topology. -/
  [topology : TopologicalSpace Y]
  /-- Compactness of the image. -/
  [compact : CompactSpace Y]
  /-- Metrizability of the image. -/
  [metrizable : MetrizableSpace Y]
  /-- Path connectedness of the image. -/
  [pathConnected : PathConnectedSpace Y]
  /-- Local connectedness of the image. -/
  [locallyConnected : LocallyConnectedSpace Y]
  /-- The map through Pol's compactum. -/
  e : RSWSpace → Y
  emb : IsEmbedding e
  layered : Layered (range e)

attribute [instance] Model.topology Model.compact Model.metrizable Model.pathConnected
  Model.locallyConnected

theorem exists_model : Nonempty Model := by
  have : CompactSpace PolCompactum := polCompactum_compact
  have : HasIsolatedPoint PolCompactum := polCompactum_hasIsolatedPoint
  obtain ⟨x, -⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := PolCompactum)
  have : Nonempty PolCompactum := ⟨x⟩
  obtain ⟨Y, t, j, hc, hm, hp, hl, hj, hy⟩ := exists_peano PolCompactum
  refine ⟨@Model.mk Y t hc hm hp hl _ (hj.isEmbedding.comp isEmbedding_rswToPol) ?_⟩
  rw [range_comp]
  exact Layered.extend hj exists_layers_countableDimensional hy

/-- Fix one such extension of the Cantor surjection. -/
def model : Model := Classical.choice exists_model

/-- The resulting Peano continuum. -/
def Space : Type := model.Y

instance : TopologicalSpace Space := model.topology

theorem compact : CompactSpace Space := model.compact

theorem metrizable : MetrizableSpace Space := model.metrizable

theorem pathConnected : PathConnectedSpace Space := model.pathConnected

theorem locallyConnected : LocallyConnectedSpace Space := model.locallyConnected

theorem weaklyInfiniteDimensional : WeaklyInfiniteDimensionalSpace Space :=
  weaklyInfiniteDimensional_of_td_remainder (X := model.Y)
    (model.emb.isTotallyDisconnected_range.mpr rswSpace_totallyDisconnected)
    model.layered.countable_compl

theorem not_countableDimensional : ¬CountableDimensionalSpace Space := by
  intro h
  change CountableDimensionalSpace model.Y at h
  exact rswSpace_not_countableDimensional (countableDimensionalSpace_of_isEmbedding model.emb)

theorem nontrivial : Nontrivial Space :=
  not_subsingleton_iff_nontrivial.mp fun _ ↦
    not_countableDimensional countableDimensional_of_subsingleton

end PeanoPol

end TopologyByExample
