/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoxNormality.Test
public import TopologyByExample.Spaces.BoxRealPower

/-!
# The real box power and the convergent sequence box power

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BoxNormality

open Topology Set

/-- Reindex the points of each factor by a homeomorphism. -/
def Power.congr {T S : Type*} [TopologicalSpace T] [TopologicalSpace S] (e : T ≃ₜ S) :
    Power T ≃ₜ Power S where
  toFun x := ⟨e ∘ x.val⟩
  invFun y := ⟨e.symm ∘ y.val⟩
  left_inv x := Power.ext (funext fun i ↦ e.symm_apply_apply (x.val i))
  right_inv y := Power.ext (funext fun i ↦ e.apply_symm_apply (y.val i))
  continuous_toFun := (Power.embedding e.isEmbedding).continuous
  continuous_invFun := (Power.embedding e.symm.isEmbedding).continuous

/-- The generic box power on real sequences agrees with the real box
power used for the separation and covering properties. -/
def real : Power ℝ ≃ₜ BoxRealPower.Space where
  toFun x := ⟨x.val⟩
  invFun y := ⟨y.coord⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := by
    apply BoxRealPower.basis.continuous_iff.mpr
    rintro _ ⟨U, hu, rfl⟩
    exact Power.isOpen_box hu
  continuous_invFun := by
    apply Power.basis.continuous_iff.mpr
    rintro _ ⟨U, hu, rfl⟩
    exact BoxRealPower.isOpen_box hu

/-- The product of any real subspace and the box power of another
real subspace embeds into the real box power. -/
theorem embedding (S T : Set ℝ) :
    ∃ f : S × Power T → BoxRealPower.Space, IsEmbedding f := by
  have hS : IsEmbedding ((↑) : S → ℝ) := IsEmbedding.subtypeVal
  have hT : IsEmbedding ((↑) : T → ℝ) := IsEmbedding.subtypeVal
  have h := hS.prodMap (real.isEmbedding.comp (Power.embedding hT))
  exact ⟨_, BoxRealPower.headTailHomeomorph.symm.isEmbedding.comp h⟩

end TopologyByExample.BoxNormality
