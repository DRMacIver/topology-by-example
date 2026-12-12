/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupOperators

/-!
# Countable homeomorphism groups and partitions into open sets

An open partition on whose pieces the group of partition-preserving
homeomorphisms acts transitively must have only finitely many pieces
if the full homeomorphism group is countable. Apply this to open orbits
and to the indistinguishability classes of an Alexandrov R₀ space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X] [CountableHomeomorphismGroup X]

/-- The homeomorphism group of a clopen subspace is countable when that
of the whole space is countable. -/
theorem countableHomeo_of_isClopen {s : Set X} (hs : IsClopen s) :
    CountableHomeomorphismGroup s := by
  classical
  let e : s ⊕ ↥(sᶜ) ≃ₜ X := (Equiv.Set.sumCompl s).toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩)
    (isOpenMap_sum.mpr ⟨hs.isOpen.isOpenMap_subtypeVal, hs.compl.isOpen.isOpenMap_subtypeVal⟩)
  have : CountableHomeomorphismGroup (s ⊕ ↥(sᶜ)) :=
    (Homeomorph.countableHomeomorphismGroup_iff e).mpr inferInstance
  exact (sum_countableHomeo_reflects (Y := ↥(sᶜ))).1

variable {Q : Type*} (q : X → Q) (ho : ∀ x, IsOpen {y | q y = q x})

include ho in
omit [CountableHomeomorphismGroup X] in
private theorem continuous_choose (f : Q → X ≃ₜ X) :
    Continuous (fun x ↦ f (q x) x) := by
  rw [continuous_iff_continuousAt]
  intro x
  apply (f (q x)).continuous.continuousAt.congr
  filter_upwards [(ho x).mem_nhds (show x ∈ {y | q y = q x} from rfl)] with y hy
  rw [show q y = q x from hy]

include ho in
private theorem finite_moving :
    {u | ∃ (x : X) (e : X ≃ₜ X), q x = u ∧ e x ≠ x ∧ ∀ z, q (e z) = q z}.Finite := by
  classical
  let S := {u | ∃ (x : X) (e : X ≃ₜ X), q x = u ∧ e x ≠ x ∧ ∀ z, q (e z) = q z}
  by_contra h
  let a := Set.Infinite.natEmbedding S h
  have := CountableHomeomorphismGroup.out (X := X)
  obtain ⟨g, hg⟩ := exists_surjective_nat (X ≃ₜ X)
  have step (u : Q) : ∃ e : X ≃ₜ X, (∀ z, q (e z) = q z) ∧
      ∀ n, (a n).val = u → ∃ x, q x = u ∧ e x ≠ g n x := by
    by_cases hu : ∃ n, (a n).val = u
    · obtain ⟨n, rfl⟩ := hu
      obtain ⟨x, e, hx, he, hq⟩ := (a n).property
      by_cases hgn : g n x = x
      · refine ⟨e, hq, fun m hm ↦ ?_⟩
        obtain rfl := a.injective (Subtype.ext hm)
        exact ⟨x, hx, by rwa [hgn]⟩
      · refine ⟨Homeomorph.refl X, fun _ ↦ rfl, fun m hm ↦ ?_⟩
        obtain rfl := a.injective (Subtype.ext hm)
        exact ⟨x, hx, Ne.symm hgn⟩
    · exact ⟨Homeomorph.refl X, fun _ ↦ rfl, fun n hn ↦ (hu ⟨n, hn⟩).elim⟩
  choose f hf hd using step
  have hback (u : Q) (x : X) : q ((f u).symm x) = q x := by
    simpa using (hf u ((f u).symm x)).symm
  let e : X ≃ₜ X :=
    { toFun := fun x ↦ f (q x) x
      invFun := fun x ↦ (f (q x)).symm x
      left_inv := fun x ↦ by simp only [hf, Homeomorph.symm_apply_apply]
      right_inv := fun x ↦ by simp only [hback, Homeomorph.apply_symm_apply]
      continuous_toFun := continuous_choose q ho f
      continuous_invFun := continuous_choose q ho (fun u ↦ (f u).symm) }
  obtain ⟨n, hn⟩ := hg e
  obtain ⟨x, hx, hne⟩ := hd (a n).val n rfl
  exact hne (by rw [hn, ← hx]; rfl)

include ho in
private theorem finite_range_partition
    (ht : ∀ x y, q y = q x → ∃ e : X ≃ₜ X, e x = y ∧ ∀ z, q (e z) = q z) :
    (range q).Finite := by
  let C := {x | ∀ y, q y = q x → y = x}
  have iso (x) (hx : x ∈ C) : IsOpen ({x} : Set X) := by
    have he : {y | q y = q x} = {x} := Subset.antisymm (fun y hy ↦ hx y hy)
      (singleton_subset_iff.mpr rfl)
    exact he ▸ ho x
  have hC : IsClopen C := by
    constructor
    · apply isOpen_compl_iff.mp
      refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ⟨_, ?_, ho x, rfl⟩
      intro y hy hcy
      exact hx ((hcy x (Eq.symm hy)).symm ▸ hcy)
    · exact isOpen_iff_forall_mem_open.mpr fun x hx ↦
        ⟨_, singleton_subset_iff.mpr hx, iso x hx, rfl⟩
  have := countableHomeo_of_isClopen hC
  have : DiscreteTopology C := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro x
    exact (show Subtype.val ⁻¹' ({x.val} : Set X) = ({x} : Set C) from
      by ext y; exact Subtype.ext_iff.symm) ▸ (iso x x.property).preimage continuous_subtypeVal
  have : Finite C := discrete_countableHomeo_finite
  refine (((Set.toFinite C).image q).union (finite_moving q ho)).subset ?_
  rintro _ ⟨x, rfl⟩
  by_cases hx : x ∈ C
  · exact Or.inl (mem_image_of_mem q hx)
  change ¬∀ y, q y = q x → y = x at hx
  push Not at hx
  obtain ⟨y, hy, hne⟩ := hx
  obtain ⟨e, rfl, he⟩ := ht x y hy
  exact Or.inr ⟨x, e, rfl, hne, he⟩

