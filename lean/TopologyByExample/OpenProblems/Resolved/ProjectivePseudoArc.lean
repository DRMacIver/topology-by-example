/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import all TopologyByExample.OpenProblems.Resolved.ProjectiveRefinements
import TopologyByExample.Theorems.PolishSpacesPseudoArc
import TopologyByExample.Theorems.PolishSpacesClassic2
import TopologyByExample.Theorems.HomogeneousCutLine
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.PolishSpacesSphereRP2

/-!
# The real projective plane over the pseudo-arc

A continuous self-map sends each projective fibre into a single fibre because
the pseudo-arc contains no nonconstant paths. First take a fixed point of the
induced map of the pseudo-arc, then one of the restriction to its fibre.
A countable dense grid and its extension by a point on a previously unused
fibre are inequivalent under homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.ProjectivePseudoArc

open PolishSpaces TopologicalSpace

private noncomputable abbrev A := PseudoArcConstruction.Space
private abbrev P := RealProjectivePlane

attribute [local instance] RealProjectivePlane.metrizableSpace RealProjectivePlane.compactSpace
  RealProjectivePlane.pathPreconnectedSpace RealProjectivePlane.nontrivial
  PseudoArcConstruction.totallyPathDisconnectedSpace

private theorem fixed : FixedPointProperty (A × P) := by
  constructor
  intro f hf
  obtain ⟨p⟩ := RealProjectivePlane.nonempty
  obtain ⟨a, ha⟩ := pseudoArc_fixedPointProperty.out (fun a ↦ (f (a, p)).1)
    (hf.fst.comp (continuous_id.prodMk continuous_const))
  obtain ⟨r, hr⟩ := realProjectivePlane_fixedPointProperty.out (fun r ↦ (f (a, r)).2)
    (hf.snd.comp (continuous_const.prodMk continuous_id))
  have he : (f (a, r)).1 = (f (a, p)).1 :=
    TotallyPathDisconnectedSpace.eq_of_joined _ _ ((PathPreconnectedSpace.joined r p).map
      (hf.fst.comp (continuous_const.prodMk continuous_id)))
  exact ⟨(a, r), Prod.ext (he.trans ha) hr⟩

/-- TBE-OP-11620 has a compact homogeneous Polish witness. -/
public theorem op11620 : FrontierMined.PolishObstructionRowMUA11620 := by
  have : Uncountable A := HomogeneousCut.uncountable
  have : HomogeneousSpace A := pseudoArc_homogeneous
  have : HomogeneousSpace P := realProjectivePlane_homogeneous
  have : IsCompletelyMetrizableSpace P :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  refine ⟨A × P, inferInstance, inferInstance, inferInstance, ?_, fixed, prod_homogeneous,
    ProjectiveRefinements.not_cdh⟩
  intro h
  obtain ⟨a⟩ := (inferInstance : Nonempty A)
  obtain ⟨p, q, hpq⟩ := exists_pair_ne P
  exact hpq (congrArg Prod.snd (h.eq_of_joined (a, p) (a, q)
    ((PathPreconnectedSpace.joined p q).map (continuous_const.prodMk continuous_id))))

end TopologyByExample.OpenProblems.Resolved.ProjectivePseudoArc
