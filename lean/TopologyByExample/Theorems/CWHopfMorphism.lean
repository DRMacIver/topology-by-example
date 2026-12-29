/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopfChains

/-!
# Augmented chain maps

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient ring varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [ChainCoefficients]

universe u

/-- A morphism of augmented chain complexes preserving degrees. -/
structure Morphism (A B : Chains.{u}) where
  /-- Map of total chains. -/
  app : V A.B →ₗ[𝕜] V B.B
  /-- Chain equation. -/
  d : ∀ x, B.d (app x) = app (A.d x)
  /-- Preservation of degrees. -/
  g : ∀ {n x}, x ∈ G A.g n → app x ∈ G B.g n
  /-- Preservation of augmentation. -/
  a : ∀ x, aug B.g (app x) = aug A.g x

namespace Morphism

variable {A B C : Chains.{u}}

/-- Composition of augmented chain maps. -/
def comp (f : Morphism B C) (g : Morphism A B) : Morphism A C where
  app := f.app.comp g.app
  d := fun x ↦ by simp only [LinearMap.comp_apply, f.d, g.d]
  g := fun h ↦ f.g (g.g h)
  a := fun x ↦ by simp only [LinearMap.comp_apply, f.a, g.a]

/-- Identity augmented chain map. -/
def id (A : Chains.{u}) : Morphism A A where
  app := LinearMap.id
  d _ := rfl
  g h := h
  a _ := rfl

end Morphism

end TopologyByExample.CWComplexes.Hopf
