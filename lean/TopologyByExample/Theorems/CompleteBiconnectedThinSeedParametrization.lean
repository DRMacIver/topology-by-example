/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedParametrizationPorts
public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedParametrizationTrace
public import TopologyByExample.Theorems.CompleteBiconnectedCHCarrier

/-!
# Parametrized thin seeds in the CH carrier

A Cantor parametrization identifying boundary coordinates with the core
trace gives a continuous map from the thin seed into the carrier. Its core
fibers are singleton ports, indexed by exactly the core points of its Cantor
piece. A coloring witness chooses a parametrization whose port coloring
cannot extend continuously over the seed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.Conj5ThinSeed

open Conj5Carrier MillerPlane

/-- A horizontal Cantor parametrization into a specified carrier. -/
structure Parametrization (d : StripData) (D M : Set carrier) where
  /-- The compact Cantor image. -/
  piece : CantorPiece D
  /-- The image is contained in the carrier. -/
  subset : piece.points ⊆ M
  /-- The chosen horizontal homeomorphism. -/
  homeomorph : Horizontal ≃ₜ piece.points
  /-- Boundary coordinates correspond exactly to core points. -/
  core_image : homeomorph '' d.boundaryCoordinates = piece.coreTrace

namespace Parametrization

variable {d : StripData} {D M : Set carrier} (P : Parametrization d D M)

/-- Core labels occurring in the compact piece. -/
def labels : Set D := {k | k.val ∈ P.piece.points}

/-- The exact correspondence between occurring core labels and boundary coordinates. -/
def labelEquiv : P.labels ≃ d.boundaryCoordinates where
  toFun k := ⟨P.homeomorph.symm ⟨k.val.val, k.property⟩, by
    have hk : (⟨k.val.val, k.property⟩ : P.piece.points) ∈ P.piece.coreTrace := k.val.property
    rw [← P.core_image] at hk
    obtain ⟨x, hx, he⟩ := hk
    rw [← he, P.homeomorph.symm_apply_apply]
    exact hx⟩
  invFun c := ⟨⟨(P.homeomorph c.val).val, by
    have hh := P.core_image ▸ (show P.homeomorph c.val ∈
      P.homeomorph '' d.boundaryCoordinates from ⟨c.val, c.property, rfl⟩)
    exact hh⟩, (P.homeomorph c.val).property⟩
  left_inv k := by
    apply Subtype.ext
    apply Subtype.ext
    change (P.homeomorph (P.homeomorph.symm ⟨k.val.val, k.property⟩)).val = k.val.val
    exact congrArg Subtype.val (P.homeomorph.apply_symm_apply _)
  right_inv c := by
    apply Subtype.ext
    exact P.homeomorph.symm_apply_apply _

/-- The port indexed by an occurring core label. -/
def port (k : P.labels) : d.Space := d.portAt (P.labelEquiv k)

/-- Core labels index distinct seed ports. -/
theorem port_injective : Function.Injective P.port :=
  d.portAt_injective.comp P.labelEquiv.injective

/-- The label-indexed port set is precisely the original boundary-port set. -/
theorem range_port : range P.port = range d.boundaryPort := by
  rw [← d.range_portAt]
  ext x
  constructor
  · rintro ⟨k, rfl⟩
    exact ⟨P.labelEquiv k, rfl⟩
  · rintro ⟨k, rfl⟩
    exact ⟨P.labelEquiv.symm k, congrArg d.portAt (P.labelEquiv.apply_symm_apply k)⟩

/-- The continuous map from the thin seed into the carrier. -/
def map (x : d.Space) : M :=
  ⟨(P.homeomorph (d.projection x)).val, P.subset (P.homeomorph _).property⟩

/-- The parametrized map is continuous. -/
theorem continuous_map : Continuous P.map :=
  ((continuous_subtypeVal.comp P.homeomorph.continuous).comp d.continuous_projection).subtype_mk _

/-- Each label-indexed port maps to that core label. -/
theorem map_port (k : P.labels) : (P.map (P.port k)).val = k.val.val := by
  change (P.homeomorph (d.projection (d.portAt (P.labelEquiv k)))).val = k.val.val
  rw [d.projection_portAt]
  exact congrArg Subtype.val (P.homeomorph.apply_symm_apply _)

