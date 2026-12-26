/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.TinyBundle039
import Mathlib.Tactic.TypeStar

/-!
# Cut points of uniform cones

The apex detects disconnectedness of the base, while the top of
a ray can always be removed without disconnecting the cone.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.UniformCone

variable {X : Type*} [TopologicalSpace X]

/-- A disconnected base makes the apex a cut point. -/
theorem hasCutPoint (h : ¬PreconnectedSpace X) : HasCutPoint (UniformCone X) where
  exists_point := by
    refine ⟨apex, fun hc ↦ h ⟨?_⟩⟩
    have hr : range (of : X × ConeHeight → UniformCone X) = {apex}ᶜ := by
      ext z
      cases z with
      | none => exact iff_of_false (fun ⟨p, he⟩ ↦ of_ne_apex p he) (fun ha ↦ ha rfl)
      | some p => exact iff_of_true (mem_range_self p) (of_ne_apex p)
    have hp : IsPreconnected (univ : Set (X × ConeHeight)) := by
      rw [← isOpenEmbedding_of.isInducing.isPreconnected_image, image_univ, hr]
      exact hc
    have he : Prod.fst '' (univ : Set (X × ConeHeight)) = univ :=
      univ_subset_iff.mp fun x _ ↦ ⟨(x, ⟨1, zero_lt_one, le_rfl⟩), trivial, rfl⟩
    exact he ▸ hp.image Prod.fst continuous_fst.continuousOn

/-- Every remaining point lies in a connected radial segment containing the apex. -/
theorem preconnected_without_base (x : X) :
    IsPreconnected ({base x}ᶜ : Set (UniformCone X)) := by
  apply isPreconnected_of_forall apex
  rintro (_ | p) hz
  · exact ⟨{apex}, singleton_subset_iff.mpr hz, rfl, rfl, isPreconnected_singleton⟩
  let t : unitInterval := ⟨p.2.val, p.2.property.1.le, p.2.property.2⟩
  have ht : radial p.1 t = of p := by
    simp only [radial, t, dite_eq_left p.2.property.1]
  refine ⟨radial p.1 '' Iic t, ?_, ⟨0, t.property.1, radial_zero _⟩, ⟨t, le_rfl, ht⟩,
    isPreconnected_Iic.image _ (continuous_radial _).continuousOn⟩
  rintro _ ⟨s, hs, rfl⟩ (he : radial p.1 s = base x)
  have he' : s.val = 1 := (height_radial _ _).symm.trans (congrArg height he)
  have hts : t = s := le_antisymm (show t.val ≤ s.val by rw [he']; exact t.property.2) hs
  exact hz (ht.symm.trans ((congrArg (radial p.1) hts).trans he))

/-- No uniform cone has all its points cut points. -/
theorem not_cutPointSpace : ¬CutPointSpace (UniformCone X) := by
  intro h
  rcases isEmpty_or_nonempty X with he | hn
  · apply h.cut apex
    rw [show ({apex}ᶜ : Set (UniformCone X)) = ∅ by
      ext z
      cases z with
      | none => exact iff_of_false (fun ha ↦ ha rfl) id
      | some p => exact (he.false p.1).elim]
    exact isPreconnected_empty
  obtain ⟨x⟩ := hn
  exact h.cut (base x) (preconnected_without_base x)

end TopologyByExample.UniformCone
