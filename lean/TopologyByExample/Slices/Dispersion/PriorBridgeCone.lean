/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Disjoint
public import TopologyByExample.Theorems.UniformConeFixedPoint
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.DimensionPairs
import TopologyByExample.Theorems.PolishSpacesOperators2
import TopologyByExample.Theorems.TinyBundle044
import TopologyByExample.Theorems.TinyBundle057
import all TopologyByExample.Slices.Dispersion.TailCover
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The uniform cone over the rationals

The open complement of the apex projects openly onto the rationals.
This obstructs both Baireness and local arc connectedness. The closed
spines form a countable cover by copies of the unit interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.PilotRationalCone

open Pilot UniformCone PolishSpaces

/-- The uniform-height cone on the rational numbers. -/
abbrev Space := UniformCone ℚ

/-- A continuous open projection of the punctured cone would make the rationals Baire. -/
theorem not_baire : ¬BaireSpace Space := by
  intro h
  have : BaireSpace (ℚ × ConeHeight) := isOpenEmbedding_of.baireSpace
  have : Nonempty ConeHeight := ⟨⟨1, zero_lt_one, le_rfl⟩⟩
  have : BaireSpace ℚ :=
    (show IsOpenQuotientMap (Prod.fst : ℚ × ConeHeight → ℚ) from
      ⟨Prod.fst_surjective, continuous_fst, isOpenMap_fst⟩).baireSpace
  have hd : Dense (⋂ q : ℚ, ({q} : Set ℚ)ᶜ) := dense_iInter_of_isOpen
    (fun _ ↦ isOpen_compl_singleton) (fun x ↦ dense_compl_singleton x)
  obtain ⟨x, hx⟩ := hd.nonempty
  exact mem_iInter.mp hx x rfl

/-- Local paths would force discreteness of the rationals. -/
theorem not_local : ¬LocallyArcConnectedSpace Space := by
  intro h
  have := UniformCone.locallyPathConnectedSpace_of (X := ℚ)
  have : DiscreteTopology ℚ := discreteTopology_of_locallyConnectedSpace
  obtain ⟨x, hx, hn⟩ := (dense_compl_singleton (0 : ℚ)).inter_open_nonempty _
    (isOpen_discrete {0}) (singleton_nonempty _)
  exact hn hx

/-- Every radial interval is a closed copy of the unit interval. -/
theorem spine (q : ℚ) : IsClosedEmbedding (radial q) :=
  (continuous_radial q).isClosedEmbedding fun x y h ↦ Subtype.ext
    (by simpa only [height_radial] using congrArg height h)

/-- The spines cover the cone. -/
theorem cover (x : Space) : ∃ q : ℚ, x ∈ range (radial q) := by
  cases x with
  | none => exact ⟨0, 0, radial_zero _⟩
  | some p =>
    refine ⟨p.1, ⟨p.2.val, p.2.property.1.le, p.2.property.2⟩, ?_⟩
    exact dite_eq_left p.2.property.1

/-- A countable union of countable-dimensional spines is countable-dimensional. -/
theorem dimension : CountableDimensionalSpace Space := by
  obtain ⟨f, hf⟩ := exists_surjective_nat ℚ
  refine CountableDimensionalSpace.of_cover (fun n ↦ range (radial (f n))) ?_ ?_
  · intro x _
    obtain ⟨q, hq⟩ := cover x
    obtain ⟨n, rfl⟩ := hf q
    exact mem_iUnion.mpr ⟨n, hq⟩
  intro n
  have : EmbeddableInRealLine I := ⟨Subtype.val, IsEmbedding.subtypeVal⟩
  exact (Homeomorph.countableDimensionalSpace_iff (spine (f n)).isEmbedding.toHomeomorph).mp
    embeddableInRealLine_countableDimensional

/-- Subparacompactness passes through the countable closed cover by spines. -/
theorem subpara : SubparacompactSpace Space := by
  obtain ⟨f, hf⟩ := exists_surjective_nat ℚ
  refine subparacompact_of_closed_cover (fun n ↦ radial (f n)) (fun _ ↦ spine _) ?_
    (fun _ ↦ subparacompact_compact)
  intro x
  obtain ⟨q, hq⟩ := cover x
  obtain ⟨n, rfl⟩ := hf q
  exact ⟨n, hq⟩

/-- Delete the apex and a countable dispersion set from the open product. -/
theorem dispersion : HasCountableDispersionSet Space := by
  have : EmbeddableInRealLine ConeHeight := ⟨Subtype.val, IsEmbedding.subtypeVal⟩
  have : HasCountableDispersionSet ConeHeight := embeddableInRealLine_hasCountableDispersionSet
  have hp : HasCountableDispersionSet (ℚ × ConeHeight) :=
    prod_hasCountableDispersionSet_of_countable_td_cds
  obtain ⟨D, hd, ht⟩ := hp.exists_set
  refine ⟨insert apex (of '' D), (hd.image _).insert _, ?_⟩
  intro S hs hc
  have hsub : S ⊆ range (of : ℚ × ConeHeight → Space) := by
    rintro (_ | p) hx
    · exact (hs hx (Or.inl rfl)).elim
    · exact ⟨p, rfl⟩
  have he := image_preimage_eq_of_subset hsub
  rw [← he] at hc ⊢
  have hc' := isOpenEmbedding_of.isEmbedding.isPreconnected_image.mp hc
  exact (ht _ (fun x hx h ↦ hs hx (Or.inr ⟨x, h, rfl⟩)) hc').image _

/-- The cone contributes only the negative Baire sign among the five block parameters. -/
theorem block : Block Space True False True True True := by
  have := UniformCone.secondCountableTopology (X := ℚ)
  exact ⟨iff_true_intro alphaOne_of_firstCountable, iff_false_intro not_baire, dimension,
    iff_true_intro CountablePiWeight.of_second, dispersion,
    iff_true_intro SatV1.stronglyParacompactSpace_of_regular_lindelof, iff_true_intro subpara,
    CompactHausdorff.secondCountable_weightAtMostContinuum, uniformCone_contractible,
    UniformCone.fixedPointProperty, apex, isClosed_singleton⟩

end TopologyByExample.PilotRationalCone

namespace TopologyByExample.Pilot

/-- A non-Baire arc-connected factor with the fixed-point property and no local arcs. -/
theorem rationalConeArcMix :
    ArcMix True False True True True True False True True True True True True True True := by
  have := UniformCone.injectivelyPathConnectedSpace (X := ℚ)
  exact ⟨PilotRationalCone.Space, inferInstance, PilotRationalCone.block.factor.part,
    iff_false_intro PilotRationalCone.not_local, iff_true_intro inferInstance⟩

assert_standard_axioms rationalConeArcMix

end TopologyByExample.Pilot
