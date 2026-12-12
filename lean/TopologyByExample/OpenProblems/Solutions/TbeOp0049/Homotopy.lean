/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.Product
public import Mathlib.Algebra.CharP.Two

/-!
# Homotopy in the symmetric quotient

Compare the higher diagonal followed by the product with the ordinary diagonal.
After transposition, the terms in the extra differential cancel in pairs. Working
with invariant test cochains avoids choosing generators in the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.HigherDiagonal

open Face
open Tate (F)

variable {α β : Type}

/-- A cochain invariant under simultaneous transposition at each vertex. -/
def Invariant (w : Chains (Face (α × α)) →ₗ[F] F) :=
  ∀ c, w (push (changeVerts Prod.swap) c) = w c

theorem Invariant.cone {w : Chains (Face (α × α)) →ₗ[F] F}
    (hw : Invariant w) (v : α) : Invariant (w.comp (prefixMap (v, v))) := by
  intro c
  simp only [LinearMap.comp_apply]
  have h := hw (prefixMap (v,v) c)
  rw [push_prefix] at h
  exact h

/-- Difference between the two diagonals, as a chain in the product. -/
def diff (s : Face α) : Chains (Face (α × α)) :=
  extend pr (diagGen s) + gen (changeVerts (fun v ↦ (v, v)) s)

/-- The difference is natural on tuples. -/
theorem push_diff (f : α → β) (s : Face α) :
    push (changeVerts (Prod.map f f)) (diff s) = diff (changeVerts f s) := by
  rw [diff, diff, map_add, push_gen, map_extend, ← push_diagGen, extend_push]
  simp only [push_pr, changeVerts_comp]
  rfl

theorem apex_diff (v : α × α) (s : Face α) : apex v (diff s) = 0 := by
  cases s with
  | vertex a =>
    simp only [diff, diagGen, extend_gen, pr_vertex, changeVerts, map_add]
    ext i
    simp only [Finsupp.add_apply, Finsupp.zero_apply]
    grind
  | cone a s =>
    obtain ⟨d, hd, hl⟩ := diagGen_decomposition (cone a s)
    rw [diff, map_add, map_extend]
    have h : extend (fun q : Pair α α ↦ apex v (pr q)) d = 0 := by
      refine Eq.trans (extend_congr (w := 0) ?_) (Finsupp.linearCombination_zero_apply F d)
      intro q hq
      have hlo := (hl q hq).2.2.1
      have hpos : sumDim q ≠ 0 := (Nat.lt_of_lt_of_le (Nat.succ_pos _) hlo).ne'
      simp [hpos]
    rw [hd, map_add, h, add_zero, extend_gen, apex_pr]
    simp [changeVerts, sumDim, dim, apex]

/-- The transposition terms cancel against every invariant test cochain. -/
theorem eval_boundary_pr {w : Chains (Face (α × α)) →ₗ[F] F} (hw : Invariant w)
    (c : Chains (Pair α α)) :
    w (boundary _ (extend pr c)) = w (extend pr (delta α c)) := by
  refine chainsInduction (P := fun x ↦ w (boundary _ (extend pr x)) =
    w (extend pr (delta α x))) c (by simp) (fun a b ha hb ↦ by simp [ha, hb]) ?_
  rintro ⟨s,t⟩
  have he : w (pr (t,s)) = w (pr (s,t)) := by
    have h := hw (pr (s,t))
    rw [swap_pr] at h
    exact h
  rw [extend_gen, boundary_pr, delta_gen]
  simp only [map_add, extend_gen, he, add_assoc, CharTwo.add_self_eq_zero, add_zero]
  rw [tensorBd, map_add, map_add]
  rfl

