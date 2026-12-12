/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Order.IntermediateValue
public import TopologyByExample.Spaces.LongRay

/-!
# Points that no autohomeomorphism can exchange

Shared lemmas for TBE-OP-5557, 5616, 5653, 5654 and 5658. If no autohomeomorphism sends a point
`x` to a point `y ≠ x`, then the space is neither bihomogeneous nor strongly 2-homogeneous. Two
ways to see that no autohomeomorphism sends `x` to `y` are recorded:

* `x` is isolated and `y` is not;
* in a densely ordered conditionally complete linear order with its order topology, `x` is the
  least element and `y` lies strictly between two points: the complement of `x` is connected, while
  the complement of `y` is not.

All arguments are short and standard; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PointInvariantHomogeneity

open Set Topology TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- If no autohomeomorphism sends `x` to `y`, the space is not bihomogeneous. -/
theorem not_bihomogeneousSpace_of_forall_ne {x y : X} (hxy : ∀ h : X ≃ₜ X, h x ≠ y) :
    ¬BihomogeneousSpace X := fun h ↦ by
  obtain ⟨k, hk, -⟩ := h.out x y
  exact hxy k hk

/-- If no autohomeomorphism sends `x` to `y ≠ x`, the space is not strongly 2-homogeneous. -/
theorem not_stronglyTwoHomogeneousSpace_of_forall_ne {x y : X} (hne : x ≠ y)
    (hxy : ∀ h : X ≃ₜ X, h x ≠ y) : ¬StronglyTwoHomogeneousSpace X := fun h ↦ by
  obtain ⟨k, hk, -⟩ := h.out x y y x hne hne.symm
  exact hxy k hk

/-- An autohomeomorphism sends isolated points to isolated points. -/
theorem forall_ne_of_isOpen_singleton {x y : X} (hx : IsOpen ({x} : Set X))
    (hy : ¬IsOpen ({y} : Set X)) (h : X ≃ₜ X) : h x ≠ y := fun hxy ↦
  hy (by simpa [image_singleton, hxy] using h.isOpenMap _ hx)

/-- In a densely ordered conditionally complete linear order with its order topology, no
autohomeomorphism sends the least element `a` to a point `b` with `c < b < d`: the complement of
`a` is connected, while that of `b` is not. -/
theorem forall_ne_of_isBot {Y : Type*} [ConditionallyCompleteLinearOrder Y] [DenselyOrdered Y]
    [TopologicalSpace Y] [OrderTopology Y] {a b c d : Y} (ha : IsBot a) (hcb : c < b)
    (hbd : b < d) (h : Y ≃ₜ Y) : h a ≠ b := by
  intro hab
  have hcompl : ({a}ᶜ : Set Y) = Ioi a := by
    ext z
    simp only [mem_compl_iff, mem_singleton_iff, mem_Ioi]
    exact ⟨fun hz ↦ lt_of_le_of_ne (ha z) (Ne.symm hz), fun hz ↦ hz.ne'⟩
  have himg : h '' ({a}ᶜ : Set Y) = {b}ᶜ := by
    rw [image_compl_eq h.bijective, image_singleton, hab]
  have hpre : IsPreconnected ({b}ᶜ : Set Y) := by
    rw [← himg, hcompl]
    exact isPreconnected_Ioi.image _ h.continuous.continuousOn
  have hoc := isPreconnected_iff_ordConnected.1 hpre
  exact hoc.out (x := c) (y := d) hcb.ne hbd.ne' ⟨hcb.le, hbd.le⟩ rfl

/-- Every autohomeomorphism of the long ray fixes its least point. -/
theorem longRay_homeo_bot (h : LongRay ≃ₜ LongRay) : h ⊥ = ⊥ := by
  by_contra hne
  obtain ⟨d, hd⟩ := exists_gt (h ⊥)
  exact forall_ne_of_isBot isBot_bot (bot_lt_iff_ne_bot.2 hne) hd h rfl

end TopologyByExample.OpenProblems.Solutions.PointInvariantHomogeneity
