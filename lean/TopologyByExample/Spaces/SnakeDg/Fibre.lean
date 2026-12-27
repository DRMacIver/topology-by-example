/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SnakeDg.Space
public import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Tactic.Linarith

/-!
# Fibres over the sampled sequence

All coordinates are forced at the limit point except possibly the one
corresponding to the candidate transversal. On the sequence itself that
coordinate is prescribed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.SnakeDg

open TopologicalSpace
open scoped Function
open Filter
open scoped unitInterval
open scoped _root_.OnePoint

namespace Profile

variable {j : Transversal} (p : Profile j)

/-- The sampled points of the base and their limit. -/
def trace : C(OnePoint ℕ, Base) :=
  BucketHandle.binaryCoding.comp (p.seq.code.prodMk p.seq.height)

theorem code_of_over {z : Graph} {n : OnePoint ℕ}
    (h : base (resolve z) = p.trace n) :
    Graph.code z = p.seq.code n := by
  change point (Graph.code z) (Graph.height z) =
    point (p.seq.code n) (p.seq.height n) at h
  have hl : 1 / 4 ≤ (p.seq.height n : ℝ) := (p.seq.bound n).1
  have hu : (p.seq.height n : ℝ) ≤ 3 / 4 := (p.seq.bound n).2
  exact (code_eq h.symm (fun he ↦ by rw [he] at hl; norm_num at hl)
    (fun he ↦ by rw [he] at hu; norm_num at hu)).symm

theorem injOn_fibre :
    Set.InjOn (coord j) (base ⁻¹' {p.trace ∞}) := by
  intro x hx y hy he
  obtain ⟨z, rfl⟩ := resolve_surjective x
  obtain ⟨w, rfl⟩ := resolve_surjective y
  change base (resolve z) = p.trace ∞ at hx
  change base (resolve w) = p.trace ∞ at hy
  have hc := (p.code_of_over hx).trans (p.code_of_over hy).symm
  have ht : Graph.height z = Graph.height w :=
    congrArg (fun u : Base ↦ u.val 0) (hx.trans hy.symm)
  apply space_ext (hx.trans hy.symm)
  intro k
  by_cases hk : k = j
  · exact hk.symm ▸ he
  · exact Graph.agree hc ht k (fun e ↦ hk (label_injective
      (e.symm.trans ((p.code_of_over hy).trans p.seq.center))))

end Profile

theorem prescribed_coord (j : Transversal) (n : ℕ) {x : Space}
    (h : base x = (profile j).trace n) : coord j x = visit n := by
  obtain ⟨z, rfl⟩ := resolve_surjective x
  have hc := (profile j).code_of_over h
  have ht : Graph.height z = (profile j).seq.height n := congrArg (fun u : Base ↦ u.val 0) h
  have hz := z.ramp j
  rw [hc, ht] at hz
  exact Ramp.uniq ((profile j).positive _ ((profile j).seq.ne_label n)) hz
    ((profile j).realizes n)

end TopologyByExample.SnakeDg
