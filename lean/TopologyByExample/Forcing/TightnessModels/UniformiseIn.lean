/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TightnessModels.UniformiseAgreeing

/-!
# Separation for towers gives a uniformising tower

Work in a transitive model of ZFC. Suppose that there is a tower with arbitrarily large gaps, and
that for every such tower, with an almost disjoint family in its successive differences, every set
of indices can be separated. Then the complements of the rows of a tower form an increasing tower
whose differences along clubs can be uniformised.

This is a special case of the theorem for the towers which agree with a given one.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TowerCoding

open TransitiveModel BoundedQSet PartitionForcing Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- In the model `V` every set of indices can be separated, for every tower with arbitrarily large
gaps and every almost disjoint family in its successive differences. -/
@[expose] def SeparatesTowersIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∀ B ∈ V, ∀ A ∈ V, ∀ Y ∈ V, B ⊆ ZFSet.prod (aleph1In V) ZFSet.omega →
    A ⊆ ZFSet.prod (aleph1In V) ZFSet.omega → Y ⊆ aleph1In V →
      BoundedQSet.IsTower V (aleph1In V) B A → ∃ P ∈ V, Separates (aleph1In V) A Y P

/-- **Separation for towers gives a uniformising tower.** -/
theorem existsUniformisingTowerIn_of_separates (hsep : SeparatesTowersIn V) {B₀ A₀ : ZFSet.{u}}
    (hB₀ : B₀ ∈ V) (hT : BoundedQSet.IsTower V (aleph1In V) B₀ A₀) :
    ExistsUniformisingTowerIn V :=
  existsUniformisingTowerIn_of_separatesAgreeing
    (fun B hB A hA Y hY hBK hAK hYI h _ ↦ hsep B hB A hA Y hY hBK hAK hYI h) hB₀ hT

end TopologyByExample.Forcing.TowerCoding
