/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Surface
public import TopologyByExample.Spaces.Octagon.SurfaceHomology
import Mathlib.Tactic.FinCases

/-!
# Counting crossings of the three annuli

Give each seam an integer weight. Applying the weights to the
Mayer–Vietoris boundary counts the signed passages through the
annuli. Relabelling the surface pulls back the weights by the
same permutation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Equiv Topology
open scoped ContinuousMap

namespace TopologyByExample.FiveLetters

open CWOctagon CWOctagon.Bridge CWOctagon.Cuffs

attribute [local instance] circle_path
attribute [local instance high] Prod.instModule

/-- The sum of three weighted point counts. -/
def weighted (w : Fin 3 → ℤ) : H Turn 0 × H Turn 0 × H Turn 0 →+ ℤ where
  toFun z := w 0 * singularHomologyZeroAug ℤ Turn z.1 +
    (w 1 * singularHomologyZeroAug ℤ Turn z.2.1 + w 2 * singularHomologyZeroAug ℤ Turn z.2.2)
  map_zero' := by simp
  map_add' x y := by simp only [Prod.fst_add, Prod.snd_add, map_add, mul_add]; abel

/-- Weight a class of the disjoint union of the three circles. -/
def count (w : Fin 3 → ℤ) : H Cuffs 0 →+ ℤ :=
  (weighted w).comp (threeH (fun _ ↦ Turn) 0).symm.toAddEquiv.toAddMonoidHom

theorem count_three (w : Fin 3 → ℤ) (x : H Turn 0 × H Turn 0 × H Turn 0) :
    count w (threeH (fun _ ↦ Turn) 0 x) = weighted w x :=
  congrArg (weighted w) ((threeH (fun _ ↦ Turn) 0).symm_apply_apply x)

theorem count_triple (w : Fin 3 → ℤ) (a b c : ℤ) :
    count w (triple (pointClass Turn) a b c) = w 0 * a + (w 1 * b + w 2 * c) := by
  have he : singularHomologyZeroAug ℤ Turn (pointClass Turn) = 1 :=
    (pathConnectedSingularHomologyZeroEquiv ℤ (X := Turn)).apply_symm_apply 1
  rw [triple_eq, count_three]
  simp [weighted, map_zsmul, he]

theorem count_one (w : Fin 3 → ℤ) (i : Fin 3) :
    count w (onCuff i (pointClass Turn)) = w i := by
  fin_cases i
  · simpa [triple] using count_triple w 1 0 0
  · simpa [triple] using count_triple w 0 1 0
  · simpa [triple] using count_triple w 0 0 1

theorem changeCuffs_one_point (g : Perm (Fin 3)) (i : Fin 3) :
    hmap (changeCuffs g) 0 (onCuff i (pointClass Turn)) = onCuff (g i) (pointClass Turn) := by
  have h : (changeCuffs g).comp (summand (fun _ : Fin 3 ↦ Turn) i) =
      (summand (fun _ : Fin 3 ↦ Turn) (g i)).comp (changeAngle g i) := rfl
  rw [onCuff, onCuff, ← hmap_comp, h, hmap_comp, point_map]

theorem count_change (w : Fin 3 → ℤ) (g : Perm (Fin 3)) (x : H Cuffs 0) :
    count w (hmap (changeCuffs g) 0 x) = count (w ∘ g) x := by
  obtain ⟨a, b, c, rfl⟩ := triple_span (point_generator Turn) x
  simp only [triple, map_add, map_zsmul, changeCuffs_one_point, count_one, comp_apply]

/-- Count the annular crossings of a homology class with given weights. -/
def crossings (w : Fin 3 → ℤ) : H Surface 1 →+ ℤ :=
  (count w).comp (delta attach attach 0).toAddMonoidHom

theorem crossings_change (w : Fin 3 → ℤ) (g : Perm (Fin 3)) (x : H Surface 1) :
    crossings w (hmap (change g) 1 x) = crossings (w ∘ g) x := by
  have he : hmap (changeCuffs g) 0 (delta attach attach 0 x) =
      delta attach attach 0 (hmap (change g) 1 x) :=
    delta_map _ _ _ (changeCuffs_attach g) (changeCuffs_attach g) 0 x
  change count w (delta attach attach 0 _) = _
  rw [← he, count_change]
  rfl

theorem crossings_beta (w : Fin 3 → ℤ) (i : Fin 3) :
    crossings w (Surface.beta i) = w i - w 2 := by
  change count w (delta attach attach 0 _) = _
  rw [Surface.delta_beta, map_sub, count_one, count_one]

theorem crossings_pair (w : Fin 3 → ℤ) (i j : Fin 3) :
    crossings w (Surface.beta i - Surface.beta j) = w i - w j := by
  rw [map_sub, crossings_beta, crossings_beta]
  abel

end TopologyByExample.FiveLetters
