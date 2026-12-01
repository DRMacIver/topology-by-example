/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GillmanJerisonLambda

/-!
# The Stone–Čech compactification of Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.GillmanJerisonLambda

/-- Extend the ambient inclusion to the compactification of Λ. -/
noncomputable def compactificationMap : StoneCech GillmanJerisonLambda → StoneCech ℝ :=
  stoneCechExtend isEmbedding_inclusion.continuous

/-- The compactification map is continuous. -/
theorem continuous_compactificationMap : Continuous compactificationMap :=
  continuous_stoneCechExtend isEmbedding_inclusion.continuous

/-- Extend the real inclusion in Λ to its compactification. -/
noncomputable def inverseCompactificationMap : StoneCech ℝ → StoneCech GillmanJerisonLambda :=
  stoneCechExtend (continuous_stoneCechUnit.comp continuous_real)

/-- The inverse compactification map is continuous. -/
theorem continuous_inverseCompactificationMap : Continuous inverseCompactificationMap :=
  continuous_stoneCechExtend (continuous_stoneCechUnit.comp continuous_real)

/-- The inverse map agrees with the canonical unit on the whole of Λ. -/
theorem inverseCompactificationMap_inclusion :
    inverseCompactificationMap ∘ inclusion = stoneCechUnit := by
  apply denseRange_real.equalizer
    (continuous_inverseCompactificationMap.comp isEmbedding_inclusion.continuous)
    continuous_stoneCechUnit
  funext x
  change inverseCompactificationMap (stoneCechUnit x) = stoneCechUnit (real x)
  exact stoneCechExtend_stoneCechUnit _ x

/-- The compactification maps are inverse on βΛ. -/
theorem inverse_compactificationMap :
    inverseCompactificationMap ∘ compactificationMap = id := by
  apply stoneCech_hom_ext
    (continuous_inverseCompactificationMap.comp continuous_compactificationMap) continuous_id
  funext x
  change inverseCompactificationMap (compactificationMap (stoneCechUnit x)) = stoneCechUnit x
  change inverseCompactificationMap
    (stoneCechExtend isEmbedding_inclusion.continuous (stoneCechUnit x)) = stoneCechUnit x
  rw [stoneCechExtend_stoneCechUnit]
  exact congrFun inverseCompactificationMap_inclusion x

/-- The compactification maps are inverse on βℝ. -/
theorem compactificationMap_inverse :
    compactificationMap ∘ inverseCompactificationMap = id := by
  apply stoneCech_hom_ext
    (continuous_compactificationMap.comp continuous_inverseCompactificationMap) continuous_id
  funext x
  change compactificationMap
    (stoneCechExtend (continuous_stoneCechUnit.comp continuous_real) (stoneCechUnit x)) =
      stoneCechUnit x
  rw [stoneCechExtend_stoneCechUnit]
  change stoneCechExtend isEmbedding_inclusion.continuous (stoneCechUnit (real x)) = stoneCechUnit x
  rw [stoneCechExtend_stoneCechUnit]
  rfl

/-- The canonical identification βΛ ≃ βℝ. -/
noncomputable def compactificationHomeomorph : StoneCech GillmanJerisonLambda ≃ₜ StoneCech ℝ where
  toFun := compactificationMap
  invFun := inverseCompactificationMap
  left_inv x := congrFun inverse_compactificationMap x
  right_inv x := congrFun compactificationMap_inverse x
  continuous_toFun := continuous_compactificationMap
  continuous_invFun := continuous_inverseCompactificationMap

/-- The compactification identification extends the actual ambient inclusion of Λ. -/
theorem compactificationHomeomorph_unit (x : GillmanJerisonLambda) :
    compactificationHomeomorph (stoneCechUnit x) = inclusion x :=
  stoneCechExtend_stoneCechUnit isEmbedding_inclusion.continuous x

end TopologyByExample.GillmanJerisonLambda
