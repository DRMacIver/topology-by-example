/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LayeredWedge
public import TopologyByExample.Spaces.CompactCantorBiconnected
public import TopologyByExample.Spaces.KnasterKuratowskiSheets
public import TopologyByExample.Spaces.KnasterNonUrysohnBouquet
public import TopologyByExample.Spaces.ParacompactCantorChains
public import TopologyByExample.Spaces.PositiveDispersionCantor

/-!
# Wedges of rationally tilted sheets

The sheets give meagre metric arms with a dispersion point. Varying the
neighbourhoods of the common tip changes tightness and covering properties
while preserving dispersion and meagreness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.SheetWedge
open KnasterKuratowskiSheets ExceptionWedge

/-- A dispersion point of the union of sheets. -/
def center : Sheets := KnasterKuratowskiSheets.hasDispersionPoint.exists_point.choose

instance : Nonempty Sheets := ⟨base⟩

instance : Nontrivial Sheets := by
  by_contra h
  have := not_nontrivial_iff_subsingleton.mp h
  exact not_baireSpace inferInstance

instance : ConnectedSpace Sheets :=
  { KnasterKuratowskiSheets.hasDispersionPoint with toNonempty := inferInstance }

/-- Countably many nowhere dense sheets cover the space. -/
theorem firstCategory : IsMeagre (univ : Set Sheets) := by
  rw [← iUnion_sheet]
  exact isMeagre_iUnion fun q ↦
    ((isClosed_sheet q).isNowhereDense_iff.mpr (interior_sheet q)).isMeagre

variable {I : Type} {c : Policy I}

/-- Wedges of the sheets, with finite or countable exceptions. -/
abbrev Wedge (I : Type) (b : Bool) := Space I b center

/-- Wedges of the sheets with the layered neighbourhood condition. -/
abbrev Layered (I : Type) := LayeredWedge.Wedge I center

/-- The common tip disperses the wedge for any policy. -/
theorem dispersion [Nonempty I] : HasDispersionPoint (Space I c center) :=
  ExceptionWedge.dispersion KnasterKuratowskiSheets.hasDispersionPoint.exists_point.choose_spec

/-- The wedge remains meagre even for uncountably many arms. -/
theorem meagre [Nonempty I] : IsMeagre (univ : Set (Space I c center)) :=
  ExceptionWedge.meagre firstCategory

/-- At least continuum many arms give the cardinality of the index set. -/
theorem cardinality [Infinite I] (h : 𝔠 ≤ #I) : #(Space I c center) = #I :=
  card (cardinal_mk_le_continuum_of_secondCountable_t0.trans h)

/-- Countably many layers preserve the index cardinality. -/
theorem size [Infinite I] (h : 𝔠 ≤ #I) : #(Layered I) = #I :=
  LayeredWedge.cardinality (cardinal_mk_le_continuum_of_secondCountable_t0.trans h)

end TopologyByExample.SheetWedge
