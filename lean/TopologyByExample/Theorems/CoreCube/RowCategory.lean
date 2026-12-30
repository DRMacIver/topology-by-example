/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Pieces
public import Mathlib.Topology.Baire.Lemmas
import TopologyByExample.Theorems.Category
import Mathlib.Topology.Baire.BaireMeasurable

/-!
# Category in the marked construction

The projection to the base is open, and the inclusion of the base has
dense image. Both maps pull residual sets back to residual sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube.Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

/-- The image of an open set under the projection to the base is its open trace. -/
theorem openQuotient_foot : IsOpenQuotientMap (foot : Space A S T → A.B) := by
  refine ⟨fun b ↦ ⟨base b, rfl⟩, continuous_foot, fun U hu ↦ ?_⟩
  have h : foot '' U = base ⁻¹' U := by
    ext b
    exact ⟨fun ⟨x, hx, e⟩ ↦ e ▸ (open_iff.mp hu).site x hx, fun h ↦ ⟨base b, h, rfl⟩⟩
  rw [h]
  exact (open_iff.mp hu).trace

/-- Every residual set restricts to a residual set on the base. -/
theorem residual_base :
    Tendsto (base : A.B → Space A S T) (residual A.B) (residual (Space A S T)) := by
  apply le_countableGenerate_iff_of_countableInterFilter.mpr
  rintro U ⟨ho, hd⟩
  refine residual_of_dense_open (ho.preimage continuous_base) (dense_iff_inter_open.mpr ?_)
  rintro V hv ⟨b, hb⟩
  obtain ⟨x, hx, hxU⟩ := hd.inter_open_nonempty (foot ⁻¹' V)
    (hv.preimage continuous_foot) ⟨base b, hb⟩
  exact ⟨foot x, hx, (open_iff.mp ho).site x hxU⟩

/-- A set of the base is meagre exactly when its full preimage is meagre. -/
theorem meagre_preimage_foot_iff {D : Set A.B} :
    IsMeagre ((foot : Space A S T → A.B) ⁻¹' D) ↔ IsMeagre D :=
  ⟨fun h ↦ residual_base h, fun h ↦ h.preimage_of_isOpenMap continuous_foot
    openQuotient_foot.isOpenMap⟩

/-- Meagreness of the whole space depends only on the base. -/
theorem meagre_iff :
    IsMeagre (univ : Set (Space A S T)) ↔ IsMeagre (univ : Set A.B) :=
  meagre_preimage_foot_iff (D := univ)

/-- The whole space is Baire exactly when its base is Baire. -/
theorem baire_iff : BaireSpace (Space A S T) ↔ BaireSpace A.B :=
  ⟨fun _ ↦ (openQuotient_foot (S := S) (T := T)).baireSpace,
    fun _ ↦ baireSpace_of_isInducing_of_denseRange embedding_base.isInducing dense_base⟩

end TopologyByExample.CoreCube.Space
