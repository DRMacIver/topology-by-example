/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FlatBundle.Cover
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Covering the total space of a flat bundle

An extension of the covering group of the base by the covering group
of the fibre acts on the product of the two covering spaces. When the
actions are compatible, projection is a covering with the extension as
its group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FlatBundle

open Set Filter Topology

variable {Γ N G U V X F : Type*} [Group Γ] [Group N] [Group G]
  [TopologicalSpace U] [TopologicalSpace V] [TopologicalSpace X] [TopologicalSpace F]
  [MulAction Γ U] [MulAction Γ F] [ContinuousConstSMul Γ F] [MulAction N V]
  [MulAction G (U × V)] [ContinuousConstSMul G (U × V)]
  {p : U → X} {q : V → F}

/-- A compatible group extension acts as the covering group of the
product of covering spaces over a flat bundle. -/
theorem extensionCover (hp : IsQuotientCoveringMap p Γ) (hq : IsQuotientCoveringMap q N)
    (i : N →* G) (r : G →* Γ) (hr : Function.Surjective r) (hi : i.range = r.ker)
    (h : ∀ (g : G) (z : U × V), Prod.map id q (g • z) = r g • Prod.map id q z)
    (hk : ∀ (a : N) (z : U × V), i a • z = (z.1, a • z.2)) :
    IsQuotientCoveringMap ((mk Γ) ∘ (Prod.map (id : U → U) q)) G where
  toIsQuotientMap := (cover (F := F) hp).toIsQuotientMap.comp
    (IsOpenQuotientMap.id.prodMap hq.isOpenQuotientMap).isQuotientMap
  continuous_const_smul := continuous_const_smul
  apply_eq_iff_mem_orbit {x y} := by
    constructor
    · intro he
      obtain ⟨γ, hγ⟩ := mk_eq.mp he
      obtain ⟨g, rfl⟩ := hr γ
      have he := (h g y).trans hγ
      obtain ⟨a, ha⟩ := hq.apply_eq_iff_mem_orbit.mp (congrArg Prod.snd he).symm
      exact ⟨i a * g, (mul_smul _ _ _).trans ((hk _ _).trans
        (Prod.ext (congrArg (@Prod.fst U F) he) ha))⟩
    rintro ⟨g, rfl⟩
    exact mk_eq.mpr ⟨r g, (h g y).symm⟩
  disjoint z := by
    obtain ⟨S, hs, hS⟩ := hp.disjoint z.1
    obtain ⟨T, ht, hT⟩ := hq.disjoint z.2
    refine ⟨S ×ˢ T, prod_mem_nhds hs ht, ?_⟩
    rintro g ⟨_, ⟨y, hy, rfl⟩, hz⟩
    have hg : r g = 1 := hS _ ⟨_, ⟨y.1, hy.1, (congrArg Prod.fst (h g y)).symm⟩, hz.1⟩
    obtain ⟨a, rfl⟩ := (show g ∈ i.range from hi.symm ▸ (show g ∈ r.ker from hg))
    change i a • y ∈ S ×ˢ T at hz
    rw [hk] at hz
    have ha : a = 1 := hT _ ⟨_, ⟨y.2, hy.2, rfl⟩, hz.2⟩
    rw [ha, map_one]

assert_standard_axioms extensionCover

end TopologyByExample.FlatBundle
