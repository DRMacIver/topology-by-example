/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.DoubleEndpointUS
public import TopologyByExample.Operators.ConsolidatedPart04
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# A contractible space with unique sequential limits that is not KC

The witness is the uniform-height cone over `[0, ω₁]` with its final point doubled. The cone is
contractible. A sequence with two limits has limits of the same height, by continuity of the
height; at positive height the cone is an open copy of the product of the base with `(0, 1]`, so
uniqueness of sequential limits passes from the base to the cone. The base embeds as a closed
subspace, so the cone is not KC because the base is not.

The declarations are in the namespace `TopologyByExample.UniformConeSequentialLimits`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.UniformConeSequentialLimits

variable {X : Type*} [TopologicalSpace X]

/-- Uniqueness of sequential limits passes from a space to its uniform-height cone. -/
theorem uniqueSequentialLimitsSpace_uniformCone [UniqueSequentialLimitsSpace X] :
    UniqueSequentialLimitsSpace (UniformCone X) where
  eq_of_tendsto {u a b} ha hb := by
    classical
    have hh : UniformCone.height a = UniformCone.height b :=
      tendsto_nhds_unique ((UniformCone.continuous_height.tendsto a).comp ha)
        ((UniformCone.continuous_height.tendsto b).comp hb)
    rcases a with _ | ⟨y, t⟩
    · rcases b with _ | ⟨y', t'⟩
      · rfl
      · exfalso
        have : (0 : ℝ) = t'.val := hh
        exact t'.property.1.ne this
    · rcases b with _ | ⟨y', t'⟩
      · exfalso
        have : t.val = (0 : ℝ) := hh
        exact t.property.1.ne' this
      · have hemb := UniformCone.isOpenEmbedding_of (X := X)
        have hev : ∀ᶠ n in atTop, u n ∈ range (UniformCone.of : X × ConeHeight → UniformCone X) :=
          ha (hemb.isOpen_range.mem_nhds ⟨(y, t), rfl⟩)
        let v : ℕ → X × ConeHeight := fun n ↦
          if h : u n ∈ range (UniformCone.of : X × ConeHeight → UniformCone X) then h.choose
          else (y, t)
        have hv : (UniformCone.of ∘ v) =ᶠ[atTop] u := by
          filter_upwards [hev] with n hn
          simp only [Function.comp_apply, v, hn, ↓reduceDIte]
          exact hn.choose_spec
        have ha' : Tendsto v atTop (𝓝 (y, t)) :=
          (hemb.tendsto_nhds_iff (y := (y, t))).2 ((tendsto_congr' hv).2 ha)
        have hb' : Tendsto v atTop (𝓝 (y', t')) :=
          (hemb.tendsto_nhds_iff (y := (y', t'))).2 ((tendsto_congr' hv).2 hb)
        have hy : y = y' :=
          UniqueSequentialLimitsSpace.eq_of_tendsto (continuous_fst.tendsto _ |>.comp ha')
            (continuous_fst.tendsto _ |>.comp hb')
        have ht : t = t' := Subtype.ext hh
        subst hy ht
        rfl

/-- If a space is not KC, neither is its uniform-height cone, which contains it as a closed
subspace. -/
theorem not_kcSpace_uniformCone (h : ¬KCSpace X) : ¬KCSpace (UniformCone X) := by
  intro hc
  refine h ⟨fun K hK ↦ ?_⟩
  have hcl := hc.isClosed_of_isCompact _ (hK.image UniformCone.continuous_base)
  have := hcl.preimage UniformCone.continuous_base
  rwa [preimage_image_eq _ UniformCone.isEmbedding_base.injective] at this

end TopologyByExample.UniformConeSequentialLimits
