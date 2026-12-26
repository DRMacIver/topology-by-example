/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Complexification

/-!
# Extending operators to complexifications

The diagonal extension of a real linear isometry is a complex linear isometry.
This construction embeds the space of operators with the pointwise topology
into its complex counterpart. It therefore preserves strong operator embeddings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology Function

namespace TopologyByExample.Banach.HilbertComplexification

variable {E F T : Type*}

/-- Apply a function to both coordinates of the complexification. -/
def map (f : E → F) (z : HilbertComplexification E) : HilbertComplexification F :=
  mk (f z.re) (f z.im)

/-- The extension preserves the identity. -/
@[simp]
theorem map_id (z : HilbertComplexification E) : map id z = z := rfl

/-- The extension preserves composition. -/
theorem map_comp (g : F → T) (f : E → F) (z : HilbertComplexification E) :
    map (g ∘ f) z = map g (map f z) := rfl

/-- Surjectivity passes to both coordinates. -/
theorem surjective_map {f : E → F} (hf : Surjective f) : Surjective (map f) := by
  intro z
  obtain ⟨x, hx⟩ := hf z.re
  obtain ⟨y, hy⟩ := hf z.im
  exact ⟨mk x y, ext hx hy⟩

variable [NormedAddCommGroup E] [NormedAddCommGroup F]

/-- Diagonal extension is a topological embedding for pointwise convergence. -/
theorem isEmbedding_map :
    IsEmbedding (map : (E → F) → HilbertComplexification E → HilbertComplexification F) := by
  let p (f : HilbertComplexification E → HilbertComplexification F) (x : E) := (f (mk x 0)).re
  have h : LeftInverse p map := fun _ ↦ rfl
  exact h.isEmbedding (continuous_pi fun x ↦ continuous_re.comp (continuous_apply (mk x 0)))
    (continuous_pi fun z ↦ continuous_mk (continuous_apply z.re) (continuous_apply z.im))

variable [InnerProductSpace ℝ E] [InnerProductSpace ℝ F]

/-- Extend a real linear isometry to a complex linear isometry. -/
def liftIsometry (f : E →ₗᵢ[ℝ] F) : HilbertComplexification E →ₗᵢ[ℂ] HilbertComplexification F where
  toFun := map f
  map_add' z w := by ext <;> simp [map]
  map_smul' c z := by
    ext <;> simp [map, re_smul, im_smul]
  norm_map' z := by
    apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
    simp [norm_sq, map]

/-- The extended isometry is the coordinatewise extension as a function. -/
theorem coe_liftIsometry (f : E →ₗᵢ[ℝ] F) : ⇑(liftIsometry f) = map f := rfl

end TopologyByExample.Banach.HilbertComplexification
