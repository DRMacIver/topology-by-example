/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.AlephOmega
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.SparseTwin044
public import TopologyByExample.Spaces.KojmanShelah.Dowker
public import TopologyByExample.Theorems.KojmanShelah.Scale
public import TopologyByExample.Spaces.KojmanShelah.LocalSizes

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

/-- The same tails rule out countable metacompactness. -/
theorem Scale.not_countablyMetacompactSpace (s : Scale) : ¬CountablyMetacompactSpace s.Point := by
  intro h
  obtain ⟨U, ho, hi, he⟩ := exists_open_supersets_of_countablyMetacompactSpace
    s.tailSet s.isClosed_tailSet s.tailSet_antitone s.iInter_tailSet
  exact (s.iInter_open_tailSet_nonempty U ho hi).ne_empty he

/-- Countable metacompactness fails for the chosen scale. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace Space :=
  chosenScale.not_countablyMetacompactSpace

/-- The space is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace Space := dowkerSpace.2

/-- The product with the unit interval is not normal. -/
theorem not_normalSpace_prod_unitInterval : ¬NormalSpace (Space × unitInterval) :=
  chosenScale.not_normalSpace_prod_unitInterval

/-- The cardinality of the space is the successor of the first singular cardinal. -/
theorem cardinality : #Space = Order.succ (ℵ_ ω) :=
  chosenScale.cardinality.trans (succ_aleph _).symm

instance : Infinite Space :=
  aleph0_le_mk_iff.mp (cardinality.symm ▸ (aleph0_le_aleph ω).trans (Order.le_succ _))

/-- There is a Dowker space of cardinality `ℵ_(ω+1)`. -/
theorem exists_dowker :
    ∃ (X : Type) (_ : TopologicalSpace X), DowkerSpace X ∧ #X = ℵ_ (ω + 1) :=
  ⟨Space, inferInstance, dowkerSpace, chosenScale.cardinality⟩

/-- The cardinality with the standard infinite floor. -/
theorem card_eq : Cardinals.card Space = ℵ_ (ω + 1) := chosenScale.card_eq

/-- The weight is the cardinality of the space. -/
theorem weight_eq : Cardinals.weight Space = Order.succ (ℵ_ ω) :=
  chosenScale.weight_eq.trans (succ_aleph _).symm

/-- The density is the cardinality of the space. -/
theorem density_eq : Cardinals.density Space = Order.succ (ℵ_ ω) :=
  chosenScale.density_eq.trans (succ_aleph _).symm

/-- The cellularity is the cardinality of the space. -/
theorem cellularity_eq : Cardinals.cellularity Space = Order.succ (ℵ_ ω) :=
  chosenScale.cellularity_eq.trans (succ_aleph _).symm

/-- The Lindelöf degree is the cardinality of the space. -/
theorem lindelofDegree_eq : Cardinals.lindelofDegree Space = Order.succ (ℵ_ ω) :=
  chosenScale.lindelofDegree_eq.trans (succ_aleph _).symm

/-- The character is the first singular cardinal. -/
theorem character_eq : Cardinals.character Space = ℵ_ ω := chosenScale.character_eq

/-- The tightness is the first singular cardinal. -/
theorem tightness_eq : Cardinals.tightness Space = ℵ_ ω := chosenScale.tightness_eq

/-- The π-character is the first singular cardinal. -/
theorem piCharacter_eq : Cardinals.piCharacter Space = ℵ_ ω := chosenScale.piCharacter_eq

/-- The pseudocharacter is the first singular cardinal. -/
theorem pseudocharacter_eq : Cardinals.pseudocharacter Space = ℵ_ ω :=
  chosenScale.pseudocharacter_eq

end TopologyByExample.KojmanShelah
