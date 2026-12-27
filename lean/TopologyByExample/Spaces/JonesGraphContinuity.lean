/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphPattern

/-!
# Continuous dependence of the loop equation

Both sides of the closing equation, together with their derivatives,
depend continuously on the draft. The full system of endpoint
equalities gives a closed relation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

namespace Pattern

variable {G : Set Skew} {n : ℕ} (p : Pattern G n)

theorem varies_walk (i) : AxisMap.Varies (fun d ↦ (p.horiz d).walk i) := by
  induction i using Fin.induction with
  | zero => exact .const AxisMap.refl
  | succ i ih =>
    simp only [Loop.walk_succ]
    have hj := ih.trans (.const (p.g i.succ).val.base)
    have ht : AxisMap.Varies (fun d : Draft ↦ Arrows.travel (p.sign i.succ) d.axis) := by
      cases p.sign i.succ
      · exact Draft.varies.symm
      exact Draft.varies
    exact hj.trans ht

theorem varies : AxisMap.Varies p.required := by
  have hb : AxisMap.Varies (fun d ↦ (p.horiz d).back) :=
    (p.varies_walk _).trans (.const (p.g 0).val.base)
  change AxisMap.Varies (fun d ↦
    if p.sign 0 then (p.horiz d).back.symm else (p.horiz d).back)
  cases p.sign 0
  · exact hb
  exact hb.symm

theorem simple_open :
    IsOpen {z : Draft × ℝ | p.Simple z.1 z.2} :=
  isOpen_ne_fun Draft.varies.deriv p.varies.deriv

theorem simple_near {x : ℝ} {d : Draft} (h : p.Simple d x) :
    ∀ᶠ e in 𝓝 d, p.Simple e x :=
  (continuous_id.prodMk continuous_const).continuousAt.preimage_mem_nhds
    (p.simple_open.mem_nhds h)

theorem continuous_exits (i) : Continuous
    (fun z : Draft × Coords n ↦ (p.horiz z.1).exits z.2 i) := by
  have h := (continuous_apply i).comp (continuous_snd (X := Draft) (Y := Coords n))
  change Continuous fun z : Draft × Coords n ↦ exit (p.sign i) (z.2 i) (z.1.axis (z.2 i))
  cases p.sign i
  · exact h
  exact Draft.varies.apply continuous_fst h

theorem closed : IsClosed {z : Draft × Coords n | p.Solves z.1 z.2} := by
  unfold Solves Loop.Joined
  rw [ofPred_forall]
  refine isClosed_iInter (fun i ↦ isClosed_eq ?_ ?_)
  · exact (p.g i).val.base.continuous.comp (p.continuous_exits _)
  have h := (continuous_apply i).comp (continuous_snd (X := Draft) (Y := Coords n))
  change Continuous fun z : Draft × Coords n ↦ entry (p.sign i) (z.2 i) (z.1.axis (z.2 i))
  cases p.sign i
  · exact Draft.varies.apply continuous_fst h
  exact h

end Pattern

end TopologyByExample.JonesGraph
