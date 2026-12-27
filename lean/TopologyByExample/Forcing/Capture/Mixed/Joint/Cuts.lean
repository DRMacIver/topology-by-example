/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Projection
public import TopologyByExample.Forcing.Capture.Iteration.Cuts.Extension
public import TopologyByExample.Forcing.Capture.Mixed.Joint.Pair
public import TopologyByExample.Forcing.Capture.Mixed.Transfer.Quotient

/-!
# Products of complete suborders

The reduction to an earlier cut of either component is given by
restriction. The same description reads membership in the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureJoint

open TransitiveModel CapturePatterns CaptureCuts CaptureIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q R S : ForcingPoset V} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}

open CaptureMixed

/-- A pair of reductions is a reduction for the product. -/
theorem reductions (hp : Reduces P R p r) (hq : Reduces Q S q t) :
    Reduces (product P Q) (product R S) (pack p q) (pack r t) := by
  intro x hx hl
  obtain ⟨a, ha, b, hb, rfl⟩ := mem_points.mp hx
  obtain ⟨hu, hv⟩ := product_le.mp hl
  exact product_compat.mpr ⟨hp _ ha hu, hq _ hb hv⟩

/-- Products preserve literal complete suborders. -/
theorem cuts (h : Cut P R) (k : Cut Q S) : Cut (product P Q) (product R S) := by
  refine ⟨?_, congrArg₂ pack h.top k.top, ?_, ?_, ?_⟩
  · intro x hx
    obtain ⟨a, ha, b, hb, rfl⟩ := mem_points.mp hx
    exact mem_product.mpr ⟨h.sub ha, k.sub hb⟩
  · intro x y hx hy
    obtain ⟨a, ha, b, hb, rfl⟩ := mem_points.mp hx
    obtain ⟨c, hc, d, hd, rfl⟩ := mem_points.mp hy
    rw [product_le, product_le, h.le ha hc, k.le hb hd]
  · intro x y hx hy
    obtain ⟨a, ha, b, hb, rfl⟩ := mem_points.mp hx
    obtain ⟨c, hc, d, hd, rfl⟩ := mem_points.mp hy
    rw [product_compat, product_compat, h.compat ha hc, k.compat hb hd]
    exact id
  intro x hx
  obtain ⟨a, ha, b, hb, rfl⟩ := mem_points.mp hx
  obtain ⟨p, hp, hr⟩ := h.reduce _ ha
  obtain ⟨q, hq, hs⟩ := k.reduce _ hb
  exact ⟨_, mem_product.mpr ⟨hp, hq⟩, reductions hr hs⟩

/-- An exact projection tests membership in the quotient. -/
theorem residual_iff {P Q : ForcingPoset M.carrier} (e : Cut P Q)
    (hg : IsGeneric P G) (hp : p ∈ P.P) (hl : Q.Le q p) (hr : Reduces P Q p q) :
    q ∈ (quotient e hg).P ↔ p ∈ G := by
  constructor
  · intro h
    obtain ⟨J, hj, hq, rfl⟩ := e.extend hg hl.mem_left ((mem_quotient e hg).mp h).2
    exact ⟨hp, hj.upward hq hl.mem_right hl⟩
  exact fun h ↦ (mem_quotient e hg).mpr ⟨hl.mem_left, _, h, mem_shadow.mpr ⟨hp, hr⟩⟩

variable {C : Plan V} {H : System V D B}

/-- A cut of the iteration of reals. -/
theorem real_cut (J : C.Iter f j) (I : C.Iter f i) (h : j ⊆ i) :
    Cut J.poset I.poset := by
  refine ⟨fun _ hp ↦ I.mem_iff.mpr ((J.mem_iff.mp hp).mono h), rfl, ?_, ?_, ?_⟩
  · intro p q hp hq
    have hp' := J.mem_iff.mp hp
    have hq' := J.mem_iff.mp hq
    rw [I.le_iff_extends (hp'.mono h) (hq'.mono h), J.le_iff_extends hp' hq']
  · exact fun _ _ hp hq ↦ I.compat_of_lift J (J.mem_iff.mp hp) (J.mem_iff.mp hq)
  intro p hp
  have hp' := I.mem_iff.mp hp
  exact ⟨_, J.mem_iff.mpr (hp'.cut J.mem), fun _ _ hl ↦ I.restriction_compat J h hp' hl⟩

/-- A cut of the discrete factor. -/
theorem discrete_cut (H : System V D B) (he : E ∈ V) (hf : F ∈ V) (h : E ⊆ F) :
    Cut (H.poset he) (H.poset hf) := by
  refine ⟨fun _ hp ↦ System.mono hf h hp, rfl, ?_, ?_, ?_⟩
  · intro p q hp hq
    rw [System.le_iff, System.le_iff, and_iff_right hp, and_iff_right hq,
      and_iff_right (System.mono hf h hp), and_iff_right (System.mono hf h hq)]
  · intro p q hp hq
    rw [System.compat_iff hp hq, System.compat_iff (System.mono hf h hp) (System.mono hf h hq)]
    exact id
  intro p hp
  exact ⟨_, System.restriction he hp, fun _ hq hl ↦ System.restriction_compat h hp hq hl⟩

/-- An exact projection in the discrete factor. -/
theorem discrete_le (he : E ∈ V) {hf : F ∈ V} (h : E ⊆ F) (hp : p ∈ (H.poset hf).P) :
    (H.poset hf).Le p (restrict p E) :=
  System.le_iff.mpr ⟨hp, System.mono hf h (System.restriction he hp),
    fun _ hx ↦ (mem_restrict.mp hx).1⟩

end TopologyByExample.Forcing.CaptureJoint
