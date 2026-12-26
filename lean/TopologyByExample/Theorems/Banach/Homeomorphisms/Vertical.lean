/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.HomeomorphismGroup
public import TopologyByExample.Theorems.Banach.Homeomorphisms.LocalCommutators

/-!
# Commutators on fibers of a product

On the product of a homogeneous compact space and a compact space, a
normal subgroup which displaces an open cylinder contains the commutator
of any two constant vertical maps isotopic to the identity on each fiber.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set
open scoped commutatorElement

namespace TopologyByExample.Banach.HomeomorphismGroup

attribute [local instance] homeomorphTopology isTopologicalGroup_homeomorph

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace Y] [T2Space Y]

/-- A continuous family of homeomorphisms of a compact Hausdorff space
defines a homeomorphism of the product. -/
def vertical : C(X, Y ≃ₜ Y) →* (X × Y ≃ₜ X × Y) where
  toFun a :=
    { toFun p := (p.1, a p.1 p.2)
      invFun p := (p.1, (a p.1).symm p.2)
      left_inv p := by simp
      right_inv p := by simp
      continuous_toFun := continuous_fst.prodMk (continuous_eval.comp <|
        (isEmbedding_toContinuousMap.continuous.comp
          (a.continuous.comp continuous_fst)).prodMk continuous_snd)
      continuous_invFun := continuous_fst.prodMk (continuous_eval.comp <|
        (isEmbedding_toContinuousMap.continuous.comp
          (a.continuous.comp continuous_fst).inv).prodMk continuous_snd) }
  map_one' := Homeomorph.ext fun _ ↦ rfl
  map_mul' _ _ := Homeomorph.ext fun _ ↦ rfl

/-- A normal subgroup displacing a nonempty open cylinder contains all
constant vertical commutators in the identity path component. -/
theorem vertical_commutator_mem [CompactSpace X] [T2Space X]
    (hh : ∀ x y : X, ∃ g : X ≃ₜ X, g x = y)
    {N : Subgroup (X × Y ≃ₜ X × Y)} [hN : N.Normal]
    {U : Set X} (ho : IsOpen U) (hu : U.Nonempty)
    {h : X × Y ≃ₜ X × Y} (hm : h ∈ N)
    (hd : Disjoint (Prod.fst ⁻¹' U) (h '' (Prod.fst ⁻¹' U)))
    (P Q : C(unitInterval, Y ≃ₜ Y)) (hp : P 0 = 1) (hq : Q 0 = 1) :
    (Homeomorph.refl X).prodCongr ⁅P 1, Q 1⁆ ∈ N := by
  let M := N.comap (vertical (X := X) (Y := Y))
  have : M.Normal := hN.comap vertical
  suffices ⁅ContinuousMap.const X (P 1), ContinuousMap.const X (Q 1)⁆ ∈ M from this
  apply constant_commutator_mem M _ P Q hp hq
  intro x
  obtain ⟨z, hz⟩ := hu
  obtain ⟨g, hg⟩ := hh z x
  let e := g.prodCongr (Homeomorph.refl Y)
  obtain ⟨k, hk, hd'⟩ := exists_displacement_image hm hd e
  refine ⟨g '' U, g.isOpenMap _ ho, ⟨z, hz, hg⟩, fun a b ha hb ↦ ?_⟩
  change vertical ⁅a, b⁆ ∈ N
  rw [map_commutatorElement]
  have hs (c : C(X, Y ≃ₜ Y)) (hc : ∀ y ∉ g '' U, c y = 1) :
      SupportedIn (vertical c) (e '' (Prod.fst ⁻¹' U)) := by
    rintro ⟨x, y⟩ hn
    have hx : x ∉ g '' U := by
      rintro ⟨w, hw, rfl⟩
      exact hn ⟨(w, y), hw, rfl⟩
    change (x, c x y) = (x, y)
    rw [hc x hx, Homeomorph.one_apply]
  exact commutator_mem_of_displaced hk hd' (hs a ha) (hs b hb)

end TopologyByExample.Banach.HomeomorphismGroup
