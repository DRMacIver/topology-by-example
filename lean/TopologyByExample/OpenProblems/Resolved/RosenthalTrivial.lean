/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rosenthal.CubeRosenthal
public import TopologyByExample.OpenProblems.Resolved.RosenthalUniversal

/-!
# A Polish group without faithful Rosenthal representations

The semidirect product of continuous real functions on Cantor space and its
homeomorphism group is Polish. All its Rosenthal representations annihilate
the constant functions. By universality, the homeomorphism group of the
Hilbert cube has no faithful Rosenthal representation either. In fact all
its Rosenthal representations are trivial.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open TopologicalSpace
open TopologyByExample.Banach TopologyByExample.OpenProblems.RecentProgress3Part2
open scoped TopologyByExample.Banach.Semidirect

namespace TopologyByExample.OpenProblems.Resolved.RosenthalRepresentations

attribute [local instance] homeomorphTopology

/-- Bundle a strongly continuous representation in the catalogue formulation. -/
def actionOfRep {G V : Type} [Group G] [TopologicalSpace G]
    [NormedAddCommGroup V] [NormedSpace ℝ V]
    {ρ : G → V → V} (h : IsStronglyContIsoRep G V ρ) : StrongLinearAction G V where
  act g :=
    { toFun := ρ g
      map_add' := (h.1 g).1
      map_smul' := (h.1 g).2.1
      norm_map' := (h.1 g).2.2.1 }
  one_act := h.2.1
  mul_act := h.2.2.1
  continuous_act := h.2.2.2

/-- Every strong isometric representation of the Hilbert cube group on
a Rosenthal Banach space is trivial. -/
theorem rosenthal_trivial_hilbertCube {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]
    {ρ : (HilbertCube ≃ₜ HilbertCube) → V → V} (hV : IsRosenthalBanach V)
    (h : IsStronglyContIsoRep _ V ρ) (g : HilbertCube ≃ₜ HilbertCube) (v : V) :
    ρ g v = v :=
  HomeomorphismGroup.trivial_of_rosenthal (actionOfRep h) hV.2 g v

/-- The Cantor semidirect product has no faithful Rosenthal representation. -/
theorem not_rosenthalRepresentable_motion : ¬ IsRosenthalRepresentable CantorColour.Motion := by
  rintro ⟨V, _, _, ρ, hV, h, hi, _⟩
  refine CantorColour.translate_one_ne (hi (funext fun v ↦ ?_))
  exact (CantorColour.act_const (actionOfRep h) v hV.2 1).trans (h.2.1 v).symm

/-- TBE-OP-0637. Some Polish groups have no Rosenthal representation embedding. -/
theorem op0637 : ¬ GlasnerMegrelishviliPolishGroupRosenthalRepresentable :=
  fun h ↦ not_rosenthalRepresentable_motion
    (h _ CantorColour.isTopologicalGroup_motion CantorColour.polishSpace_motion)

/-- TBE-OP-0836. The homeomorphism group of the Hilbert cube is such a group. -/
theorem op0836 : ¬ GlasnerMegrelishviliHomeoHilbertCubeRosenthalRepresentable :=
  fun h ↦ op0637 (op0836_iff_op0637.mp h)

end TopologyByExample.OpenProblems.Resolved.RosenthalRepresentations
