/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpPointwiseDimension.CoordinateFamilies
public import TopologyByExample.OpenProblems.Solutions.CpPointwiseDimension.Realized
public import TopologyByExample.OpenProblems.Solutions.CpPointwiseDimension.PairedLabels

/-!
# Compactified labels from countable families of functions

A coordinate separates two distinct points of the compact model. Choosing two rational
thresholds gives a continuous switch with prescribed endpoint values. The original
algebra is closed under the blends defined by these switches.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions
open CpDimensionQuotients BoundedCoord0015 CoordinateDim0015 CompactLabels0015
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.OriginalCoord0015
noncomputable section
variable {X : Type} [TopologicalSpace X]
variable (A : Set (CpSpace X)) (C : Set (CpSpace (StoneCech X)))

/-- The separating switches on the compact coordinate image. -/
def switches (j : C × Bool × ℚ × ℚ) : C(Image C, I) :=
  switch (fun f : C ↦ read C f.val f.prop) j

/-- The original-space function obtained by restricting the compact switch. -/
def originalSwitch (j : C × Bool × ℚ × ℚ) : CpSpace X :=
  restrict (cpClip j.2.2.1 j.2.2.2 (if j.2.1 then cpNeg j.1.val else j.1.val))

/-- The restricted separating switch belongs to the original family. -/
lemma originalSwitch_mem (h : Compatible A C) (j : C × Bool × ℚ × ℚ) :
    originalSwitch C j ∈ A := by
  apply h.restrict_mem
  apply h.comp.clip
  split
  · exact h.comp.neg _ j.1.prop
  · exact j.1.prop

/-- The original and compactified switch have the same value at actual points. -/
lemma originalSwitch_val (j : C × Bool × ℚ × ℚ) (x : X) :
    (originalSwitch C j).val x = ((switches C j) (project C (stoneCechUnit x))).val := by
  rcases j with ⟨f, b, a, c⟩
  cases b <;> rfl

/-- A coordinate switch separates any two ordered distinct points of the compact model. -/
lemma switches_separate_image :
    ∀ x y : Image C, x ≠ y → ∃ j, switches C j x = 0 ∧ switches C j y = 1 := by
  apply switches_separate
  intro x y hn
  by_contra! he
  exact hn (Subtype.ext (funext he))

/-- Interpolate between two functions using a separating switch. -/
def blendFn (u v : CpSpace X) (j : C × Bool × ℚ × ℚ) : CpSpace X :=
  cpAdd (cpMul (cpAdd (cpConst 1) (cpNeg (originalSwitch C j))) u)
    (cpMul (originalSwitch C j) v)

/-- The pointwise algebra contains every switch interpolation between its members. -/
lemma blend_mem (h : Compatible A C) (u v : A) (j : C × Bool × ℚ × ℚ) :
    blendFn C u.val v.val j ∈ A := by
  have h1 : cpConst (X := X) 1 ∈ A := by simpa using h.base.const 1
  have hj := originalSwitch_mem A C h j
  exact h.base.add _ (h.base.mul _ (h.base.add _ h1 _ (h.base.neg _ hj)) _ u.prop)
    _ (h.base.mul _ hj _ v.prop)

/-- Evaluation of a blend is the corresponding interpolation of the readings. -/
lemma blend_reading (h : Compatible A C) (u v : A) (j : C × Bool × ℚ × ℚ) (x : realized C) :
    reading C (blendFn C u.val v.val j) x =
    (1 - (switches C j x.val).val) * reading C u.val x +
    (switches C j x.val).val * reading C v.val x := by
  obtain ⟨x, rfl⟩ := point_rep C x
  rw [reading_point C _ (h.lift_mem _ (blend_mem A C h u v j)),
    reading_point C _ (h.lift_mem _ u.prop),
    reading_point C _ (h.lift_mem _ v.prop)]
  change ((1 + -(originalSwitch C j).val x) * u.val.val x +
    (originalSwitch C j).val x * v.val.val x) = _
  rw [originalSwitch_val]
  rfl

/-- The compatible coordinate families yield all data for the compact matching
lemma, with the original points identified when their compact coordinates coincide. -/
def makeFrame (h : Compatible A C) : Frame A (realized C) (Image C) (C × Bool × ℚ × ℚ) where
  p f := reading C f.val
  ι := Subtype.val
  s := switches C
  sep := switches_separate_image C
  valI f b := readThreshold C (modulus f.val) 1 b (h.threshold_mem _ (h.base.abs _ f.prop) 1 b)
  readI f b x := by
    obtain ⟨x, rfl⟩ := point_rep C x
    rw [reading_point C _ (h.lift_mem _ f.prop)]
    exact readThreshold_unit ..
  blend u v j := ⟨blendFn C u.val v.val j, blend_mem A C h u v j⟩
  valBlend := blend_reading A C h
  edit := edit_of_blends (fun f : A ↦ reading C f.val) Subtype.val Subtype.val_injective
    (switches C) (switches_separate_image C)
    (fun u v j ↦ ⟨blendFn C u.val v.val j, blend_mem A C h u v j⟩) (blend_reading A C h)

/-- The evaluation in the compactified frame is the reading on realized points. -/
@[simp] lemma makeFrame_p (h : Compatible A C) (f : A) (x : realized C) :
    (makeFrame A C h).p f x = reading C f.val x := rfl

/-- The frame embeds the realized points by subtype inclusion. -/
@[simp] lemma makeFrame_ι (h : Compatible A C) (x : realized C) :
    (makeFrame A C h).ι x = x.val := rfl
end
end TopologyByExample.OpenProblems.Solutions.OriginalCoord0015
