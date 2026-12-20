/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.CompactStarBases
public import TopologyByExample.Slices.Dispersion.CompactStarFixed
import all TopologyByExample.Slices.Dispersion.TailCover

/-!
# Compact star factors for the two basis bounds

The real-indexed cylinder has weight at most continuum but no countable
π-base. Its marked point lies over an arm tip, making the singleton a Gδ.
The star indexed by the power set of the reals supplies a compact
contractible fibre of weight greater than continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Topology Set
open scoped unitInterval

namespace TopologyByExample.PilotCompactStar

open PolishSpaces Refinements

/-- The bottom point of the cylinder over one arm tip. -/
@[expose] def root : Cylinder ℝ := (arm 0 1, 0)

/-- The root is closed. -/
theorem closed_root : IsClosed ({root} : Set (Cylinder ℝ)) := isClosed_singleton

/-- Requiring one star coordinate to equal one determines the entire arm tip. -/
theorem isGδ_root : IsGδ ({root} : Set (Cylinder ℝ)) := by
  have he : ({root} : Set (Cylinder ℝ)) = ((proj 0 ∘ Prod.fst) ⁻¹' {1}) ∩ (Prod.snd ⁻¹' {0}) := by
    ext x
    constructor
    · rintro rfl
      exact ⟨proj_arm _ _, rfl⟩
    rintro ⟨hx, ht⟩
    have hp : proj 0 x.1 = 1 := hx
    exact Prod.ext ((arm_proj (hp ▸ one_ne_zero : proj 0 x.1 ≠ 0)).symm.trans
      (congrArg (arm 0) hp)) ht
  rw [he]
  exact ((IsGδ.singleton _).preimage ((proj 0).continuous.comp continuous_fst)).inter
    ((IsGδ.singleton _).preimage continuous_snd)

/-- The simultaneous contraction is stationary at the marked point. -/
def contraction :
    (ContinuousMap.const (Cylinder ℝ) root).HomotopyRel (ContinuousMap.id (Cylinder ℝ)) {root} where
  toFun p := (pointed root.1 (p.1, p.2.1), Icc.convexComb 0 p.2.2 p.1)
  continuous_toFun := ((pointed root.1).continuous.comp (continuous_fst.prodMk
    (continuous_fst.comp continuous_snd))).prodMk (Icc.continuous_convexComb_prod.comp
      (continuous_const.prodMk ((continuous_snd.comp continuous_snd).prodMk continuous_fst)))
  map_zero_left := fun x ↦ Prod.ext ((pointed root.1).map_zero_left _) (Icc.convexComb_zero _ _)
  map_one_left := fun x ↦ Prod.ext ((pointed root.1).map_one_left _) (Icc.convexComb_one _ _)
  prop' := by
    rintro t x (rfl : x = root)
    exact Prod.ext ((pointed root.1).eq_snd t rfl) (Icc.convexComb_eq _ _)

variable {J : Type} [Nonempty J]

/-- The product of a star and an interval has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet (Cylinder J) :=
  Pilot.no_dispersion_of_embedding
    ((embedding_arm (Classical.arbitrary J)).prodMap IsEmbedding.id) Pilot.square_no_dispersion

/-- Products preserve arc connectedness. -/
theorem arcConnectedSpace_cylinder : ArcConnectedSpace (Cylinder J) := by
  have := injectivelyPathConnectedSpace_unitInterval
  exact Pilot.arcs_prod arcConnectedSpace inferInstance

/-- Products preserve local arc connectedness. -/
theorem locallyArcConnectedSpace_cylinder : LocallyArcConnectedSpace (Cylinder J) := by
  have := locallyInjectivelyPathConnectedSpace_unitInterval
  exact Pilot.local_arcs_prod locallyArcConnectedSpace inferInstance

/-- Intact slices connect the complement of every singleton. -/
theorem punctured (p : Cylinder J) : IsPreconnected ({p}ᶜ : Set (Cylinder J)) :=
  Pilot.preconnected_punctured_prod p

/-- The cylinder has no cut points. -/
theorem not_hasCutPoint : ¬ HasCutPoint (Cylinder J) := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  exact hp (punctured p)

omit [Nonempty J] in
/-- Compact Hausdorff stars are subparacompact. -/
theorem subparacompact : SubparacompactSpace (Space J) := Pilot.subparacompact_compact

omit [Nonempty J] in
/-- Compact Hausdorff cylinders are subparacompact. -/
theorem subparacompact_cylinder : SubparacompactSpace (Cylinder J) := Pilot.subparacompact_compact

omit [Nonempty J] in
/-- Compact Hausdorff cylinders are strongly paracompact. -/
theorem stronglyParacompact_cylinder : StronglyParacompactSpace (Cylinder J) :=
  strong_of_paracompact

omit [Nonempty J] in
/-- Compact Hausdorff cylinders are Baire. -/
theorem baireSpace_cylinder : BaireSpace (Cylinder J) := inferInstance

end TopologyByExample.PilotCompactStar
