/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.ThetaHomology
public import TopologyByExample.Spaces.Octagon.EdgeMaps

/-!
# Subtraction of paths in first homology

Two paths with equal endpoints determine a class of the circle. The
three-term relation in the theta graph says that these classes add by
cancelling a common path.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open Parallel

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {x y : X}

/-- The first path followed by the reverse of the second, in homology. -/
def difference (p q : Path x y) : H X 1 := hmap (pair p q) 1 generator

theorem difference_map (f : C(X, Y)) (p q : Path x y) :
    hmap f 1 (difference p q) = difference (p.map f.continuous) (q.map f.continuous) := by
  have he : f.comp (pair p q) = pair (p.map f.continuous) (q.map f.continuous) :=
    pair_eq (fun t ↦ congrArg f (pair_false p q t)) (fun t ↦ congrArg f (pair_true p q t))
  rw [difference, ← hmap_comp, he]
  rfl

theorem difference_self (p : Path x y) : difference p p = 0 := by
  have he : pair p p = p.toContinuousMap.comp (@Bridge.height _ _ _ _ _ _ (pole Bool)
      (pole Bool)) := by
    symm
    apply pair_eq <;> intro t <;> rw [ContinuousMap.comp_apply, edge_apply, Bridge.height_line] <;>
      rfl
  rw [difference, he, hmap_comp]
  have : ContractibleSpace I := (convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, by simp⟩
  have : Subsingleton (H I 1) := contractible_singularHomology_subsingleton ℤ le_rfl
  rw [Subsingleton.elim (hmap _ _ generator : H I 1) 0, map_zero]

theorem difference_cycle (p q r : Path x y) :
    difference p q + (difference q r + difference r p) = 0 := by
  let s : Fin 3 → Path x y := ![p, q, r]
  have hi (i : Fin 3) : hmap (paths s) 1 (alpha i) =
      difference (s (next i false)) (s (next i true)) := by
    have he : (paths s).comp (cuff i) = pair (s (next i false)) (s (next i true)) := by
      apply pair_eq <;> intro t <;> rw [ContinuousMap.comp_apply, cuff, relabel_edge, paths_edge]
    rw [alpha, ← hmap_comp, he]
    rfl
  have h := congrArg (hmap (paths s) 1) alpha_sum
  rw [map_add, map_add, hi, hi, hi, map_zero] at h
  change difference q r + (difference r p + difference p q) = 0 at h
  rwa [add_comm, add_assoc]

theorem difference_flip (p q : Path x y) : difference p q = -difference q p := by
  have h := difference_cycle p q p
  rwa [difference_self, add_zero, add_eq_zero_iff_eq_neg] at h

theorem difference_add (p q r : Path x y) :
    difference p q + difference q r = difference p r := by
  have h := difference_cycle p q r
  rwa [← add_assoc, difference_flip r p, ← sub_eq_add_neg, sub_eq_zero] at h

theorem difference_sub (p q r : Path x y) :
    difference p r = difference p q - difference r q := by
  rw [← difference_add p q r, difference_flip q r, sub_eq_add_neg]

end TopologyByExample.CWOctagon
