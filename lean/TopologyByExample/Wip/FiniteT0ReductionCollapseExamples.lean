/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart01
public import TopologyByExample.Wip.FiniteT0ReductionCollapseCertificate

/-!
# Graph collapses for two reduction candidates

The 18-point reduced candidate and the 21-point connected component of the 22-point
reduced candidate from the first neighbourhood pass have explicit collapse certificates.
The 22-point candidate's other component is an isolated point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology PreAbstractSimplicialComplex

namespace TopologyByExample.FinitePoset.CollapseExamples

namespace Reduced21

/-- Lower-set masks of the candidate. -/
def code : FinitePoset.Code := ⟨
  [1, 2, 4, 8, 16, 32, 64, 131, 273, 580, 1096, 2067, 4127, 8232, 16420, 32864, 90220,
    172158, 295024, 819313, 1359998], by decide +kernel⟩

private def pt (i : ℕ) : code.Space :=
  ⟨i % code.n, Nat.mod_lt _ (by decide)⟩

private def root : code.Space := pt 0

private def parent (a : code.Space) : code.Space :=
  pt ([0, 7, 12, 12, 8, 19, 19, 0, 0, 2, 3, 0, 0, 3, 2, 19, 2, 1, 19, 0, 1].getD a.val 0)

private def level (a : code.Space) : ℕ :=
  [0, 2, 2, 2, 2, 2, 2, 1, 1, 3, 3, 1, 1, 3, 3, 2, 3, 3, 2, 1, 3].getD a.val 0

private theorem tree : ∀ a ≠ root,
    level (parent a) < level a ∧ (a ≤ parent a ∨ parent a ≤ a) := by decide +kernel

private def certificate : List (Finset code.Space × code.Space) :=
  [
    ({pt 2, pt 16}, pt 14),
    ({pt 3, pt 16}, pt 13),
    ({pt 3, pt 17}, pt 13),
    ({pt 6, pt 17}, pt 15),
    ({pt 4, pt 19}, pt 18),
    ({pt 5, pt 15, pt 19}, pt 18),
    ({pt 6, pt 15, pt 19}, pt 18),
    ({pt 2, pt 20}, pt 14),
    ({pt 4, pt 20}, pt 18),
    ({pt 5, pt 15, pt 20}, pt 18),
    ({pt 6, pt 15, pt 20}, pt 18),
    ({pt 14, pt 16}, pt 5),
    ({pt 13, pt 16}, pt 5),
    ({pt 13, pt 17}, pt 5),
    ({pt 15, pt 17}, pt 5),
    ({pt 5, pt 19}, pt 18),
    ({pt 15, pt 19}, pt 18),
    ({pt 6, pt 19}, pt 18),
    ({pt 14, pt 20}, pt 5),
    ({pt 15, pt 20}, pt 18),
    ({pt 6, pt 20}, pt 18),
    ({pt 6, pt 15}, pt 18),
    ({pt 5, pt 15}, pt 18),
    ({pt 5, pt 20}, pt 18)
  ]

set_option maxRecDepth 4096 in
set_option maxHeartbeats 2000000 in
-- Kernel reduction checks all listed collapses and all triples of vertices.
private theorem certificate_valid :
    IsGraphCollapse certificate (McCord.orderComplex code.Space) := by decide +kernel

/-- The candidate is aspherical, by the certified simplicial collapse to a graph. -/
theorem aspherical : AsphericalSpace code.Space := by
  let : PathConnectedSpace (WithUpperSet code.Space) :=
    McCord.pathConnectedSpace_of_comparability_tree root parent level tree
  exact (Homeomorph.asphericalSpace_iff
    (Topology.IsUpperSet.WithUpperSetHomeomorph (α := code.Space))).mp
    (McCord.asphericalSpace_and_freeGroup_of_collapseCertificate certificate_valid).1

assert_standard_axioms aspherical

end Reduced21


namespace Reduced18

/-- Lower-set masks of the candidate. -/
def code : FinitePoset.Code := ⟨
  [1, 2, 4, 8, 16, 32, 72, 145, 290, 527, 1072, 2124, 5176, 8783, 16819, 33844, 99388,
    165823], by decide +kernel⟩

private def pt (i : ℕ) : code.Space :=
  ⟨i % code.n, Nat.mod_lt _ (by decide)⟩

private def root : code.Space := pt 0

private def parent (a : code.Space) : code.Space :=
  pt ([0, 9, 9, 9, 7, 14, 13, 0, 14, 0, 17, 2, 4, 0, 0, 17, 4, 0].getD a.val 0)

private def level (a : code.Space) : ℕ :=
  [0, 2, 2, 2, 2, 2, 2, 1, 2, 1, 2, 3, 3, 1, 1, 2, 3, 1].getD a.val 0

private theorem tree : ∀ a ≠ root,
    level (parent a) < level a ∧ (a ≤ parent a ∨ parent a ≤ a) := by decide +kernel

private def certificate : List (Finset code.Space × code.Space) :=
  [
    ({pt 3, pt 11}, pt 6),
    ({pt 4, pt 12}, pt 10),
    ({pt 5, pt 12}, pt 10),
    ({pt 0, pt 13}, pt 9),
    ({pt 1, pt 13}, pt 9),
    ({pt 2, pt 13}, pt 9),
    ({pt 6, pt 13}, pt 3),
    ({pt 0, pt 14}, pt 7),
    ({pt 1, pt 14}, pt 8),
    ({pt 4, pt 14}, pt 7),
    ({pt 5, pt 14}, pt 8),
    ({pt 2, pt 16}, pt 15),
    ({pt 4, pt 10, pt 16}, pt 15),
    ({pt 5, pt 10, pt 16}, pt 15),
    ({pt 3, pt 17}, pt 9),
    ({pt 4, pt 10, pt 17}, pt 15),
    ({pt 5, pt 10, pt 17}, pt 15),
    ({pt 0, pt 9}, pt 17),
    ({pt 1, pt 9}, pt 17),
    ({pt 9, pt 13}, pt 3),
    ({pt 2, pt 9}, pt 17),
    ({pt 0, pt 7}, pt 17),
    ({pt 1, pt 8}, pt 17),
    ({pt 4, pt 7}, pt 17),
    ({pt 5, pt 8}, pt 17),
    ({pt 2, pt 15}, pt 17),
    ({pt 4, pt 16}, pt 15),
    ({pt 10, pt 16}, pt 15),
    ({pt 5, pt 16}, pt 15),
    ({pt 4, pt 10}, pt 15),
    ({pt 10, pt 17}, pt 15),
    ({pt 5, pt 10}, pt 15),
    ({pt 4, pt 17}, pt 15),
    ({pt 5, pt 17}, pt 15)
  ]

set_option maxRecDepth 4096 in
set_option maxHeartbeats 2000000 in
-- Kernel reduction checks all listed collapses and all triples of vertices.
private theorem certificate_valid :
    IsGraphCollapse certificate (McCord.orderComplex code.Space) := by decide +kernel

/-- The candidate is aspherical, by the certified simplicial collapse to a graph. -/
theorem aspherical : AsphericalSpace code.Space := by
  let : PathConnectedSpace (WithUpperSet code.Space) :=
    McCord.pathConnectedSpace_of_comparability_tree root parent level tree
  exact (Homeomorph.asphericalSpace_iff
    (Topology.IsUpperSet.WithUpperSetHomeomorph (α := code.Space))).mp
    (McCord.asphericalSpace_and_freeGroup_of_collapseCertificate certificate_valid).1

assert_standard_axioms aspherical

end Reduced18

end TopologyByExample.FinitePoset.CollapseExamples
