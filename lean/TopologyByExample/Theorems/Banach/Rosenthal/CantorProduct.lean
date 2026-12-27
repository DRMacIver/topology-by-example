/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rosenthal.Semidirect
public import TopologyByExample.Theorems.Banach.Rosenthal.CantorColour
public import Mathlib.Topology.ContinuousMap.Compact

/-!
# The semidirect product of functions and homeomorphisms

Homeomorphisms of a compact Hausdorff space act by isometries on its
space of real continuous functions. On Cantor space this gives a Polish
semidirect product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open SemidirectProduct Topology TopologicalSpace

namespace TopologyByExample.Banach

attribute [local instance] homeomorphTopology

/-- Precomposition by the inverse is a strongly continuous action. -/
def HomeomorphismGroup.precomposition (X : Type*) [TopologicalSpace X]
    [CompactSpace X] [T2Space X] : StrongLinearAction (X ≃ₜ X) C(X, ℝ) where
  act h :=
    { toFun f := f.comp h.symm.toContinuousMap
      map_add' _ _ := rfl
      map_smul' _ _ := rfl
      norm_map' f := by
        apply le_antisymm
        · exact (ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun x ↦ f.norm_coe_le_norm _
        · refine (ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun x ↦ ?_
          simpa using (f.comp h.symm.toContinuousMap).norm_coe_le_norm (h x) }
  one_act _ := rfl
  mul_act _ _ _ := rfl
  continuous_act f := by
    have := isTopologicalGroup_homeomorph X
    exact ContinuousMap.continuous_comp'.comp
      ((isEmbedding_toContinuousMap.continuous.comp continuous_inv).prodMk continuous_const)

namespace CantorColour

open scoped Semidirect

/-- The Polish group of continuous functions and homeomorphisms of Cantor space. -/
abbrev Motion := (HomeomorphismGroup.precomposition K).AffineGroup

/-- Addition of a function in the normal subgroup. -/
abbrev translate := (HomeomorphismGroup.precomposition K).translation

/-- Change of variables by a homeomorphism. -/
abbrev reindex : (K ≃ₜ K) →* Motion := inr

/-- Continuity of the group operations. -/
theorem isTopologicalGroup_motion : IsTopologicalGroup Motion := by
  have := isTopologicalGroup_homeomorph K
  exact (HomeomorphismGroup.precomposition K).isTopologicalGroup_affineGroup

/-- This semidirect product is Polish. -/
theorem polishSpace_motion : PolishSpace Motion := by
  have := polishSpace_homeomorph K
  have : PolishSpace (Multiplicative C(K, ℝ)) := inferInstanceAs (PolishSpace C(K, ℝ))
  infer_instance

/-- Addition of functions gives products of translations. -/
theorem translate_add (f g : C(K, ℝ)) : translate (f + g) = translate f * translate g :=
  (HomeomorphismGroup.precomposition K).translation_add f g

/-- A change of variables carries one translation to the corresponding translation. -/
theorem reindex_translate {h : K ≃ₜ K} {f g : C(K, ℝ)} (he : ∀ x, g (h x) = f x) :
    reindex h * translate f = translate g * reindex h := by
  have hg : (HomeomorphismGroup.precomposition K).act h f = g := by
    refine ContinuousMap.ext fun x ↦ ?_
    change f (h.symm x) = g x
    rw [← he, h.apply_symm_apply]
  exact ((HomeomorphismGroup.precomposition K).inr_translation h f).trans (by rw [hg])

/-- The inclusion of the normal subgroup is continuous. -/
theorem continuous_translate : Continuous translate :=
  (HomeomorphismGroup.precomposition K).continuous_translation

/-- The inclusion of the acting group is continuous. -/
theorem continuous_reindex : Continuous reindex :=
  Semidirect.continuous_inr

end CantorColour

end TopologyByExample.Banach
