/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.Comparison

/-!
# Recognising condensed sets arising from spaces

A condensed set comes from a topological space exactly when the adjunction unit is invertible.
For an arbitrary space the counit becomes invertible on applying ordinary condensation, since
it is injective on points and every compact Hausdorff probe lifts.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open CategoryTheory CondensedSet Opposite

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

/-- Ordinary condensation inverts the counit, even for spaces without compact generation. -/
theorem isIso_map_counit (X : TopCat.{u + 1}) :
    IsIso (topCatToCondensedSet.map (topCatAdjunction.counit.app X)) := by
  apply (isIso_topCatToCondensedSet_map_iff _).mpr
  intro K
  refine ⟨fun f g h ↦ ContinuousMap.ext fun k ↦
    (topCatAdjunctionCounit_bijective X).1 (DFunLike.congr_fun h k), fun f ↦ ?_⟩
  exact ⟨(topCatAdjunctionUnit X.toCondensedSet).hom.app (op K) f, rfl⟩

/-- The adjunction unit is invertible on the condensed set of any topological space. -/
theorem isIso_unit_obj (X : TopCat.{u + 1}) :
    IsIso (topCatAdjunction.unit.app (topCatToCondensedSet.obj X)) := by
  have := isIso_map_counit X
  exact isIso_of_comp_hom_eq_id _ (topCatAdjunction.right_triangle_components X)

/-- A condensed set arises from a topological space exactly when its unit is invertible. -/
theorem isIso_unit_iff_mem_essImage (S : CondensedSet.{u}) :
    IsIso (topCatAdjunction.unit.app S) ↔ topCatToCondensedSet.essImage S := by
  constructor
  · intro h
    exact ⟨_, ⟨(asIso (topCatAdjunction.unit.app S)).symm⟩⟩
  · rintro ⟨X, ⟨e⟩⟩
    exact (NatTrans.isIso_app_iff_of_iso topCatAdjunction.unit e).mp (isIso_unit_obj X)

end TopologyByExample.CondensedTopology.Ordinary