/-- Every fiber over a core point is the singleton port carrying that label. -/
theorem eq_port_of_map_val_eq (x : d.Space) (k : D) (h : (P.map x).val = k.val) :
    ∃ hk : k ∈ P.labels, x = P.port ⟨k, hk⟩ := by
  have hk : k ∈ P.labels := by
    change k.val ∈ P.piece.points
    rw [← h]
    exact (P.homeomorph (d.projection x)).property
  refine ⟨hk, d.eq_portAt_of_projection_eq x (P.labelEquiv ⟨k, hk⟩) ?_⟩
  change d.projection x = P.homeomorph.symm ⟨k.val, hk⟩
  apply P.homeomorph.injective
  rw [P.homeomorph.apply_symm_apply]
  exact Subtype.ext h

end Parametrization

/-- The binary color assigned by a carrier coloring, with red represented by false. -/
def coreColor {D : Set carrier} (c : Coloring D) (x : carrier) : Bool := by
  classical
  exact decide (x ∉ c.red)

/-- Every carrier coloring admits a parametrized seed whose prescribed port colors do not extend. -/
theorem exists_obstructing_parametrization (hCH : continuum.{0} = aleph 1)
    (d : StripData) (htrace : TraceLaws d) (c : Coloring core.points) :
    ∃ P : Parametrization d core.points (constructedSet hCH),
      Disjoint P.piece.points c.deleted ∧
      ¬∃ f : d.Space → Bool, Continuous f ∧
        ∀ k, f (d.boundaryPort k) = coreColor c (P.map (d.boundaryPort k)).val := by
  classical
  obtain ⟨C, hCM, hCP, r, a, b, hrC, haC, hbC, ha, hb⟩ := exists_constructed_witness hCH c
  let a' (n : ℕ) : C.points := ⟨a n, (haC n).2⟩
  let b' (n : ℕ) : C.points := ⟨b n, (hbC n).2⟩
  let r' : C.points := ⟨r, hrC⟩
  let color (y : C.points) : Bool := coreColor c y.val
  have ha' : Tendsto a' atTop (𝓝 r') := tendsto_subtype_rng.mpr ha
  have hb' : Tendsto b' atTop (𝓝 r') := tendsto_subtype_rng.mpr hb
  obtain ⟨e, he, hbad⟩ := exists_obstructing_homeomorph
    d.dense_boundaryCoordinates d.countable_boundaryCoordinates
    (show d.coordinate (0, 0) ∈ d.boundaryCoordinates from ⟨0, rfl⟩)
    (d.left_accumulation (0, 0)) C.dense_coreTrace (C.countable_coreTrace core.countable)
    color (fun n ↦ (c.red_subset (haC n).1).1) (fun n ↦ (hbC n).1.1)
    (fun n ↦ by simp [color, coreColor, a', (haC n).1])
    (fun n ↦ by
      have hn : b n ∉ c.red := fun h ↦ (hbC n).1.2 (Or.inr h)
      simp [color, coreColor, b', hn]) ha' hb'
  let P : Parametrization d core.points (constructedSet hCH) := ⟨C, hCM, e, he⟩
  refine ⟨P, hCP, ?_⟩
  rintro ⟨f, hf, hfc⟩
  apply hbad
  refine ⟨d.portTrace f, d.traceRegular_portTrace htrace hf, ?_⟩
  rintro x ⟨k, rfl⟩
  exact (d.portTrace_coordinate f k).trans (hfc k)

/-- Each carrier coloring has an actual parametrized thin seed detecting it. -/
theorem exists_obstructing_seed (hCH : continuum.{0} = aleph 1)
    (d : StripData) (c : Coloring core.points) :
    ∃ P : Parametrization d core.points (constructedSet hCH),
      Disjoint P.piece.points c.deleted ∧
      ¬∃ f : d.Space → Bool, Continuous f ∧
        ∀ k, f (d.boundaryPort k) = coreColor c (P.map (d.boundaryPort k)).val :=
  exists_obstructing_parametrization hCH d d.traceLaws c

end TopologyByExample.Conj5ThinSeed
