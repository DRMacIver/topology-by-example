/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CapturePatterns.Joint
public import TopologyByExample.Forcing.Boolean.Name

/-!
# Names at a product generic

A name on either factor evaluates at that component after transport to
the product. These rules apply also to the names for the two filters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P Q : ForcingPoset V}
  {G H : Set ZFSet.{u}} (hg : IsGeneric P G) (hh : IsGeneric Q H)
  (hx : IsGeneric (prodPoset P Q) (joint G H))

include hg hh hx

omit hg in
theorem preimage_left : (prodInl P Q).preimage (joint G H) = G := by
  have h := (prod_generic_split hx).2.2
  ext p
  exact ⟨fun hp ↦ (mem_joint.mp ((h _ _).mpr
    ⟨hp, (prod_generic_split hx).2.1.one_mem⟩)).1, fun hp ↦
    ((h _ _).mp (mem_joint.mpr ⟨hp, hh.one_mem⟩)).1⟩

omit hh in
theorem preimage_right : (prodInr P Q).preimage (joint G H) = H := by
  have h := (prod_generic_split hx).2.2
  ext q
  exact ⟨fun hq ↦ (mem_joint.mp ((h _ _).mpr
    ⟨(prod_generic_split hx).1.one_mem, hq⟩)).2, fun hq ↦
    ((h _ _).mp (mem_joint.mpr ⟨hg.one_mem, hq⟩)).2⟩

theorem eval_left (a : P.Name) : (a.map (prodInl P Q)).eval hx = a.eval hg := by
  rw [ForcingPoset.Name.eval_map]
  exact congrArg (fun K ↦ val K a.code) (preimage_left hh hx)

theorem eval_right (a : Q.Name) : (a.map (prodInr P Q)).eval hx = a.eval hh := by
  rw [ForcingPoset.Name.eval_map]
  exact congrArg (fun K ↦ val K a.code) (preimage_right hg hx)

end TopologyByExample.Forcing.CapturePatterns
