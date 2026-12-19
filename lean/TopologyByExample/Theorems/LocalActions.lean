/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupNonHausdorff
public import TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Tactic.TypeStar

/-!
# Moving connected components

One supported move in a component with two distinguishable points puts an open
neighbourhood inside that component. Homogeneity carries this conclusion to
all points. Conversely, when components are open, every permutation of them
lifts to a homeomorphism of a homogeneous space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X] [HomogeneousSpace X]

/-- If a homogeneous strongly locally homogeneous T₀ space has a nontrivial connected
component, then every component is open. -/
theorem openComponents_of_homogeneous_slh [T0Space X] [StronglyLocallyHomogeneousSpace X]
    (ht : ¬TotallyDisconnectedSpace X) : LocalHomotopy.OpenComponents X := by
  rw [totallyDisconnectedSpace_iff_connectedComponent_subsingleton] at ht
  obtain ⟨z, hz⟩ := not_forall.mp ht
  obtain ⟨a, ha, b, hb, hne⟩ := Set.not_subsingleton_iff.mp hz
  obtain ⟨U, hu, hs⟩ := exists_isOpen_xor_mem hne
  obtain ⟨x, y, hx, hy, hxu, hyu⟩ : ∃ x y, x ∈ connectedComponent z ∧
      y ∈ connectedComponent z ∧ x ∈ U ∧ y ∉ U := by
    rcases hs with ⟨h, h'⟩ | ⟨h, h'⟩
    · exact ⟨a, b, ha, hb, h, h'⟩
    exact ⟨b, a, hb, ha, h, h'⟩
  obtain ⟨V, hv, hxv, hvu, move⟩ := StronglyLocallyHomogeneousSpace.out x U hu hxu
  have hsv : V ⊆ connectedComponent x := by
    rw [← connectedComponent_eq hx, connectedComponent_eq hy]
    rw [connectedComponent_eq hy] at hx
    intro t ht
    obtain ⟨g, hg, hfix⟩ := move x hxv t ht
    have hm := g.continuous.mapsTo_connectedComponent y hx
    rwa [hfix _ (fun h ↦ hyu (hvu h)), hg] at hm
  apply LocalHomotopy.components_iff.mpr
  intro w
  refine isOpen_iff_forall_mem_open.mpr fun t ht ↦ ?_
  obtain ⟨g, rfl⟩ := HomogeneousSpace.out x t
  rw [connectedComponent_eq ht]
  exact ⟨g '' V, (image_mono hsv).trans (g.continuous.image_connectedComponent_subset x),
    g.isOpenMap V hv, mem_image_of_mem g hxv⟩

/-- With open components, a permutation of the components of a homogeneous space
can be realised by a homeomorphism. -/
theorem lift_component_permutation (ho : LocalHomotopy.OpenComponents X)
    (σ : Equiv.Perm (ConnectedComponents X)) :
    ∃ f : X ≃ₜ X, ∀ x : X, ConnectedComponents.mk (f x) = σ (ConnectedComponents.mk x) := by
  classical
  cases isEmpty_or_nonempty X with
  | inl h => exact ⟨Homeomorph.refl X, fun x ↦ isEmptyElim x⟩
  | inr hn =>
    let q : X → ConnectedComponents X := ConnectedComponents.mk
    choose r hr using (ConnectedComponents.surjective_coe (α := X))
    choose g hg using fun i ↦ HomogeneousSpace.out hn.some (r i)
    have localEq (x : X) : ∀ᶠ y in 𝓝 x, q y = q x := by
      filter_upwards [(LocalHomotopy.components_iff.mp ho x).mem_nhds mem_connectedComponent]
        with y hy
      exact ConnectedComponents.coe_eq_coe'.mpr hy
    let act (τ : Equiv.Perm (ConnectedComponents X)) (x : X) :=
      g (τ (q x)) ((g (q x)).symm x)
    have proj (τ : Equiv.Perm (ConnectedComponents X)) (x : X) : q (act τ x) = τ (q x) := by
      have hx : x ∈ connectedComponent (g (q x) hn.some) := by
        rw [hg]
        exact ConnectedComponents.coe_eq_coe'.mp (hr (q x)).symm
      have hy := (g (q x)).symm.continuous.mapsTo_connectedComponent _ hx
      rw [Homeomorph.symm_apply_apply] at hy
      have hz := (g (τ (q x))).continuous.mapsTo_connectedComponent _ hy
      rw [hg] at hz
      exact (ConnectedComponents.coe_eq_coe'.mpr hz).trans (hr _)
    have cont (τ) : Continuous (act τ) := by
      refine continuous_iff_continuousAt.mpr fun x ↦ ?_
      apply ((g (q x)).symm.trans (g (τ (q x)))).continuous.continuousAt.congr
      filter_upwards [localEq x] with y hy
      simp only [act, hy, Homeomorph.trans_apply]
    have inv (τ : Equiv.Perm (ConnectedComponents X)) :
        Function.LeftInverse (act τ.symm) (act τ) := by
      intro x
      change g (τ.symm (q (act τ x))) ((g (q (act τ x))).symm (act τ x)) = x
      rw [proj, Equiv.symm_apply_apply]
      simp only [act, Homeomorph.symm_apply_apply, Homeomorph.apply_symm_apply]
    exact ⟨⟨⟨act σ, act σ.symm, inv σ, inv σ.symm⟩, cont σ, cont σ.symm⟩, proj σ⟩

/-- Every homogeneous space with open components and the homeomorphism fixed-point
property is connected. -/
theorem connected_of_homogeneous_openComponents_hfpp (ho : LocalHomotopy.OpenComponents X)
    [HomeomorphismFixedPointProperty X] : PreconnectedSpace X := by
  by_contra hn
  rw [preconnectedSpace_iff_connectedComponent] at hn
  obtain ⟨x, hx⟩ := not_forall.mp hn
  obtain ⟨y, hy⟩ := not_forall.mp (mt eq_univ_of_forall hx)
  have : Nontrivial (ConnectedComponents X) := ⟨⟨ConnectedComponents.mk y,
    ConnectedComponents.mk x, mt ConnectedComponents.coe_eq_coe'.mp hy⟩⟩
  obtain ⟨σ, hσ⟩ := NonHausdorff.exists_perm_forall_ne (ConnectedComponents X)
  obtain ⟨f, hf⟩ := lift_component_permutation ho σ
  obtain ⟨z, hz⟩ := HomeomorphismFixedPointProperty.out f
  exact hσ _ ((hf z).symm.trans (congrArg ConnectedComponents.mk hz))

end TopologyByExample.HomeoGroups