theorem eval_boundary_diff {w : Chains (Face (α × α)) →ₗ[F] F} (hw : Invariant w)
    (s : Face α) :
    w (boundary _ (diff s)) = w (extend diff (boundaryGen s)) := by
  rw [diff, map_add, map_add, eval_boundary_pr hw, delta_diagGen]
  unfold diff
  rw [extend_add (fun t ↦ extend pr (diagGen t))
    (fun t ↦ gen (changeVerts (fun v ↦ (v,v)) t)), ← map_extend, map_add]
  rw [boundary, extend_gen, ← push_boundaryGen]
  rfl

/-- Cone a discrepancy to the diagonal vertex. -/
def hStep (s : Face α) (c : Chains (Face (α × α))) :=
  prefixMap (headV s, headV s) (diff s + c)

/-- The diagonal homotopy on the universal tuples. -/
def ht : Face α → Chains (Face (α × α)) :=
  (rec_exists (tuples α) hStep).choose

theorem ht_rec (s : Face α) :
    ht s = prefixMap (headV s, headV s) (diff s + extend ht (boundaryGen s)) :=
  (rec_exists (tuples α) hStep).choose_spec s

theorem push_ht (f : α → β) (s : Face α) :
    push (changeVerts (Prod.map f f)) (ht s) = ht (changeVerts f s) := by
  refine bd_induction (tuples α)
    (fun t ↦ push (changeVerts (Prod.map f f)) (ht t) = ht (changeVerts f t)) ?_ s
  intro t ih
  rw [ht_rec, ht_rec (changeVerts f t), push_prefix, map_add, push_diff,
    map_extend, ← push_boundaryGen, extend_push, headV_change]
  exact congrArg (prefixMap _) (congrArg (_ + ·) (extend_congr ih))

theorem apex_ht (v : α × α) (s : Face α) : apex v (ht s) = 0 := by
  rw [ht_rec, apex_prefix]

/-- The coning homotopy compares the two diagonals in the coinvariants. -/
theorem eval_boundary_ht (s : Face α) (w : Chains (Face (α × α)) →ₗ[F] F)
    (hw : Invariant w) :
    w (boundary _ (ht s)) = w (diff s + extend ht (boundaryGen s)) := by
  revert w
  refine bd_induction (tuples α) (fun t ↦ ∀ w : Chains (Face (α × α)) →ₗ[F] F,
    Invariant w → w (boundary _ (ht t)) = w (diff t + extend ht (boundaryGen t))) ?_ s
  intro t ih w hw
  let w' := w.comp (prefixMap (headV t, headV t))
  have hw' : Invariant w' := hw.cone (headV t)
  have he : w' (boundary _ (extend ht (boundaryGen t))) =
      w' (extend (fun z ↦ diff z + extend ht (boundaryGen z)) (boundaryGen t)) := by
    rw [map_extend]
    apply agree (A := w'.comp (extend (fun z ↦ boundary _ (ht z))))
      (B := w'.comp (extend (fun z ↦ diff z + extend ht (boundaryGen z))))
    intro u hu
    simp only [LinearMap.comp_apply, extend_gen]
    exact ih u hu w' hw'
  rw [extend_add diff (fun z ↦ extend ht (boundaryGen z)), ← map_extend] at he
  have hs : extend boundaryGen (boundaryGen t) = 0 := boundary_sq t
  rw [hs, map_zero, add_zero] at he
  have hz : w' (boundary _ (diff t + extend ht (boundaryGen t))) = 0 := by
    rw [map_add, map_add, he, eval_boundary_diff hw', CharTwo.add_self_eq_zero]
  have ha : apex (headV t, headV t) (diff t + extend ht (boundaryGen t)) = 0 := by
    rw [map_add, apex_diff, zero_add, map_extend]
    simp only [apex_ht]
    exact Finsupp.linearCombination_zero_apply F _
  rw [ht_rec, boundary_prefix, ha, add_zero, map_add]
  exact (congrArg (_ + ·) hz).trans (add_zero _)

end TopologyByExample.OpenProblems.Schauder.HigherDiagonal
