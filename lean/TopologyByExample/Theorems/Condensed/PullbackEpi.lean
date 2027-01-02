/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.PullbackSections
import Mathlib.Condensed.Epi

/-!
# Epimorphisms between pullbacks of condensed sets

An epimorphism onto each input induces an epimorphism onto the pullback.
On Stonean spaces one can lift both sections at once.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open CategoryTheory Limits Opposite

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

variable {X Y Z A B : CondensedSet.{u}}

/-- Covering the two sources by epimorphisms covers their pullback. -/
theorem epi_pullbackLift (f : X ⟶ Z) (g : Y ⟶ Z) (i : A ⟶ X) (j : B ⟶ Y) [Epi i] [Epi j] :
    Epi (pullback.lift (f := f) (g := g) (pullback.fst (i ≫ f) (j ≫ g) ≫ i)
      (pullback.snd (i ≫ f) (j ≫ g) ≫ j)
      (by rw [Category.assoc, Category.assoc, pullback.condition])) := by
  apply (CondensedSet.epi_iff_surjective_on_stonean _).mpr
  intro S z
  let T := op S.compHaus
  have h := isPullback_app f g S.compHaus
  obtain ⟨x, hx⟩ := (CondensedSet.epi_iff_surjective_on_stonean i).mp inferInstance S
    ((pullback.fst f g).hom.app T z)
  obtain ⟨y, hy⟩ := (CondensedSet.epi_iff_surjective_on_stonean j).mp inferInstance S
    ((pullback.snd f g).hom.app T z)
  have hxy : (i ≫ f).hom.app T x = (j ≫ g).hom.app T y := by
    change f.hom.app T (i.hom.app T x) = g.hom.app T (j.hom.app T y)
    rw [hx, hy]
    exact ConcreteCategory.congr_hom h.w z
  obtain ⟨w, hw₁, hw₂⟩ := Types.exists_of_isPullback
    (isPullback_app (i ≫ f) (j ≫ g) S.compHaus) x y hxy
  refine ⟨w, Types.ext_of_isPullback h ?_ ?_⟩
  · exact (congrArg (fun a : pullback (i ≫ f) (j ≫ g) ⟶ X ↦ a.hom.app T w)
      (pullback.lift_fst _ _ _)).trans ((congrArg (i.hom.app T) hw₁).trans hx)
  · exact (congrArg (fun a : pullback (i ≫ f) (j ≫ g) ⟶ Y ↦ a.hom.app T w)
      (pullback.lift_snd _ _ _)).trans ((congrArg (j.hom.app T) hw₂).trans hy)

end TopologyByExample.CondensedTopology.Ordinary
