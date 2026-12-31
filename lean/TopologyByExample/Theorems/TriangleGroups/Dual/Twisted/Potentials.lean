/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.VerticalRead

/-!
# Linear operations and translations on potentials

A potential for a translated cycle is obtained by translating
its argument in the opposite direction. In particular the
periods on the covering group transform by conjugation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted.Surface.Potential

attribute [local instance] vertexAction edgeAction

variable {t : Signature} {L : Surface t} {x y : L.F₁} {p q : t.W → ℤ}

theorem add (hp : L.Potential x p) (hq : L.Potential y q) :
    L.Potential (x + y) (fun w ↦ p w + q w) := by
  intro w i
  simp only [map_add, mul_add, add_sub_add_comm, hp w i, hq w i]

theorem sub (hp : L.Potential x p) (hq : L.Potential y q) :
    L.Potential (x - y) (fun w ↦ p w - q w) := by
  intro w i
  simp only [map_sub, mul_sub]
  rw [sub_sub_sub_comm, hp, hq]

theorem scale (hp : L.Potential x p) (m : ℤ) :
    L.Potential (m • x) (fun w ↦ m * p w) := by
  intro w i
  simp only [map_smul, smul_eq_mul]
  rw [← mul_sub, hp, mul_left_comm]

theorem translate (hp : L.Potential x p) (g : t.D) :
    L.Potential (L.a₁ g x) (fun w ↦ p (g⁻¹.val * w)) := by
  intro w i
  simp only [a₁, read_act, ← mul_assoc]
  rw [hp, sign_translate, ← tr₁_edge]
  rfl

theorem shift (hp : L.Potential x p) (k : L.K) :
    L.Potential x (fun w ↦ p (k.val.val * w)) := by
  have h := hp.translate k.val⁻¹
  rw [a₁, orbitRep_kernel L.K _ (L.K.inv_mem k.property), inv_inv] at h
  exact h

end TopologyByExample.TriangleGroups.Dual.Twisted.Surface.Potential