/-- Open orbits and countability of the homeomorphism group force finite orbit count. -/
theorem finitelyManyOrbits_of_countableHomeo_openOrbits [OpenOrbitsSpace X] :
    FinitelyManyOrbitsSpace X := by
  let q := Quotient.mk (homeoOrbitSetoid X)
  have ho (x) : IsOpen {y | q y = q x} := by
    have he : {y | q y = q x} = {y | ∃ e : X ≃ₜ X, e x = y} :=
      Set.ext fun y ↦ ⟨fun h ↦ Quotient.exact (Eq.symm h), fun h ↦ (Quotient.sound h).symm⟩
    rw [he]
    exact OpenOrbitsSpace.out x
  have ht (x y) (hy : q y = q x) : ∃ e : X ≃ₜ X, e x = y ∧ ∀ z, q (e z) = q z := by
    obtain ⟨e, he⟩ := Quotient.exact hy.symm
    exact ⟨e, he, fun z ↦ Eq.symm (Quotient.sound ⟨e, rfl⟩)⟩
  have hr : range q = univ := range_eq_univ.mpr Quotient.mk_surjective
  exact ⟨Set.finite_univ_iff.mp (hr ▸ finite_range_partition q ho ht)⟩

private theorem finite_of_countable_perm (Y : Type*) [Countable (Equiv.Perm Y)] : Finite Y := by
  let _ : TopologicalSpace Y := ⊥
  have : DiscreteTopology Y := ⟨rfl⟩
  have : CountableHomeomorphismGroup Y := by
    have hi : Function.Injective (fun e : Y ≃ₜ Y ↦ e.toEquiv) :=
      fun a b h ↦ Homeomorph.ext fun x ↦ congrArg (fun e : Equiv.Perm Y ↦ e x) h
    exact ⟨hi.countable⟩
  exact discrete_countableHomeo_finite

private theorem continuous_same_nhds {Y : Type*} [TopologicalSpace Y] {f : Y → Y}
    (hf : ∀ z, 𝓝 (f z) = 𝓝 z) : Continuous f := by
  apply continuous_def.mpr
  intro U ho
  have he : f ⁻¹' U = U := Set.ext fun z ↦
    inseparable_iff_forall_isOpen.mp (show Inseparable (f z) z from hf z) U ho
  exact he.symm ▸ ho

/-- An Alexandrov R₀ space with countable homeomorphism group is finite. -/
theorem finite_of_countableHomeo_alexandrov_r0 [AlexandrovDiscrete X] [R0Space X] :
    Finite X := by
  classical
  have he (x : X) : {y | 𝓝 y = 𝓝 x} = nhdsKer {x} := Set.ext fun y ↦
    specializes_iff_inseparable.symm.trans mem_nhdsKer_singleton.symm
  have ho (x : X) : IsOpen {y | 𝓝 y = 𝓝 x} := by rw [he]; exact isOpen_nhdsKer
  have ht (x y : X) (hy : 𝓝 y = 𝓝 x) :
      ∃ e : X ≃ₜ X, e x = y ∧ ∀ z, 𝓝 (e z) = 𝓝 z := by
    have hs (z : X) : 𝓝 (Equiv.swap x y z) = 𝓝 z := by
      by_cases hx : z = x
      · rwa [hx, Equiv.swap_apply_left]
      by_cases hz : z = y
      · rw [hz, Equiv.swap_apply_right, hy]
      rw [Equiv.swap_apply_of_ne_of_ne hx hz]
    have hc := continuous_same_nhds hs
    exact ⟨⟨Equiv.swap x y, hc, by simpa using hc⟩, Equiv.swap_apply_left _ _, hs⟩
  have hr := finite_range_partition (fun x : X ↦ 𝓝 x) ho ht
  have hf : ∀ u ∈ range (fun x : X ↦ 𝓝 x), {x | 𝓝 x = u}.Finite := by
    rintro _ ⟨x, rfl⟩
    let C := {y : X | 𝓝 y = 𝓝 x}
    have hC : IsClopen C := by
      refine ⟨isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun y hy ↦
        ⟨_, ?_, ho y, rfl⟩), ho x⟩
      exact fun z hz hzx ↦ hy ((show 𝓝 z = 𝓝 y from hz).symm.trans hzx)
    have := (countableHomeo_of_isClopen hC).out
    have cont (f : C → C) : Continuous f := by
      apply continuous_same_nhds
      intro y
      exact IsInducing.subtypeVal.inseparable_iff.mp
        ((show 𝓝 (f y).val = 𝓝 x from (f y).property).trans (Eq.symm y.property))
    let g (e : Equiv.Perm C) : C ≃ₜ C := ⟨e, cont _, cont _⟩
    have hg : Function.Injective g := fun a b h ↦ congrArg Homeomorph.toEquiv h
    have : Countable (Equiv.Perm C) := hg.countable
    exact finite_of_countable_perm C
  apply Set.finite_univ_iff.mp
  exact (hr.biUnion hf).subset fun x _ ↦ mem_iUnion₂.mpr ⟨𝓝 x, mem_range_self x, rfl⟩

end TopologyByExample.HomeoGroups
