/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Spaces.KojmanShelah.Dowker
public import TopologyByExample.Theorems.KojmanShelah.Scale
public import TopologyByExample.Spaces.KojmanShelah.Sizes

/-!
# The Kojman–Shelah Dowker space

We follow Kojman and Shelah, *A ZFC Dowker space in ℵ_(ω+1)* (arXiv:math/9512202).
The required scale is constructed in ZFC. We use the product on the actual infinite
set of indices given by the scale theorem, realizing it inside Rudin's space by fixing
omitted coordinates.

* `shelah_scale` is the scale theorem with the actual product indexed by `B ⊆ ℕ`.
* `Space` is the space obtained from a normalized scale.
* `exists_dowker` states the cardinality conclusion without additional assumptions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Cardinal
open scoped Ordinal

namespace TopologyByExample.KojmanShelah

/-- Fix a normalized scale of length `ℵ_(ω+1)`. -/
noncomputable def chosenScale : Scale := Classical.choice exists_scale

/-- The Kojman–Shelah space in ZFC. -/
abbrev Space : Type := chosenScale.Point

/-- The space is a Dowker space. -/
theorem dowkerSpace : DowkerSpace Space :=
  ⟨⟨inferInstance, inferInstance⟩, chosenScale.not_countablyParacompactSpace⟩

/-- Collectionwise normality is inherited from Rudin's space. -/
theorem collectionwiseNormalSpace : CollectionwiseNormalSpace Space := inferInstance

/-- Every countable intersection of open sets is open. -/
theorem pSpace : PSpace Space := inferInstance

/-- The space is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace Space := dowkerSpace.2

/-- The product with the unit interval is not normal. -/
theorem not_normalSpace_prod_unitInterval : ¬NormalSpace (Space × unitInterval) :=
  chosenScale.not_normalSpace_prod_unitInterval

/-- The cardinality of the space is the successor of the first singular cardinal. -/
theorem cardinality : #Space = ℵ_ (ω + 1) := chosenScale.cardinality

/-- There is a Dowker space of cardinality `ℵ_(ω+1)`. -/
theorem exists_dowker :
    ∃ (X : Type) (_ : TopologicalSpace X), DowkerSpace X ∧ #X = ℵ_ (ω + 1) :=
  ⟨Space, inferInstance, dowkerSpace, cardinality⟩

/-- The cardinality with the standard infinite floor. -/
theorem card_eq : Cardinals.card Space = ℵ_ (ω + 1) := chosenScale.card_eq

/-- The weight is the cardinality of the space. -/
theorem weight_eq : Cardinals.weight Space = ℵ_ (ω + 1) := chosenScale.weight_eq

/-- The density is the cardinality of the space. -/
theorem density_eq : Cardinals.density Space = ℵ_ (ω + 1) := chosenScale.density_eq

/-- The cellularity is the cardinality of the space. -/
theorem cellularity_eq : Cardinals.cellularity Space = ℵ_ (ω + 1) := chosenScale.cellularity_eq

/-- The Lindelöf degree is the cardinality of the space. -/
theorem lindelofDegree_eq : Cardinals.lindelofDegree Space = ℵ_ (ω + 1) :=
  chosenScale.lindelofDegree_eq

/-- The character is the first singular cardinal. -/
theorem character_eq : Cardinals.character Space = ℵ_ ω := chosenScale.character_eq

/-- The tightness is the first singular cardinal. -/
theorem tightness_eq : Cardinals.tightness Space = ℵ_ ω := chosenScale.tightness_eq

end TopologyByExample.KojmanShelah
