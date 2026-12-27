/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerBasis
public import TopologyByExample.Theorems.CountableChainSpaces

/-!
# Fixed points in closed-ray powers

A gap supports a fixed-point-free map already on the alphabet.
For a complete order the coordinatewise supremum of the post-fixed
points is fixed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set Topology TopologicalSpace WithUpperSet

variable {I A : Type} [LinearOrder A]

theorem fixed (h : ∀ S : Set A, ∃ a, IsLUB S a) :
    FixedPointProperty (Space I A) := by
  refine ⟨fun f hf ↦ ?_⟩
  have hm : Monotone f := fun _ _ hxy ↦
    specializes.mp ((specializes.mpr hxy).map hf)
  let P := {x | x ≤ f x}
  choose z hz using fun i ↦ h ((fun x ↦ ofUpperSet (x i)) '' P)
  let x (i : I) := toUpperSet (z i)
  have le (y) (hy : y ∈ P) : y ≤ x := fun i ↦
    (hz i).1 (mem_image_of_mem _ hy)
  have hp : x ≤ f x := by
    intro i
    change z i ≤ ofUpperSet (f x i)
    apply (hz i).2
    rintro _ ⟨y, hy, rfl⟩
    exact ((show y ≤ f y from hy).trans (hm (le y hy))) i
  exact ⟨x, le_antisymm (le _ (hm hp)) hp⟩

theorem factor_fixed [Nonempty I] (h : FixedPointProperty (Space I A)) :
    FixedPointProperty (WithUpperSet A) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨x, hx⟩ := h.out (fun x _ ↦ f (x i))
    (continuous_pi fun _ ↦ hf.comp (continuous_apply i))
  exact ⟨x i, congrFun hx i⟩

theorem lub_of_fixed (h : FixedPointProperty (WithUpperSet A)) (S : Set A) :
    ∃ a, IsLUB S a := by
  by_contra hn
  let C : Set (WithUpperSet A) := (upperBounds S)ᶜ
  have hl : _root_.IsLowerSet C := fun _ _ hxy hy hx ↦
    hy (fun _ hs ↦ (hx hs).trans hxy)
  refine ChainSpace.not_fixedPointProperty_of_gap
    (fun _ ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet) hl ?_ ?_ h
  · intro x hx
    have hex : ∃ y ∈ S, ofUpperSet x < y := by
      by_contra! he
      exact hx (fun _ hy ↦ he _ hy)
    obtain ⟨y, hy, hxy⟩ := hex
    exact ⟨toUpperSet y, fun hu ↦ hn ⟨y, hu, fun _ hk ↦ hk hy⟩, hxy⟩
  · intro x hx
    have hxu : ofUpperSet x ∈ upperBounds S := not_not.mp hx
    have hex : ∃ y ∈ upperBounds S, y < ofUpperSet x := by
      by_contra! he
      exact hn ⟨ofUpperSet x, hxu, fun _ hy ↦ he _ hy⟩
    obtain ⟨y, hy, hyx⟩ := hex
    exact ⟨toUpperSet y, fun hn ↦ hn hy, hyx⟩

theorem fixed_iff [Nonempty I] :
    FixedPointProperty (Space I A) ↔ ∀ S : Set A, ∃ a, IsLUB S a :=
  ⟨fun h ↦ lub_of_fixed (factor_fixed h), fixed⟩

end TopologyByExample.RayPowers
