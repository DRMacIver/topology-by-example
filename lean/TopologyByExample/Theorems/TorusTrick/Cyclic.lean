/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusTrick.Band
import Mathlib.Topology.OpenPartialHomeomorph.Constructions
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cyclic charts along the faces of a three-torus

The planar bands can be inserted in two adjacent pairs of coordinates.
Near any pair of seams this does not depend on the choice of first face,
since the first coordinate of every band fits in the straight patch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric

namespace TopologyByExample.FixedPointIndex.TorusTrick

open Real

/-- Three-space with the maximum norm. -/
abbrev E := Fin 3 → ℝ

theorem ext3 {x y : E} (ha : x 0 = y 0) (hb : x 1 = y 1) (hc : x 2 = y 2) : x = y := by
  funext i
  fin_cases i
  · exact ha
  · exact hb
  · exact hc

/-- Flatten the coordinates into a product to insert two planar bands. -/
def split : E ≃ₜ ℝ × ℝ × ℝ where
  toFun x := (x 0, x 1, x 2)
  invFun p := ![p.1, p.2.1, p.2.2]
  left_inv _ := ext3 rfl rfl rfl
  right_inv _ := rfl
  continuous_toFun := by fun_prop
  continuous_invFun := by
    apply continuous_pi
    intro i
    fin_cases i
    · exact continuous_fst
    · exact continuous_snd.fst
    · exact continuous_snd.snd

/-- The cyclic permutation taking the second coordinate to the first. -/
def rot : E ≃ₜ E :=
  split.trans (((Homeomorph.prodComm ℝ (ℝ × ℝ)).trans
    (Homeomorph.prodAssoc ℝ ℝ ℝ)).trans split.symm)

theorem rot3 (x : E) : rot (rot (rot x)) = x := ext3 rfl rfl rfl

/-- Apply the band on the last two coordinates and then on the first two. -/
def front (x : E) : E :=
  let z := band (x 1, x 2)
  let w := band (x 0, z.1)
  ![w.1, w.2, z.2]

theorem front_local : IsLocalHomeomorph front := by
  have hb : IsLocalHomeomorph (Prod.map id band : ℝ × ℝ × ℝ → ℝ × ℝ × ℝ) := by
    intro x
    obtain ⟨e, he, h⟩ := band_local x.2
    rw [h]
    exact ⟨(Homeomorph.refl ℝ).toOpenPartialHomeomorph.prod e, ⟨mem_univ _, he⟩, rfl⟩
  have hc : IsLocalHomeomorph (Prod.map band id : (ℝ × ℝ) × ℝ → (ℝ × ℝ) × ℝ) := by
    intro x
    obtain ⟨e, he, h⟩ := band_local x.1
    rw [h]
    exact ⟨e.prod (Homeomorph.refl ℝ).toOpenPartialHomeomorph, ⟨he, mem_univ _⟩, rfl⟩
  let e := (Homeomorph.prodAssoc ℝ ℝ ℝ).symm
  exact (split.trans e).symm.isLocalHomeomorph.comp
    (hc.comp (e.isLocalHomeomorph.comp (hb.comp split.isLocalHomeomorph)))

theorem front_rotate {x : E} (ha : |x 0| < π / 3) (hc : |x 2| < π / 3) :
    front (rot x) = rot (front x) := by
  have h := band_seam hc (show |x 0| < π / 2 by linarith [pi_pos])
  have hw := band_seam ha (band_fst (x 1, x 2))
  change ![(band (x 1, (band (x 2, x 0)).1)).1, (band (x 1, (band (x 2, x 0)).1)).2,
    (band (x 2, x 0)).2] =
      ![(band (x 0, (band (x 1, x 2)).1)).2, (band (x 1, x 2)).2,
        (band (x 0, (band (x 1, x 2)).1)).1]
  rw [h, hw]

theorem front_eq {x : E} (ha : |x 0| < π / 3) (hb : |x 1| < π / 3)
    (hc : |x 2| < π / 3) : front x = x := by
  unfold front
  rw [band_seam hb (show |x 2| < π / 2 by linarith [pi_pos])]
  dsimp only
  rw [band_seam ha (show |x 1| < π / 2 by linarith [pi_pos])]
  exact ext3 rfl rfl rfl

end TopologyByExample.FixedPointIndex.TorusTrick
