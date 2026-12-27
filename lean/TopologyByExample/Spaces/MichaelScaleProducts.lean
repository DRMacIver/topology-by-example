/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleProductive
public import TopologyByExample.Spaces.MichaelScaleDominating

/-!
# The productive Menger and Hurewicz implications at 𝔡 = ℵ₁

The product tests of Szewczak and Tsaban, *Products of general Menger spaces*,
Theorem 3.13, are proved using only Michael families of increasing enumerations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics CoverGames SelectionPrinciples

universe u v

variable {X : Type u} [TopologicalSpace X] {Y : Type v} [TopologicalSpace Y]

/-- The test of having Lindelöf product with every Menger space. -/
def LindelofWithMenger (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (Y : Type v) [TopologicalSpace Y], Wins .point .fin .sequence Y → LindelofSpace (X × Y)

/-- Productively Lindelöf spaces pass the test at every universe level. -/
theorem test (h : ProductivelyLindelof X) : LindelofWithMenger.{u, v} X := by
  intro Y _ hy
  have := menger_lindelof hy
  exact h.prod_lindelof

namespace LindelofWithMenger

variable (h : LindelofWithMenger.{u, v} X)

include h

/-- Reassociate a triple product with a Michael partner on the left of
the second factor. -/
theorem triple {A : Family} (hm : Wins .point .fin .sequence (A.space × Y)) :
    LindelofSpace ((X × Y) × A.space) := by
  have := h _ hm
  let e : X × (A.space × Y) ≃ₜ (X × Y) × A.space :=
    ((Homeomorph.refl _).prodCongr (Homeomorph.prodComm _ _)).trans
      (Homeomorph.prodAssoc _ _ _).symm
  exact LindelofSpace.of_continuous_surjective e.continuous e.surjective

/-- Under 𝔡 = ℵ₁ the test suffices to preserve Menger in products. -/
theorem preserves_menger (hd : dominatingNumber = ℵ₁) (hy : Wins .point .fin .sequence Y) :
    Wins .point .fin .sequence (X × Y) := by
  have hb : boundingNumber = ℵ₁ :=
    le_antisymm (boundingNumber_le_dominatingNumber.trans_eq hd) aleph_one_le_boundingNumber
  let s := Scale.dominating (hb.trans hd.symm)
  have := h Y hy
  have := h.triple (A := s.family) (s.preserves_menger hb (Scale.dominates _) hy)
  exact menger_of_product s.family s.large

/-- Under 𝔡 = ℵ₁ the test also suffices to preserve Hurewicz in products. -/
theorem preserves_hurewicz (hd : dominatingNumber = ℵ₁) (hy : Hurewicz Y) :
    Hurewicz (X × Y) := by
  have := h Y hy.mengerSelection
  refine hurewicz_of_products hd fun A ha ↦ ?_
  exact h.triple (A := A) (A.partner hy)

end LindelofWithMenger

/-- Under 𝔡 = ℵ₁ productively Lindelöf spaces preserve both covering properties
in products. -/
theorem products (hd : dominatingNumber = ℵ₁) (h : ProductivelyLindelof X) :
    (Wins .point .fin .sequence Y → Wins .point .fin .sequence (X × Y)) ∧
      (Hurewicz Y → Hurewicz (X × Y)) :=
  ⟨(test h).preserves_menger hd, (test h).preserves_hurewicz hd⟩

end TopologyByExample.MichaelScale
