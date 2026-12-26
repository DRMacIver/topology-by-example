/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Transversal
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Tuple

/-!
# Tables for the equality of germs

A table assigns a test to a pair of array codes indicating the equality
of the two germs. A second table records when a germ is constant.
The choice of canonical labels works on these two tables alone.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Germ

open CaptureVertices Partition

variable {A E P U r w c f g h x y z t v k a d η : ZFSet.{u}}

/-- A joint parameter test read from a pair of array codes. -/
def same (E f g : ZFSet.{u}) := row (apply E (ZFSet.pair f g))

/-- The constant tests for a given array. -/
def fixed (P f : ZFSet.{u}) := row (apply P f)

/-- A partition of the parameter spaces of all arrays in the collection
according to their germs, with some classes designated as constant. -/
structure Classes (V : Set ZFSet.{u}) [TransitiveModel V] (S B A E P : ZFSet.{u}) : Prop where
  /-- The collection of arrays belongs to the model. -/
  arrays : A ∈ V
  /-- The equality table belongs to the model. -/
  comparisons : E ∈ V
  /-- The table of constant tests belongs to the model. -/
  constants : P ∈ V
  /-- Equality of germs is measurable. -/
  test : ∀ ⦃f g⦄, f ∈ A → g ∈ A → apply E (ZFSet.pair f g) ∈ B
  /-- The constant tests are measurable. -/
  test_const : ∀ ⦃f⦄, f ∈ A → apply P f ∈ B
  /-- Reflexivity. -/
  refl : ∀ ⦃f x⦄, f ∈ A → x ∈ S → same E f f x x
  /-- Symmetry. -/
  symm : ∀ ⦃f g x y⦄, f ∈ A → g ∈ A → x ∈ S → y ∈ S →
    same E f g x y → same E g f y x
  /-- Transitivity. -/
  trans : ∀ ⦃f g h x y z⦄, f ∈ A → g ∈ A → h ∈ A → x ∈ S → y ∈ S → z ∈ S →
    same E f g x y → same E g h y z → same E f h x z
  /-- The value of a constant germ is unique. -/
  unique : ∀ ⦃f x y z⦄, f ∈ A → x ∈ S → y ∈ S → z ∈ S →
    fixed P f x y → fixed P f x z → y = z
  /-- Being a given constant depends only on the germ. -/
  stable : ∀ ⦃f g x y z⦄, f ∈ A → g ∈ A → x ∈ S → y ∈ S → z ∈ S →
    same E f g x y → fixed P f x z → fixed P g y z
  /-- Two germs constant at the same value agree. -/
  agrees : ∀ ⦃f g x y z⦄, f ∈ A → g ∈ A → x ∈ S → y ∈ S → z ∈ S →
    fixed P f x z → fixed P g y z → same E f g x y

namespace Classes

variable (C : Classes V S B A E P)

include C

/-- Equality on a single array is an equivalence relation. -/
theorem related (hf : f ∈ A) : Related S (same E f f) :=
  ⟨fun _ hx ↦ C.refl hf hx, fun _ _ hx hy ↦ C.symm hf hf hx hy,
    fun _ _ _ hx hy hz ↦ C.trans hf hf hf hx hy hz⟩

/-- The test for equality between two arrays. -/
theorem meas (a : Algebra S B) (hf : f ∈ A) (hg : g ∈ A) : Binary S B (same E f g) :=
  binary_row a (C.test hf hg)

/-- The test for the value of a constant germ. -/
theorem scalar (a : Algebra S B) (hf : f ∈ A) : Binary S B (fixed P f) :=
  binary_row a (C.test_const hf)

end Classes

end Germ

end TopologyByExample.Forcing.CaptureSmall
