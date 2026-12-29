/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Covering.Quotient

/-!
# Extending the covering action trivially to another factor

Taking a product with an identity map preserves quotient coverings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FlatBundle

open Set Topology Filter

variable {Γ U X : Type*} [Group Γ] [TopologicalSpace U] [TopologicalSpace X]
  [MulAction Γ U] {p : U → X} (Y : Type*)

/-- Act on the first factor, leaving the second unchanged. -/
@[instance_reducible] def firstAction (Γ U : Type*) [Group Γ] [MulAction Γ U] :
    MulAction Γ (U × Y) where
  smul g z := (g • z.1, z.2)
  one_smul z := Prod.ext (one_smul Γ z.1) rfl
  mul_smul g h z := Prod.ext (mul_smul g h z.1) rfl

/-- The product of a quotient covering and the identity. -/
theorem productCover [TopologicalSpace Y] (hp : IsQuotientCoveringMap p Γ) :
    let := firstAction Y Γ U
    IsQuotientCoveringMap (Prod.map p (id : Y → Y)) Γ := by
  have := hp.toContinuousConstSMul
  let := firstAction Y Γ U
  refine { toIsQuotientMap := (hp.isOpenQuotientMap.prodMap IsOpenQuotientMap.id).isQuotientMap
           continuous_const_smul := fun g ↦
             ((continuous_const_smul g).comp continuous_fst).prodMk continuous_snd
           apply_eq_iff_mem_orbit := ?_
           disjoint := ?_ }
  · intro x y
    constructor
    · intro h
      obtain ⟨g, hg⟩ := hp.apply_eq_iff_mem_orbit.mp (congrArg Prod.fst h)
      exact ⟨g, Prod.ext hg (congrArg (@Prod.snd X Y) h).symm⟩
    rintro ⟨g, rfl⟩
    exact Prod.ext (hp.map_smul g) rfl
  intro z
  obtain ⟨S, hs, hd⟩ := hp.disjoint z.1
  refine ⟨S ×ˢ univ, prod_mem_nhds hs univ_mem, ?_⟩
  rintro g ⟨_, ⟨x, hx, rfl⟩, hz⟩
  exact hd g ⟨_, ⟨x.1, hx.1, rfl⟩, hz.1⟩

end TopologyByExample.FlatBundle
