/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients.CoordinateImage
public import TopologyByExample.OpenProblems.Solutions.CpPointwiseDimension.CompactLabels
public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Order.Interval.Set.IsoIoo

/-!
# Reading real-valued functions on compact coordinate images

Compose a real-valued function with an order embedding into a bounded interval before
extending it to the Stone–Čech compactification. Its original values can be distinguished
at actual points. A second kind of coordinate extends a continuous threshold test with
values in the closed unit interval, including at points of the remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open TopologyByExample.OpenProblems.Solutions
open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.BoundedCoord0015

/-- An increasing embedding of the real line into the open interval from minus one to one. -/
noncomputable def compress (r : ℝ) : ℝ := ((orderIsoIooNegOneOne ℝ r).val)

/-- Compression preserves strict order. -/
theorem strictMono_compress : StrictMono compress :=
  fun _ _ h ↦ (orderIsoIooNegOneOne ℝ).strictMono h

/-- Compression is an open embedding. -/
theorem openEmbedding_compress : IsOpenEmbedding compress :=
  isOpen_Ioo.isOpenEmbedding_subtypeVal.comp (orderIsoIooNegOneOne ℝ).toHomeomorph.isOpenEmbedding

/-- Compression is continuous. -/
theorem continuous_compress : Continuous compress := openEmbedding_compress.continuous

variable {X : Type} [TopologicalSpace X]

/-- The real-valued extension of a compressed function to the Stone–Čech compactification. -/
noncomputable def lift (f : CpSpace X) : CpSpace (StoneCech X) := by
  let g (x : X) : Icc (-1 : ℝ) 1 := ⟨compress (f.val x),
    Ioo_subset_Icc_self ((orderIsoIooNegOneOne ℝ (f.val x)).prop)⟩
  have cg : Continuous g := (continuous_compress.comp f.prop).subtype_mk _
  exact ⟨fun z ↦ (stoneCechExtend cg z).val,
    continuous_subtypeVal.comp (continuous_stoneCechExtend _)⟩

/-- The extended coordinate agrees with the compressed value on the original space. -/
@[simp] theorem lift_unit (f : CpSpace X) (x : X) :
    (lift f).val (stoneCechUnit x) = compress (f.val x) := by simp [lift]

/-- Pointwise absolute value of a real-valued function. -/
def modulus (f : CpSpace X) : CpSpace X := ⟨fun x ↦ |f.val x|, f.prop.abs⟩

/-- Extend a bounded interval-valued continuous function to a real coordinate. -/
noncomputable def unitLift (g : C(X, I)) : CpSpace (StoneCech X) :=
  ⟨fun z ↦ (stoneCechExtend g.continuous z).val,
    continuous_subtypeVal.comp (continuous_stoneCechExtend _)⟩

/-- An interval-valued coordinate keeps its original values under extension. -/
@[simp] theorem unitLift_unit (g : C(X, I)) (x : X) :
    (unitLift g).val (stoneCechUnit x) = (g x).val := by simp [unitLift]

/-- The extended values lie in the closed unit interval. -/
theorem unitLift_mem (g : C(X, I)) (z : StoneCech X) :
    (unitLift g).val z ∈ Icc 0 1 := (stoneCechExtend g.continuous z).prop

/-- A bounded continuous coordinate testing a function against two rational thresholds. -/
noncomputable def threshold (f : CpSpace X) (a b : ℚ) : CpSpace (StoneCech X) :=
  unitLift ⟨CompactLabels0015.clip a b ∘ f.val, (CompactLabels0015.cclip a b).comp f.prop⟩

/-- On original points the compactified threshold agrees with ordinary clipping. -/
@[simp] theorem threshold_unit (f : CpSpace X) (a b : ℚ) (x : X) :
    (threshold f a b).val (stoneCechUnit x) = (CompactLabels0015.clip a b (f.val x)).val :=
  unitLift_unit _ _

/-- A compactified threshold takes values in the closed unit interval. -/
theorem threshold_mem (f : CpSpace X) (a b : ℚ) (z : StoneCech X) :
    (threshold f a b).val z ∈ Icc 0 1 := unitLift_mem _ _

/-- A compactified coordinate in the generating family descends to its model. -/
def read {Z : Type} [TopologicalSpace Z] (A : Set (CpSpace Z)) (f : CpSpace Z) (hf : f ∈ A) :
    C(CpDimensionQuotients.Image A, ℝ) :=
  ⟨fun z ↦ z.val ⟨f, hf⟩, (continuous_apply _).comp continuous_subtypeVal⟩

/-- The normalized output of a test, read as a continuous switch on its compact coordinate image. -/
noncomputable def readThreshold (B : Set (CpSpace (StoneCech X))) (f : CpSpace X) (a b : ℚ)
    (h : threshold f a b ∈ B) : C(CpDimensionQuotients.Image B, I) := by
  let r := read B (threshold f a b) h
  have hr (p) : r p ∈ Icc 0 1 := by
    obtain ⟨z, rfl⟩ := CpDimensionQuotients.onto_project B p
    exact threshold_mem _ _ _ _
  exact ⟨fun p ↦ ⟨r p, hr p⟩, r.continuous.subtype_mk _⟩

/-- The readout agrees with its clipped value on actual points. -/
@[simp] theorem readThreshold_unit (B : Set (CpSpace (StoneCech X))) (f : CpSpace X)
    (a b : ℚ) (h : threshold f a b ∈ B) (x : X) :
    readThreshold B f a b h (CpDimensionQuotients.project B (stoneCechUnit x)) =
      CompactLabels0015.clip a b (f.val x) :=
  Subtype.ext (threshold_unit _ _ _ _)

/-- A compactified generating set containing the compressed input function separates
different values of that function at actual points. -/
theorem eq_of_projection_eq (B : Set (CpSpace (StoneCech X))) (f : CpSpace X) (h : lift f ∈ B)
    {x y : X} (he : CpDimensionQuotients.project B (stoneCechUnit x) =
      CpDimensionQuotients.project B (stoneCechUnit y)) : f.val x = f.val y := by
  apply strictMono_compress.injective
  rw [← lift_unit f x, ← lift_unit f y]
  exact congrFun (congrArg Subtype.val he) (⟨lift f, h⟩ : B)

end TopologyByExample.OpenProblems.Solutions.BoundedCoord0015
