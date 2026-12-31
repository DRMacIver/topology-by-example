/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Covering.Quotient

/-!
# The diagonal orbit projection of a flat bundle

A neighbourhood with disjoint translates in the first factor lifts to
one in the product. The quotient is Hausdorff if the base and fibre are
Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FlatBundle

open Set Topology Filter

/-- The flat bundle associated to a covering action on `U` and an action on `F`. -/
abbrev Total (Γ : Type*) [Group Γ] (U F : Type*) [MulAction Γ U] [MulAction Γ F] :=
  Quotient (MulAction.orbitRel Γ (U × F))

variable {Γ U X F : Type*} [Group Γ] [MulAction Γ U] [MulAction Γ F]

/-- The orbit projection for the diagonal action. -/
abbrev mk (Γ : Type*) [Group Γ] [MulAction Γ U] [MulAction Γ F] : U × F → Total Γ U F :=
  Quotient.mk (MulAction.orbitRel Γ (U × F))

theorem mk_eq {x y : U × F} : mk Γ x = mk Γ y ↔ ∃ g : Γ, g • y = x := Quotient.eq

theorem mk_smul (g : Γ) (x : U × F) : mk Γ (g • x) = mk Γ x := mk_eq.mpr ⟨g, rfl⟩

variable [TopologicalSpace U] [TopologicalSpace X] [TopologicalSpace F]
  [ContinuousConstSMul Γ F] {p : U → X} (hp : IsQuotientCoveringMap p Γ)

include hp

/-- The orbit projection of the product remains a quotient covering map. -/
theorem cover : IsQuotientCoveringMap (mk Γ (U := U) (F := F)) Γ where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  continuous_const_smul := by
    have := hp.toContinuousConstSMul
    exact continuous_const_smul
  apply_eq_iff_mem_orbit := mk_eq
  disjoint x := by
    obtain ⟨S, hs, hd⟩ := hp.disjoint x.1
    refine ⟨S ×ˢ univ, prod_mem_nhds hs univ_mem, ?_⟩
    rintro g ⟨_, ⟨y, hy, rfl⟩, hz⟩
    exact hd _ ⟨_, ⟨y.1, hy.1, rfl⟩, hz.1⟩

private theorem separate [T2Space F] {u : U} {y z : F} (hne : mk Γ (u, y) ≠ mk Γ (u, z)) :
    Disjoint (𝓝 (mk Γ (u, y))) (𝓝 (mk Γ (u, z))) := by
  have h : y ≠ z := by rintro rfl; exact hne rfl
  obtain ⟨V, W, hv, hw, hy, hz, hd⟩ := t2_separation h
  obtain ⟨S, hs, hS⟩ := hp.disjoint u
  have hq := (cover (F := F) hp).isCoveringMap.isOpenMap
  refine Filter.disjoint_iff.mpr ⟨_, hq.image_mem_nhds (prod_mem_nhds hs (hv.mem_nhds hy)),
    _, hq.image_mem_nhds (prod_mem_nhds hs (hw.mem_nhds hz)), disjoint_left.mpr ?_⟩
  rintro _ ⟨a, ha, he⟩ ⟨b, hb, rfl⟩
  obtain ⟨g, rfl⟩ := mk_eq.mp he
  have hg : g = 1 := hS _ ⟨_, ⟨b.1, hb.1, rfl⟩, ha.1⟩
  rw [hg, one_smul] at ha
  exact disjoint_left.mp hd ha.2 hb.2

/-- A flat bundle with Hausdorff base and fibre is Hausdorff. -/
theorem t2 [T2Space X] [T2Space F] : T2Space (Total Γ U F) := by
  apply t2Space_iff_disjoint_nhds.mpr
  intro x y hne
  obtain ⟨⟨u, v⟩, rfl⟩ := Quotient.mk_surjective x
  obtain ⟨⟨a, b⟩, rfl⟩ := Quotient.mk_surjective y
  by_cases h : p u = p a
  · obtain ⟨g, rfl⟩ := hp.apply_eq_iff_mem_orbit.mp h
    change mk Γ (g • a, v) ≠ mk Γ (a, b) at hne
    change Disjoint (𝓝 (mk Γ (g • a, v))) (𝓝 (mk Γ (a, b)))
    rw [← mk_smul g (a, b)] at hne ⊢
    exact separate hp (y := v) (z := g • b) hne
  obtain ⟨S, T, hs, ht, hu, ha, hd⟩ := t2_separation h
  have hq := (cover (F := F) hp).isCoveringMap.isOpenMap
  have hc : Continuous (fun z : U × F ↦ p z.1) := hp.continuous.comp continuous_fst
  refine Filter.disjoint_iff.mpr ⟨_, hq.image_mem_nhds ((hs.preimage hc).mem_nhds hu),
    _, hq.image_mem_nhds ((ht.preimage hc).mem_nhds ha), disjoint_left.mpr ?_⟩
  rintro _ ⟨r, hr, he⟩ ⟨s, hs', rfl⟩
  obtain ⟨g, rfl⟩ := mk_eq.mp he
  change p (g • s.1) ∈ S at hr
  rw [hp.map_smul] at hr
  exact disjoint_left.mp hd hr hs'

end TopologyByExample.FlatBundle
