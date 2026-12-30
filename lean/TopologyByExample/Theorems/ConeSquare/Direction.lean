/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Model
import TopologyByExample.Theorems.ConeSquare.Moves

/-!
# Moving between cone directions through one vertex

A homeomorphism of the uncollapsed product which fixes each vanishing
fibre pointwise descends to the model. The moves on the coordinate
cylinders therefore show that each point off the apex has an open
neighbourhood in its orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

namespace Taper

variable {X : Type*} {h : X → I}

private theorem preserve {e : X × Q → X × Q}
    (he : ∀ z, h z.1 = 0 → e z = z) {z w : X × Q}
    (hw : project h z = project h w) : project h (e z) = project h (e w) := by
  obtain ⟨h₁, hz | h₂⟩ := (project_eq h _ _).mp hw
  · rwa [he z hz, he w (h₁ ▸ hz)]
  · rw [Prod.ext h₁ h₂]

/-- A product homeomorphism fixing each point over height zero induces
a homeomorphism of the variable cube. -/
theorem induce [TopologicalSpace X] [T2Space X] [CompactSpace X]
    (hh : Continuous h) {e : X × Q ≃ₜ X × Q} (he : ∀ z, h z.1 = 0 → e z = z) :
    ∃ d : Taper h ≃ₜ Taper h, ∀ z, d (project h z) = project h (e z) := by
  have hi (z : X × Q) (hz : h z.1 = 0) : e.symm z = z := e.symm_apply_eq.mpr (he z hz).symm
  refine same_fibres (continuous_project hh) (project_surjective h)
    ((continuous_project hh).comp e.continuous) ((project_surjective h).comp e.surjective)
    fun z w ↦ ⟨preserve he, fun hw ↦ ?_⟩
  simpa only [comp_apply, Homeomorph.symm_apply_apply] using preserve hi hw

end Taper

namespace OrderCone

variable {α : Type*} [PartialOrder α] [Fintype α]

/-- Points positive on a common vertex lie in the same orbit. -/
theorem move_positive {x y : Model α} (a : α)
    (hx : x.val.1.val a ≠ 0) (hy : y.val.1.val a ≠ 0) :
    ∃ e : Model α ≃ₜ Model α, e x = y := by
  obtain ⟨z, rfl⟩ := Taper.project_surjective radius x
  obtain ⟨w, rfl⟩ := Taper.project_surjective radius y
  obtain ⟨e, he, hm⟩ := flags.move_positive univ a (mem_univ _) (x := z) (y := w) hx hy
  obtain ⟨d, hd⟩ := Taper.induce continuous_radius (e := e)
    (fun u hu ↦ he _ (by rw [(radius_zero _).mp hu]; rfl))
  exact ⟨d, (hd z).trans (congrArg (Taper.project radius) hm)⟩

/-- A point with no positive coordinate is the apex. -/
theorem exists_positive {x : Model α} (hx : x ≠ apex α) : ∃ a, x.val.1.val a ≠ 0 := by
  obtain ⟨z, rfl⟩ := Taper.project_surjective radius x
  by_contra! h
  have he : z.1 = flags.origin univ := Subtype.ext (funext h)
  exact hx ((Taper.project_eq radius z (flags.origin univ, 0)).mpr
    ⟨he, .inl ((radius_zero _).mpr he)⟩)

/-- Every point of the punctured cone belongs to the interior of its
homeomorphism orbit. -/
theorem orbit_neighbourhood (x : Model α) (hx : x ≠ apex α) :
    ∀ᶠ y in 𝓝 x, ∃ e : Model α ≃ₜ Model α, e x = y := by
  obtain ⟨a, ha⟩ := exists_positive hx
  have hc : Continuous (fun y : Model α ↦ y.val.1.val a) :=
    (continuous_apply a).comp continuous_subtypeVal.fst.subtypeVal
  exact Filter.Eventually.mono (hc.continuousAt.eventually_ne ha)
    fun _ hy ↦ move_positive a ha hy

end OrderCone

end TopologyByExample.ConeSquare
