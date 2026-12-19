/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionAssembly
public import TopologyByExample.Theorems.ProjectionGenerators
import TopologyByExample.Theorems.ProjectionNegative
import TopologyByExample.Theorems.ProjectionHomologyProduct
import TopologyByExample.Theorems.ProjectionHomologyWedge
import TopologyByExample.Spaces.CWCircleBase
import TopologyByExample.Spaces.CWSuspendedPlane
import Mathlib.Tactic.FinCases

/-!
# Two homology patterns with infinitely many generators

At the natural numbers along a line attach either suspended circles or
suspended projective planes, then multiply by a two-sphere. The suspended
circles supply infinitely many independent homology classes of infinite order.
The suspended projective planes supply infinitely many independent torsion
classes while retaining finite total rational homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.IndependentProjection

open CWComplexes CWManifolds

/-- Torsion-free homology can fail to be finitely generated when no
Euler characteristic is required. -/
theorem inputs_free_homology : Inputs (Generators.changes [13, 30]) := by
  have h : Generators.changes [13, 30] = LineWedge.homologyChanges True := by
    funext i
    fin_cases i <;> simp [Generators.changes, LineWedge.homologyChanges]
  rw [h]
  have := circle_cwComplexSpace
  have : PathConnectedSpace Circle := cw_connected_nonempty_pathConnected
  obtain ⟨hc, hk, hs, ht, -⟩ := suspension_cw circle_torsionFreeHomology
    (hasEuler_zero_iff.mpr circle_eulerCharacteristicZero)
  let g := Pole.goodBasepoint (1 : Circle)
  have h₂ : Nontrivial (SingularHomology ℤ (CWSuspension Circle) 2) := by
    apply not_subsingleton_iff_nontrivial.mp
    intro _
    exact circle_not_trivialFirstHomology
      ⟨(CWSuspension.shift (X := Circle) ℤ (Nat.succ_pos 0)).symm.toEquiv.subsingleton⟩
  exact LineWedge.inputs g (Pole.retraction (1 : Circle)) (CountableWedge.simplyConnectedSpace g)
    (iff_true_intro (torsionFree_countableWedge g ht))
    (CountableWedge.not_finitelyGeneratedHomologySpace h₂) (fun hn ↦ (hn trivial).elim)

/-- Infinitely generated homology with torsion is compatible with finite
total rational homology. -/
theorem inputs_torsion_homology : Inputs (Generators.changes [25, 30]) := by
  have h : Generators.changes [25, 30] = LineWedge.homologyChanges False := by
    funext i
    fin_cases i <;> simp [Generators.changes, LineWedge.homologyChanges]
  rw [h]
  have := RealProjectivePlane.compactSpace
  have := RealProjectivePlane.t2Space
  have := SuspendedPlane.cwComplexSpace
  have := SuspendedPlane.compact
  exact LineWedge.inputs CountableWedgeMooreZ2.goodBasepointMooreZ2
    (Pole.retraction rp2Basepoint) CountableWedgeMooreZ2.simplyConnectedSpace
    (iff_false_intro (CountableWedge.not_torsionFreeHomologySpace SuspendedPlane.torsion))
    CountableWedgeMooreZ2.not_finitelyGeneratedHomologySpace
    (fun _ ↦ CountableWedgeMooreZ2.rationallyAcyclicSpace)

end TopologyByExample.IndependentProjection
