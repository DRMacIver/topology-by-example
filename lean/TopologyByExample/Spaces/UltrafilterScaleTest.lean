/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScaleSingle
public import TopologyByExample.Spaces.MichaelScaleProducts

/-!
# Lindelöf tests for preserving the U-Menger property in products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics

universe u v

variable {X : Type u} [TopologicalSpace X] {Y : Type v} [TopologicalSpace Y]

/-- Product with each U-Menger space is Lindelöf. -/
def LindelofWithFilter (U : Filter ℕ) (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (Y : Type v) [TopologicalSpace Y], Chooses U Y → LindelofSpace (X × Y)

/-- Under 𝔡 = ℵ₁, it suffices to require Lindelöfness of the products. -/
theorem LindelofWithFilter.preserves (hd : dominatingNumber = ℵ₁)
    (U : Ultrafilter ℕ) (hu : (U : Filter ℕ) ≤ atTop) (h : LindelofWithFilter.{u, v} U X)
    (hy : Chooses U Y) : Chooses U (X × Y) := by
  have := h _ hy
  refine chooses_of_products hd U hu fun A ha ↦ ?_
  have := h _ (ha.preserves hu hy)
  let e : X × (A.space × Y) ≃ₜ (X × Y) × A.space :=
    ((Homeomorph.refl _).prodCongr (Homeomorph.prodComm _ _)).trans
      (Homeomorph.prodAssoc _ _ _).symm
  exact LindelofSpace.of_continuous_surjective e.continuous e.surjective

/-- Every U-Menger space is Menger, so a productive Menger test also works. -/
theorem LindelofWithMenger.preserves_filter (h : LindelofWithMenger.{u, v} X)
    (hd : dominatingNumber = ℵ₁) (U : Ultrafilter ℕ) (hu : (U : Filter ℕ) ≤ atTop)
    (hy : Chooses U Y) : Chooses U (X × Y) :=
  LindelofWithFilter.preserves hd U hu (fun Z _ hz ↦ h Z hz.menger) hy

end TopologyByExample.MichaelScale
