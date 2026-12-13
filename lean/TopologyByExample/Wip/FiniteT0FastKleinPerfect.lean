/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastKleinLoops
public import TopologyByExample.Wip.FiniteT0FastPerfectModel
public import TopologyByExample.Wip.FiniteT0FastProductLoops
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An aspherical perfect group with torsion in higher homology

Take the product of the Klein bottle and a circle. Its three coordinate
loops detect all abelian representations. Killing them by attachments
to acyclic spaces preserves the shifted homology of the Klein bottle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.DoubleCylinder

open AsphericalUnion CategoryTheory Pi1Cert.Examples FiniteT0

variable {A X : Type} [PartialOrder A] [PartialOrder X] [TopologicalSpace A]
    [Topology.IsUpperSet A] [TopologicalSpace X] [Topology.IsUpperSet X]

private theorem Detects.product [PathConnectedSpace A] [PathConnectedSpace X]
    {fs : List (A →o X)} (h : Detects fs) (a : A) (x : X) :
    Detects (horizontal x :: fs.map (fun f ↦ (vertical a).comp f)) := by
  intro M _ F hs
  have hh := hs (horizontal x) List.mem_cons_self
  have hv : TrivialOnLoops (FundamentalGroupoid.map (continuousMap (vertical a)) ⋙ F) := by
    apply h M
    intro f hf
    rw [← Functor.assoc, ← FundamentalGroupoid.map_comp]
    exact hs _ (List.mem_cons_of_mem _ (List.mem_map.mpr ⟨f, hf, rfl⟩))
  apply TrivialOnLoops.of_point (a, x)
  intro p
  obtain ⟨u, v, rfl⟩ := splitLoops a x p
  rw [map_mul]
  exact (congrArg₂ (· * ·) (hv x v) (hh a u)).trans (one_mul _)

theorem klein_perfect : HasPerfectModel := by
  have := circle4_pathConnectedSpace
  have := kleinQuotient_pathConnectedSpace
  have h := CircleProduct.values FastKlein.kleinQuotientData.agrees
  have := h.aspherical.mpr rfl
  have d := axes_detect.product (Classical.arbitrary circle4Code.Space)
    (Classical.arbitrary kleinQuotientCode.Space)
  exact Detects.perfectModel _ d HigherHomology.klein CircleProduct.euler.ge
    (fun ht ↦ (Bool.false_ne_true (h.trivialFirstHomology.mp ht)).elim)

assert_standard_axioms klein_perfect

end TopologyByExample.FinitePoset.DoubleCylinder
