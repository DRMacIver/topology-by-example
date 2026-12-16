/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Spaces.SimpleProducts
public import Mathlib.Order.Interval.Set.Infinite

/-!
# Arcs in products with an indiscrete factor

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [IndiscreteTopology Y]

private noncomputable def changeLabel (i j : Y) : Path i j where
  toFun := fun t ↦ if t = 0 then i else j
  continuous_toFun := continuous_of_indiscreteTopology
  source' := by simp
  target' := by simp

/-- The product of a nontrivial injectively path connected space with an indiscrete space is
injectively path connected. -/
theorem injectivelyPathConnectedSpace_prod_indiscrete [InjectivelyPathConnectedSpace X]
    [Nontrivial X] :
    InjectivelyPathConnectedSpace (X × Y) := by
  refine ⟨fun ⟨x, i⟩ ⟨y, j⟩ hxy ↦ ?_⟩
  by_cases he : x = y
  · subst y
    obtain ⟨w, hw⟩ := exists_ne x
    obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x w hw.symm
    let a := p.prod (Path.refl i)
    let b := p.symm.prod (changeLabel i j)
    have ha : Function.Injective a := fun _ _ hh ↦ hp (congrArg Prod.fst hh)
    have hb : Function.Injective b := fun _ _ hh ↦
      (hp.comp unitInterval.symm_bijective.injective) (congrArg Prod.fst hh)
    refine ⟨a.trans b, injective_path_trans a b ha hb ?_⟩
    intro s t h
    by_cases ht : t = 0
    · subst t
      exact ⟨ha (h.trans (b.source.trans a.target.symm)), rfl⟩
    · have hl := congrArg Prod.snd h
      change i = (if t = 0 then i else j) at hl
      exact (hxy (Prod.ext rfl (by simpa [ht] using hl))).elim
  · obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y he
    exact ⟨p.prod (changeLabel i j), fun _ _ hh ↦ hp (congrArg Prod.fst hh)⟩

/-- If every nonempty open set in a locally injectively path connected space has at least two
points, its product with any indiscrete space is locally injectively path connected. -/
theorem locallyInjectivelyPathConnectedSpace_prod_indiscrete
    [LocallyInjectivelyPathConnectedSpace X]
    (hn : ∀ U : Set X, IsOpen U → U.Nonempty → U.Nontrivial) :
    LocallyInjectivelyPathConnectedSpace (X × Y) := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨A, B, hAo, hBo, hxA, hxB, hAB⟩ := isOpen_prod_iff.mp hU x.1 x.2 hx
  obtain ⟨C, hCo, hxC, hCA, hC⟩ := LocallyInjectivelyPathConnectedSpace.exists_open x.1 A hAo hxA
  have := hC
  have := (hn C hCo ⟨x.1, hxC⟩).coe_sort
  refine ⟨C ×ˢ B, hCo.prod hBo, ⟨hxC, hxB⟩, (prod_mono hCA subset_rfl).trans hAB, ?_⟩
  exact (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.prod C B)).mpr
    injectivelyPathConnectedSpace_prod_indiscrete

/-- Every nonempty open subset of a nontrivial arc-connected space has two distinct points. -/
theorem nontrivial_open_of_injectivelyPathConnectedSpace [InjectivelyPathConnectedSpace X]
    [Nontrivial X]
    {U : Set X} (hU : IsOpen U) (hne : U.Nonempty) : U.Nontrivial := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hy.symm
  by_contra h
  have hs : U.Subsingleton := by
    intro a ha b hb
    by_contra hab
    exact h ⟨a, ha, b, hb, hab⟩
  have he : p ⁻¹' U = {0} := by
    ext t
    constructor
    · intro ht
      exact hp ((hs ht hx).trans p.source.symm)
    · rintro rfl
      simpa only [mem_preimage, p.source] using hx
  have ho : IsOpen ({0} : Set unitInterval) := he ▸ hU.preimage p.continuous
  have hall : ({0} : Set unitInterval) = univ :=
    IsClopen.eq_univ ⟨isClosed_singleton, ho⟩ (singleton_nonempty 0)
  have : (1 : unitInterval) ∈ ({0} : Set unitInterval) := hall ▸ mem_univ 1
  exact one_ne_zero this

/-- A nontrivial injectively path connected locally injectively path connected space remains locally
injectively path connected when multiplied by an indiscrete space. -/
theorem locallyInjectivelyPathConnectedSpace_injectivelyPathConnected_prod_indiscrete
    [InjectivelyPathConnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] [Nontrivial X] :
    LocallyInjectivelyPathConnectedSpace (X × Y) :=
  locallyInjectivelyPathConnectedSpace_prod_indiscrete fun _ hU hne ↦
    nontrivial_open_of_injectivelyPathConnectedSpace hU hne

/-- The real line times an indiscrete space is locally injectively path connected. -/
theorem locallyInjectivelyPathConnectedSpace_real_prod_indiscrete :
    LocallyInjectivelyPathConnectedSpace (ℝ × Y) := by
  let : LocallyInjectivelyPathConnectedSpace ℝ
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
  apply locallyInjectivelyPathConnectedSpace_prod_indiscrete
  intro U hU hne
  obtain ⟨a, b, hab, hsub⟩ := hU.exists_Ioo_subset hne
  exact (Ioo_infinite hab).nontrivial.mono hsub

/-- The real line times an indiscrete space is injectively path connected. -/
theorem injectivelyPathConnectedSpace_real_prod_indiscrete : InjectivelyPathConnectedSpace (ℝ × Y)
    := by
  let : InjectivelyPathConnectedSpace ℝ := injectivelyPathConnectedSpace_of_real_vector_space
  exact injectivelyPathConnectedSpace_prod_indiscrete

/-- An indiscrete space times a nontrivial injectively path connected space is injectively path
connected. -/
theorem injectivelyPathConnectedSpace_indiscrete_prod [InjectivelyPathConnectedSpace X]
    [Nontrivial X] :
    InjectivelyPathConnectedSpace (Y × X) :=
  (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.prodComm Y X)).mpr
    injectivelyPathConnectedSpace_prod_indiscrete

/-- An indiscrete space times a nontrivial injectively path connected locally injectively path
connected space is locally injectively path connected. -/
theorem locallyInjectivelyPathConnectedSpace_indiscrete_prod_injectivelyPathConnected
    [InjectivelyPathConnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] [Nontrivial X] :
    LocallyInjectivelyPathConnectedSpace (Y × X) :=
  (Homeomorph.locallyInjectivelyPathConnectedSpace_iff (Homeomorph.prodComm Y X)).mpr
    locallyInjectivelyPathConnectedSpace_injectivelyPathConnected_prod_indiscrete

end TopologyByExample
