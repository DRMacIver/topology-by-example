/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniformConeTransfers
public import TopologyByExample.Theorems.AttachedLineLocal
public import TopologyByExample.Theorems.CWComplexProperties
import all TopologyByExample.Theorems.UniformConeTransfers
import all TopologyByExample.Theorems.AttachedLineLocal
import TopologyByExample.Theorems.TinyBundle046

/-!
# Pointed contractions on cones and attached lines

The radial expansion of a uniform cone fixes the apex. A pointed expansion
of any base extends across the attached lines by first expanding the zero
section and then the lines.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter ContinuousMap
open scoped unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace UniformCone

private def grow (p : I × UniformCone X) : UniformCone X :=
  match p.2 with
  | none => apex
  | some q => radialTo q p.1

private theorem height_grow (p : I × UniformCone X) : height (grow p) = p.1.val * height p.2 := by
  rcases p with ⟨t, _ | q⟩
  · exact (mul_zero t.val).symm
  exact height_radialTo q t

private theorem continuous_grow : Continuous (grow (X := X)) := by
  have hc : Continuous (fun p : I × UniformCone X ↦ height (grow p)) := by
    simp only [height_grow]
    exact (continuous_subtypeVal.comp continuous_fst).mul (continuous_height.comp continuous_snd)
  rw [continuous_iff_continuousAt]
  intro z
  by_cases he : grow z = apex
  · rw [continuousAt_def, he]
    intro U hU
    obtain ⟨ε, hε, hs⟩ := exists_strip_subset hU
    exact mem_of_superset ((isOpen_lt hc continuous_const).mem_nhds
      (show height (grow z) < ε by rwa [he, height_apex])) fun _ h ↦ hs h
  rcases z with ⟨t, _ | q⟩
  · exact (he rfl).elim
  have ht : 0 < t.val := by
    by_contra! h
    have ht0 : t = 0 := Subtype.ext (le_antisymm h t.property.1)
    exact he (by rw [ht0]; exact (radialTo q).source)
  let S : Set (I × (X × ConeHeight)) := {p | 0 < p.1.val}
  let f : I × (X × ConeHeight) → I × UniformCone X := Prod.map _root_.id of
  have hf : IsOpenEmbedding f := IsOpenEmbedding.id.prodMap isOpenEmbedding_of
  refine (hf.continuousAt_iff (x := (t, q))).mp ?_
  suffices h : ContinuousOn (grow ∘ f) S from
    (h _ ht).continuousAt ((isOpen_lt continuous_const (continuous_subtypeVal.comp
      continuous_fst)).mem_nhds ht)
  rw [continuousOn_iff_continuous_domRestrict]
  let k (p : S) : ConeHeight := ⟨p.val.1.val * p.val.2.2.val,
    mul_pos p.property p.val.2.2.property.1,
    (mul_le_of_le_one_left p.val.2.2.property.1.le p.val.1.property.2).trans p.val.2.2.property.2⟩
  have hk : Continuous k :=
    ((continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal)).mul
      (continuous_subtypeVal.comp
        (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal)))).subtype_mk _
  convert continuous_of.comp
    ((continuous_fst.comp (continuous_snd.comp continuous_subtypeVal)).prodMk hk) using 1
  funext p
  exact dite_eq_left (mul_pos p.property p.val.2.2.property.1)

/-- Expand radially from the apex, keeping it fixed throughout. -/
def pointedExpansion :
    (ContinuousMap.const (UniformCone X) apex).HomotopyRel (ContinuousMap.id _) {apex} where
  toFun := grow
  continuous_toFun := continuous_grow
  map_zero_left := by
    rintro (_ | q)
    · rfl
    exact (radialTo q).source
  map_one_left := by
    rintro (_ | q)
    · rfl
    exact (radialTo q).target
  prop' := by rintro t z (rfl : z = apex); rfl

/-- Constant multiplication at the apex has a homotopy unit. -/
theorem admitsHSpace : AdmitsHSpaceStructure (UniformCone X) :=
  admitsHSpace_of_pointed_contraction apex pointedExpansion

end UniformCone

namespace AttachedLines

/-- A pointed contraction of the base extends to a pointed contraction after attachment. -/
def pointedExpansion {x : X}
    (H : (ContinuousMap.const X x).HomotopyRel (ContinuousMap.id X) {x}) :
    (ContinuousMap.const (AttachedLines X) (zeroSection x)).HomotopyRel
      (ContinuousMap.id _) {zeroSection x} := by
  let r : C(AttachedLines X, AttachedLines X) :=
    ⟨zeroSection ∘ base, continuous_zeroSection.comp continuous_base⟩
  let F : (ContinuousMap.const (AttachedLines X) (zeroSection x)).HomotopyRel r {zeroSection x} :=
    { toFun := fun p ↦ zeroSection (H (p.1, p.2.base))
      continuous_toFun := continuous_zeroSection.comp
        (H.continuous.comp (continuous_fst.prodMk (continuous_base.comp continuous_snd)))
      map_zero_left := fun p ↦ congrArg zeroSection (H.map_zero_left p.base)
      map_one_left := fun p ↦ congrArg zeroSection (H.map_one_left p.base)
      prop' := by
        rintro t y (rfl : y = zeroSection x)
        exact congrArg zeroSection (H.prop t x rfl) }
  refine F.trans {
    toFun := fun p ↦ line p.2.base (p.1.val * p.2.height)
    continuous_toFun := continuous_slide
    map_zero_left := ?_
    map_one_left := ?_
    prop' := ?_ }
  · intro p
    simp [line, zeroSection, r]
  · rintro ⟨a, t⟩
    simp [line]
  rintro t y (rfl : y = zeroSection x)
  simp [line, zeroSection, r]

end AttachedLines

end TopologyByExample
