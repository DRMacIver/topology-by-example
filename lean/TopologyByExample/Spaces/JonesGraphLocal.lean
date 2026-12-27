/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphReplacement

/-!
# Dependence on all but the first edge

The required output and its derivative depend only on values and
derivatives at the remaining inputs of the trajectory.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.JonesGraph

open Arrows

namespace AxisMap

/-- Equality of value and first derivative at a single input. -/
def AgreeAt (f g : AxisMap) (x : ℝ) : Prop := f x = g x ∧ f.slope x = g.slope x

namespace AgreeAt

variable {f g h k : AxisMap} {x : ℝ}

theorem refl (f : AxisMap) (x : ℝ) : AgreeAt f f x := ⟨rfl, rfl⟩

theorem inverse (a : AgreeAt f g x) : AgreeAt f.symm g.symm (f x) := by
  have he : g.symm (f x) = x := by rw [a.1, symm_apply_apply]
  refine ⟨(f.symm_apply_apply _).trans he.symm, ?_⟩
  change (f.slope (f.symm (f x)))⁻¹ = (g.slope (g.symm (f x)))⁻¹
  rw [symm_apply_apply, he, a.2]

theorem chain (a : AgreeAt f g x) (b : AgreeAt h k (f x)) :
    AgreeAt (f.trans h) (g.trans k) x := by
  refine ⟨by rw [trans_apply, trans_apply, b.1, a.1], ?_⟩
  change h.slope (f x) * f.slope x = k.slope (g x) * g.slope x
  rw [b.2, a.1, a.2]

theorem signed {s : Bool} {y : ℝ} (a : AgreeAt f g (entry s x y))
    (h : f (entry s x y) = exit s x y) :
    AgreeAt (travel s f) (travel s g) x := by
  cases s
  · change AgreeAt f g y at a
    change f y = x at h
    exact h ▸ a.inverse
  exact a

end AgreeAt

end AxisMap

namespace Loop

variable {n : ℕ} {c : Loop n AxisMap} {e : Edge n → AxisMap} {z : Edge n → ℝ}

theorem Fits.agree_walk (h : c.Fits z)
    (he : ∀ i, i ≠ 0 → AxisMap.AgreeAt (c.edge i) (e i) (c.input z i)) (i : Edge n) :
    AxisMap.AgreeAt (c.walk i) ((c.useEdges e).walk i) (z 0) := by
  induction i using Fin.induction with
  | zero => exact .refl _ _
  | succ i ih =>
    rw [walk_succ, walk_succ]
    have hj := ih.chain (.refl (c.join i.succ) _)
    apply hj.chain
    have ht : (c.walk i.castSucc).trans (c.join i.succ) (z 0) = c.incoming z i.succ := by
      rw [AxisMap.trans_apply, incoming, prev_succ]
      exact congrArg (c.join i.succ) (h.walk _)
    rw [ht]
    exact (he i.succ (Fin.succ_ne_zero _)).signed (s := c.sign i.succ) (y := z i.succ)
      (h i.succ)

theorem Fits.agree_required (h : c.Fits z)
    (he : ∀ i, i ≠ 0 → AxisMap.AgreeAt (c.edge i) (e i) (c.input z i)) :
    AxisMap.AgreeAt c.required (c.useEdges e).required (c.input z 0) := by
  have ha : AxisMap.AgreeAt c.back (c.useEdges e).back (z 0) :=
    (h.agree_walk he _).chain (.refl (c.join 0) _)
  change AxisMap.AgreeAt (if c.sign 0 then c.back.symm else c.back)
    (if c.sign 0 then (c.useEdges e).back.symm else (c.useEdges e).back)
    (entry (c.sign 0) (c.incoming z 0) (z 0))
  cases c.sign 0
  · exact ha
  rw [← h.back]
  exact ha.inverse

end Loop

end TopologyByExample.JonesGraph
