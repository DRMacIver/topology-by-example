/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.Tuple

/-!
# Symmetric products of ordered tuples

Cone the boundary of each product to its initial vertex. This gives a natural
chain map compatible with swapping the factors, with no orientation signs over
the field of two elements.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.HigherDiagonal

open Face
open Tate (F)

variable {α β γ δ : Type}

/-- Step of the recursion on tensor boundaries. -/
def prStep (p : Pair α β) (c : Chains (Face (α × β))) :=
  if sumDim p = 0 then gen (vertex (headV p.1, headV p.2))
  else prefixMap (headV p.1, headV p.2) c

/-- Fundamental product chain of a pair of ordered simplices. -/
def pr : Pair α β → Chains (Face (α × β)) :=
  (rec_exists (pairs α β) prStep).choose

theorem pr_rec (p : Pair α β) :
    pr p = if sumDim p = 0 then gen (vertex (headV p.1, headV p.2))
      else prefixMap (headV p.1, headV p.2) (extend pr (tensorBd p)) :=
  (rec_exists (pairs α β) prStep).choose_spec p

@[simp]
theorem pr_vertex (a : α) (b : β) :
    pr (vertex a, vertex b) = gen (vertex (a,b)) := by
  rw [pr_rec]
  rfl

/-- Product chains are homogeneous of the total dimension of their factors. -/
theorem pr_degree (p : Pair α β) : Carried (fun s ↦ dim s = sumDim p) (pr p) := by
  refine bd_induction (pairs α β)
    (fun q ↦ Carried (fun s ↦ dim s = sumDim q) (pr q)) ?_ p
  intro q ih
  rw [pr_rec]
  split
  · rename_i h
    exact carried_gen h.symm
  have hq : Carried (fun s ↦ dim s + 1 = sumDim q) (extend pr (tensorBd q)) := by
    refine Carried.map (show Carried (fun i ↦ tensorBd q i ≠ 0) (tensorBd q) from
      fun i hi ↦ hi) ?_
    intro i hi s hs
    rw [ih i hi s hs, tensor_lower q i hi]
  exact Carried.map hq fun _ h ↦ carried_gen h

/-- Relabeling either set of vertices commutes with the product. -/
theorem push_pr (f : α → γ) (g : β → δ) (p : Pair α β) :
    push (changeVerts (Prod.map f g)) (pr p) =
      pr (Prod.map (changeVerts f) (changeVerts g) p) := by
  refine bd_induction (pairs α β)
    (fun q ↦ push (changeVerts (Prod.map f g)) (pr q) =
      pr (Prod.map (changeVerts f) (changeVerts g) q)) ?_ p
  intro q ih
  rw [pr_rec, pr_rec (Prod.map _ _ _)]
  rw [show sumDim (Prod.map (changeVerts f) (changeVerts g) q) = sumDim q from by
    simp [sumDim]]
  simp only [Prod.map, headV_change]
  split
  · rw [push_gen]; rfl
  rw [push_prefix, map_extend]
  change prefixMap (f (headV q.1), g (headV q.2)) _ =
    prefixMap _ (extend _ (tensorBd (Prod.map (changeVerts f) (changeVerts g) q)))
  rw [← push_tensor, extend_push]
  exact congrArg (prefixMap _) (extend_congr ih)

/-- The product is symmetric under transposition. -/
theorem swap_pr (p : Pair α β) :
    push (changeVerts Prod.swap) (pr p) = pr p.swap := by
  refine bd_induction (pairs α β)
    (fun q ↦ push (changeVerts Prod.swap) (pr q) = pr q.swap) ?_ p
  intro q ih
  rw [pr_rec, pr_rec q.swap, show sumDim q.swap = sumDim q from Nat.add_comm _ _]
  split
  · rw [push_gen]; rfl
  rw [push_prefix, ← swap_tensor, map_extend, extend_push]
  exact congrArg (prefixMap _) (extend_congr ih)

@[simp]
theorem apex_pr (v : α × β) (p : Pair α β) :
    apex v (pr p) = if sumDim p = 0 then gen (vertex v) else 0 := by
  rw [pr_rec]
  split
  · simp [apex]
  exact apex_prefix _ _ _

/-- Products commute with boundaries. -/
theorem boundary_pr (p : Pair α β) :
    boundary _ (pr p) = extend pr (tensorBd p) := by
  refine bd_induction (pairs α β)
    (fun q ↦ boundary _ (pr q) = extend pr (tensorBd q)) ?_ p
  intro q ih
  rw [pr_rec]
  split
  · rename_i h
    rcases q with ⟨a,b⟩
    cases a <;> cases b <;> simp [sumDim, dim, tensorBd, boundary, boundaryGen] at h ⊢
  have hz : boundary _ (extend pr (tensorBd q)) = 0 := by
    rw [map_extend, extend_congr (c := tensorBd q) (w := fun i ↦ extend pr (tensorBd i)) ih,
      ← map_extend, tensor_sq, map_zero]
  rw [boundary_prefix, hz, map_zero, add_zero, map_extend]
  simp only [apex_pr, vertex_sum_tensor, add_zero]

end TopologyByExample.OpenProblems.Schauder.HigherDiagonal
