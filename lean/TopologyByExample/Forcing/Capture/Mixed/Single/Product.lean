/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Reflect
public import TopologyByExample.Forcing.Capture.Iteration.Cuts.Values

/-!
# Projections of products

Let `P` be a complete suborder of `Q`, and let `U` be a third poset.

* `product_cut`: the product of `P` and `U` is a complete suborder of the product of `Q` and `U`.
* `product_shadow`: a reduction of a pair consists of a reduction of the first component and a
  condition compatible with the second.
* `product_cover`: if `p` is a reduction of `x` and `D` is a dense subset of the product of `Q` and
  `U`, then each condition below `(p, t)` is compatible with an element of `D` whose first
  component is below `x`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel CaptureIteration

open CaptureCuts
open CapturePatterns (prod_compat)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q R : ForcingPoset V} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}
  {η ν ξ : ℕ → ZFSet.{u}} {m n : ℕ}
  {U : ForcingPoset V}

/-- Product with a fixed factor preserves a complete cut. -/
theorem product_cut (c : Cut P Q) (U : ForcingPoset V) :
    Cut (prodPoset P U) (prodPoset Q U) := by
  refine ⟨?_, by change ZFSet.pair P.one U.one = ZFSet.pair Q.one U.one; rw [c.top], ?_, ?_, ?_⟩
  · intro x hx
    obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨c.sub hp, ht⟩
  · intro x y hx hy
    obtain ⟨p, hp, t, -, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨q, hq, u, -, rfl⟩ := ZFSet.mem_prod.mp hy
    rw [prodPoset_le_iff, prodPoset_le_iff, c.le hp hq]
  · intro x y hx hy hh
    obtain ⟨p, hp, t, -, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨q, hq, u, -, rfl⟩ := ZFSet.mem_prod.mp hy
    obtain ⟨hc, ht⟩ := of_prod_compat hh
    exact prod_compat (c.reflect hp hq hc) ht
  intro x hx
  obtain ⟨q, hq, t, ht, rfl⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨p, hp, h⟩ := c.reduce _ hq
  refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hp, ht⟩, fun y hy hl ↦ ?_⟩
  obtain ⟨r, hr, u, hu, rfl⟩ := ZFSet.mem_prod.mp hy
  obtain ⟨hrp, hut⟩ := prodPoset_le_iff.mp hl
  exact prod_compat (h r hr hrp) ⟨_, hu, .refl hu, hut⟩

/-- Recover a reduction in the first factor and compatibility in the second. -/
theorem product_shadow
    (hs : ZFSet.pair p t ∈ shadow (prodPoset P U) (prodPoset Q U) (ZFSet.pair q u)) :
    p ∈ shadow P Q q ∧ U.Compat t u := by
  obtain ⟨hp, h⟩ := mem_shadow.mp hs
  obtain ⟨hp', ht⟩ := ZFSet.pair_mem_prod.mp hp
  refine ⟨mem_shadow.mpr ⟨hp', fun r hr hl ↦ ?_⟩, (of_prod_compat (h _ hp (.refl hp))).2⟩
  exact (of_prod_compat (h _ (ZFSet.pair_mem_prod.mpr ⟨hr, ht⟩)
    (prodPoset_le_iff.mpr ⟨hl, .refl ht⟩))).1

/-- A dense product set contains a compatible pair below the
prescribed endpoint in its first component. -/
theorem product_cover (hd : (prodPoset Q U).IsDense D) (ht : t ∈ U.P)
    (hs : p ∈ shadow P Q x) :
    ZFSet.pair p t ∈ cover (prodPoset P U) (prodPoset Q U)
      (ZFSet.sep (fun z ↦ ∃ y ∈ Q.P, ∃ v ∈ U.P, z = ZFSet.pair y v ∧ Q.Le y x) D) := by
  obtain ⟨hp, h⟩ := mem_shadow.mp hs
  refine mem_cover.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ht⟩, fun z hz hl ↦ ?_⟩
  obtain ⟨q, hq, u, hu, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨r, hr, hrq, hrx⟩ := h _ hq (prodPoset_le_iff.mp hl).1
  obtain ⟨z, hzd, hzl⟩ := hd _ (ZFSet.pair_mem_prod.mpr ⟨hr, hu⟩)
  obtain ⟨y, hy, v, hv, rfl⟩ := ZFSet.mem_prod.mp hzl.mem_left
  have hmem := hzl.mem_left
  refine ⟨_, ZFSet.mem_sep.mpr ⟨hzd, _, hy, _, hv, rfl, (prodPoset_le_iff.mp hzl).1.trans hrx⟩,
    _, hmem, hzl.trans (prodPoset_le_iff.mpr ⟨hrq, .refl hu⟩), .refl hmem⟩

end TopologyByExample.Forcing.CaptureMixed
