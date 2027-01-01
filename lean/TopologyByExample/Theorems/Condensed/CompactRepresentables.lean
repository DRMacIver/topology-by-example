/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.CategoryTheory.Presentable.Finite
public import TopologyByExample.Theorems.Condensed.Yoneda
public import TopologyByExample.Theorems.Condensed.FiniteSubcover

import Mathlib.CategoryTheory.Limits.FilteredColimitCommutesFiniteLimit
import Mathlib.CategoryTheory.Sites.Limits

/-!
# Categorical compactness of compact Hausdorff spaces

Filtered colimits of condensed sets are computed on sections. Indeed, the sheaf condition
for the coherent topology reduces to finite products and equalizers, which commute with
filtered colimits of sets. Thus evaluation on each compact Hausdorff space preserves
filtered colimits, and the corresponding representable condensed set is finitely presentable.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open CategoryTheory Limits Opposite

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

private theorem isSheaf_flip {C D J : Type*} [Category* C] [Category* D] [Category* J]
    {T : GrothendieckTopology C} (F : J ⥤ Sheaf T D) :
    Presheaf.IsSheaf T (F ⋙ sheafToPresheaf T D).flip := by
  rw [Presheaf.isSheaf_iff_isLimit]
  intro X S hS
  refine ⟨evaluationJointlyReflectsLimits _ fun j ↦ ?_⟩
  exact ((Presheaf.isSheaf_iff_isLimit _ _).mp (F.obj j).property S hS).some

/-- The inclusion of condensed sets into presheaves preserves filtered colimits. -/
theorem preservesFilteredColimits_sheafToPresheaf :
    PreservesFilteredColimits (sheafToPresheaf (coherentTopology CompHaus.{u}) (Type (u + 1))) where
  preserves_filtered_colimits J _ _ := by
    refine ⟨fun {F} ↦ ?_⟩
    suffices CreatesColimit F (sheafToPresheaf _ _) from inferInstance
    refine Sheaf.createsColimitOfIsSheaf F fun c hc ↦ ?_
    let i : c.pt ≅ (F ⋙ sheafToPresheaf _ _).flip ⋙ colim :=
      hc.coconePointUniqueUpToIso (pointwiseIsColimit _)
    rw [Presheaf.isSheaf_of_iso_iff i]
    exact Presheaf.isSheaf_coherent_of_hasPullbacks_comp _ colim (isSheaf_flip F)

/-- Evaluation of condensed sets on a compact Hausdorff space preserves filtered colimits. -/
theorem preservesFilteredColimits_sections (K : CompHaus.{u}) :
    PreservesFilteredColimits
      ((sheafSections (coherentTopology CompHaus) (Type (u + 1))).obj (op K)) := by
  have := preservesFilteredColimits_sheafToPresheaf.{u}
  exact comp_preservesFilteredColimits (sheafToPresheaf _ _) ((evaluation _ _).obj (op K))

/-- The condensation of any compact Hausdorff space is categorically compact. -/
theorem isFinitelyPresentable_obj (K : Type u) [TopologicalSpace K] [CompactSpace K] [T2Space K] :
    IsFinitelyPresentable.{u + 1} (obj K) := by
  let i : coyoneda.obj (op (obj K)) ≅
      (sheafSections (coherentTopology CompHaus) (Type (u + 1))).obj (op (CompHaus.of K)) :=
    NatIso.ofComponents (fun X ↦ (homEquiv (CompHaus.of K) X).toIso) fun _ ↦ rfl
  have := preservesFilteredColimits_sections (CompHaus.of K)
  rw [isFinitelyPresentable_iff_preservesFilteredColimits]
  exact ⟨fun J _ _ ↦ preservesColimitsOfShape_of_natIso i.symm⟩

/-- Every compact Hausdorff space gives a quasicompact condensed set. -/
theorem quasicompact_obj (K : Type u) [TopologicalSpace K] [CompactSpace K] [T2Space K] :
    Quasicompact (obj K) := by
  have := isFinitelyPresentable_obj K
  exact quasicompact_of_isFinitelyPresentable

end TopologyByExample.CondensedTopology.Ordinary
