/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastJoinRows
public import TopologyByExample.Wip.FiniteT0FastPerfectRows
public import TopologyByExample.Wip.FiniteT0FullAsphericalTorsionFinite
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Free involutions with perfect fundamental group and homology torsion

The degree-two cylinder is rationally acyclic and has torsion in integral
homology. Attach two copies at exchanged points. Each contributes zero
reduced Euler characteristic. We can therefore choose the Euler
characteristic independently by including a pair of homology spheres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.PerfectWedge

open FiniteT0 UpperBound SphereProduct CWComplexes HigmanAspherical.FreeSeam

open DoubleCylinder

/-- Use a maximal vertex on the final attaching circle of the degree-two cylinder. -/
@[expose] def degreeSide : Side false 1 true := by
  let x : Degree.C₄ := ⟨2, by decide⟩
  have hx : IsMax x := by
    change ∀ ⦃y : Degree.C₄⦄, x ≤ y → y ≤ x
    decide +kernel
  have hm : IsMax (mid x : Degree.Model) := by
    rintro (y | y | y) h
    · exact False.elim h
    · exact False.elim h
    · exact hx h
  have hq := Degree.homology.1
  exact ⟨Degree.concrete, ⟨mid x, hm⟩, hq.pathConnected, Degree.model_aspherical,
    iff_of_true Degree.homology.2.1 rfl, iff_of_false Degree.homology.2.2 Bool.false_ne_true,
    JoinRows.rational_euler hq⟩

/-- Attach two degree-two cylinders without changing the Euler number. -/
@[expose] def torsionZero : Free false 0 := freeBlock.attachPair degreeSide

/-- Add the same two attachments to the negative Euler example. -/
@[expose] def torsionNegative : Free false (-2) := negative.attachPair degreeSide

/-- The connected example with the requested Euler and symmetry coordinates. -/
@[expose] def torsionConnectedModel (eu ab : Bool) :
    Certified ((if eu then 3296732160 else 1149248512) + (if ab then 128 else 0)) := by
  refine ⟨if eu then torsionZero.connectedModel ab else torsionNegative.connectedModel ab, ?_⟩
  unfold Model.Realises
  have eq : profile (values false) eu ab true =
      wordRow32 ((if eu then 3296732160 else 1149248512) + (if ab then 128 else 0)) := by
    funext i
    cases eu <;> cases ab <;> fin_cases i <;> rfl
  rw [← eq]
  cases eu
  · exact torsionNegative.connected_agrees ab
  · exact torsionZero.connected_agrees ab

/-- Add two isolated points to the model whose Euler number is two less. -/
@[expose] def torsionIsolatedModel (eu ab : Bool) :
    Certified ((if eu then 3298821120 else 1151337472) + (if ab then 128 else 0)) := by
  refine ⟨if eu then torsionNegative.isolatedModel ab else torsionZero.isolatedModel ab, ?_⟩
  unfold Model.Realises
  have eq : symmetryRow false true (values false) eu ab true =
      wordRow32 ((if eu then 3298821120 else 1151337472) + (if ab then 128 else 0)) := by
    funext i
    cases eu <;> cases ab <;> fin_cases i <;> rfl
  rw [← eq]
  cases eu
  · exact torsionZero.isolated_agrees ab
  · exact torsionNegative.isolated_agrees ab

theorem torsionConnected (eu ab : Bool) :
    wordRow32 ((if eu then 3296732160 else 1149248512) + (if ab then 128 else 0)) ∈
      realisedRows := (torsionConnectedModel eu ab).mem

theorem torsionIsolated (eu ab : Bool) :
    wordRow32 ((if eu then 3298821120 else 1151337472) + (if ab then 128 else 0)) ∈
      realisedRows := (torsionIsolatedModel eu ab).mem

assert_standard_axioms torsionConnected
assert_standard_axioms torsionIsolated

end TopologyByExample.FinitePoset.PerfectWedge
