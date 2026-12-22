/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.ChainEquiv
public import TopologyByExample.Slices.Dispersion.Circle
public import TopologyByExample.Slices.Dispersion.Mix
import TopologyByExample.Slices.Dispersion.PetalsArcs
import TopologyByExample.Slices.Dispersion.PetalsFacts
import Mathlib.Topology.Separation.Connected
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A dispersion set for the countable bouquet of circles

Remove all copies of a countable dispersion set of the circle. The common
coordinate of any remaining connected set is constant. Each projection then
takes at most two values, so it too is constant. Together the coordinates
separate all points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.PilotPetals

/-- Pull back a dispersion set under the common coordinate. -/
theorem dispersion {X : Type} [TopologicalSpace X] [T1Space X] (o : X)
    (h : HasCountableDispersionSet X) : HasCountableDispersionSet (Space o) := by
  obtain ⟨D, hd, ht⟩ := h.exists_set
  refine ⟨coord ⁻¹' D, ?_, ?_⟩
  · refine (countable_iUnion (fun i ↦ hd.image (petal o i))).mono ?_
    intro z hz
    obtain ⟨i, x, rfl⟩ := cover z
    exact mem_iUnion.mpr ⟨i, x, hz, rfl⟩
  intro S hs hp x hx y hy
  have hcoord : (coord '' S).Subsingleton :=
    ht _ (image_subset_iff.mpr hs) (hp.image coord continuous_coord.continuousOn)
  have hc (z : Space o) (hz : z ∈ S) : coord z = coord x :=
    hcoord (mem_image_of_mem _ hz) (mem_image_of_mem _ hx)
  refine Subtype.ext (Prod.ext (hc y hy).symm (funext fun i ↦ ?_))
  change proj i x = proj i y
  by_contra hn
  have hf : (proj i '' S).Finite := by
    refine ((finite_singleton (coord x)).insert o).subset ?_
    rintro _ ⟨z, hz, rfl⟩
    exact (proj_cases i z).imp_right (fun e ↦ e.trans (hc z hz))
  exact (hp.image (proj i) (continuous_proj i).continuousOn).infinite_of_nontrivial
    ⟨_, mem_image_of_mem _ hx, _, mem_image_of_mem _ hy, hn⟩ hf

end TopologyByExample.PilotPetals

namespace TopologyByExample.PilotChain

open PilotPetals

/-- Rotating the first petal after projection has no fixed point. -/
theorem not_fixedPointProperty : ¬FixedPointProperty Space := by
  intro h
  have := Circle.nontrivial
  obtain ⟨a, ha⟩ := exists_ne (1 : Circle)
  obtain ⟨z, hz⟩ := h.out (fun z ↦ petal 1 0 (a * proj 0 z))
    ((continuous_petal _ _).comp (continuous_const.mul (continuous_proj _)))
  have he := congrArg (proj 0) hz
  rw [proj_petal] at he
  exact ha (mul_right_cancel (he.trans (one_mul _).symm))

/-- The uniform bouquet has positive dispersion and semilocal contractibility,
infinite-rank homology, nontrivial first homology and no fixed-point property. -/
theorem mix : Pilot.Mix True True True True False True True True True True False True False := by
  obtain ⟨-, -, -, hz, -, -, hd, hm, _⟩ := Pilot.circleSummand
  obtain ⟨ht, hh, hg⟩ := algebra
  have := Circle.nontrivial
  have := PilotPetals.pathConnectedSpace (1 : Circle)
  exact ⟨Space, inferInstance, inferInstance, ⟨root 1, isClosed_singleton⟩,
    iff_true_intro (alphaOne _), iff_true_intro (baireSpace _),
    iff_true_intro (countableDimensionalSpace _ hz), iff_true_intro (countablePiWeight _),
    iff_false_intro hg, iff_true_intro (dispersion _ (hd.mpr trivial)),
    iff_true_intro (semiContractible hm pointed), iff_true_intro (stronglyParacompact _),
    iff_true_intro (subparacompact _), iff_true_intro ht, iff_false_intro hh,
    iff_true_intro (weightAtMostContinuum _), iff_false_intro not_fixedPointProperty⟩

assert_standard_axioms mix

end TopologyByExample.PilotChain
