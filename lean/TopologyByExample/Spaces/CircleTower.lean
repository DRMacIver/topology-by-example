/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CircleRotations
public import TopologyByExample.Spaces.CWManifoldBase
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A homogeneous two-sided tower of circles

Open sets have open traces on the circles, and membership propagates to
all square roots on the preceding circle. Coherent rotations together with
translation along the tower act transitively.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.CircleTower

/-- Points of the tower, without any choice of a starting circle. -/
structure Space where
  /-- The index of the circle. -/
  index : ℤ
  /-- A point of that circle. -/
  point : Circle

instance : TopologicalSpace Space where
  IsOpen U := (∀ i, IsOpen (Space.mk i ⁻¹' U)) ∧
    ∀ i x, Space.mk (i + 1) (x ^ 2) ∈ U → Space.mk i x ∈ U
  isOpen_univ := by simp
  isOpen_inter _ _ hu hv := ⟨fun i ↦ (hu.1 i).inter (hv.1 i),
    fun i x h ↦ ⟨hu.2 i x h.1, hv.2 i x h.2⟩⟩
  isOpen_sUnion _ hs := by
    constructor
    · intro i
      rw [preimage_sUnion]
      exact isOpen_biUnion fun u hu ↦ (hs u hu).1 i
    · rintro i x ⟨u, hu, h⟩
      exact ⟨u, hu, (hs u hu).2 i x h⟩

/-- Inclusion of a level. -/
def level (i : ℤ) : C(Circle, Space) :=
  ⟨Space.mk i, continuous_def.mpr fun _ h ↦ h.1 i⟩

private def shift (k : ℤ) (f : ℤ → Circle) (z : Space) : Space :=
  ⟨z.index + k, f z.index * z.point⟩

private theorem continuous_shift (k : ℤ) (f : ℤ → Circle)
    (hf : ∀ i, f (i + 1) = f i ^ 2) : Continuous (shift k f) := by
  refine continuous_def.mpr fun U h ↦ ⟨fun i ↦ ?_, fun i x hx ↦ ?_⟩
  · exact (h.1 (i + k)).preimage (show Continuous (fun x : Circle ↦ f i * x) by fun_prop)
  · apply h.2 (i + k) (f i * x)
    change Space.mk (i + 1 + k) (f (i + 1) * x ^ 2) ∈ U at hx
    rwa [add_right_comm i, hf, ← mul_pow] at hx

/-- Translations with coherent rotations. -/
private def move (k : ℤ) (f : ℤ → Circle) (hf : ∀ i, f (i + 1) = f i ^ 2) : Space ≃ₜ Space where
  toFun := shift k f
  invFun := shift (-k) (fun i ↦ (f (i - k))⁻¹)
  left_inv := by rintro ⟨i, x⟩; simp [shift]
  right_inv := by rintro ⟨i, x⟩; simp [shift, sub_eq_add_neg]
  continuous_toFun := continuous_shift k f hf
  continuous_invFun := continuous_shift _ _ fun i ↦ by rw [add_sub_right_comm, hf, inv_pow]

/-- Any point can be moved to any other. -/
theorem homogeneous : HomogeneousSpace Space := by
  constructor
  rintro ⟨i, x⟩ ⟨j, y⟩
  obtain ⟨f, h, hf⟩ := rotations i x y
  refine ⟨move (j - i) f hf, ?_⟩
  change Space.mk (i + (j - i)) (f i * x) = _
  rw [h, show i + (j - i) = j by omega]

end TopologyByExample.CircleTower
