/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Algebra.BigOperators.Finsupp.Basic

/-!
# A homogeneous extension preserving pseudoradiality

Take the final topology for all translates of the map sending a point to
its basis vector in the free abelian group on the underlying set. The
sum of the coefficients on an open set detects this open set on the
original copy. Translations are homeomorphisms. No joint continuity of
addition is required.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function

namespace TopologyByExample.CubeBeta

open RadialMore

/-- The free abelian group as a space with a translation-invariant topology. -/
@[ext] structure Hull (X : Type*) where
  /-- The finitely supported coefficient vector. -/
  val : X →₀ ℤ

namespace Hull

variable {X : Type*}

/-- A translate of the original space. -/
def chart (a : X →₀ ℤ) (x : X) : Hull X := ⟨a + Finsupp.single x 1⟩

variable [TopologicalSpace X]

instance : TopologicalSpace (Hull X) where
  IsOpen U := ∀ a, IsOpen (chart a ⁻¹' U)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ h k a := (h a).inter (k a)
  isOpen_sUnion F h a := by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun u hu ↦ h u hu a

theorem continuous_chart (a : X →₀ ℤ) : Continuous (chart a) :=
  continuous_def.mpr fun _ h ↦ h a

theorem continuous_shift (a : X →₀ ℤ) :
    Continuous (fun x : Hull X ↦ (⟨a + x.val⟩ : Hull X)) := by
  refine continuous_def.mpr fun U hu b ↦ ?_
  change IsOpen {x | (⟨a + (b + Finsupp.single x 1)⟩ : Hull X) ∈ U}
  simp_rw [← add_assoc]
  exact hu (a + b)

/-- Translation by a fixed coefficient vector. -/
def shift (a : X →₀ ℤ) : Hull X ≃ₜ Hull X where
  toFun x := ⟨a + x.val⟩
  invFun x := ⟨-a + x.val⟩
  left_inv x := Hull.ext (neg_add_cancel_left a x.val)
  right_inv x := Hull.ext (add_neg_cancel_left a x.val)
  continuous_toFun := continuous_shift a
  continuous_invFun := continuous_shift (-a)

theorem homogeneous : HomogeneousSpace (Hull X) :=
  ⟨fun x y ↦ ⟨shift (y.val - x.val), Hull.ext (sub_add_cancel y.val x.val)⟩⟩

open Classical in
private def weight (U : Set X) (v : X →₀ ℤ) : ℤ :=
  v.sum fun x n ↦ if x ∈ U then n else 0

open Classical in
omit [TopologicalSpace X] in
private theorem weight_chart (U : Set X) (a : X →₀ ℤ) (x : X) :
    weight U (chart a x).val = weight U a + if x ∈ U then 1 else 0 := by
  unfold weight chart
  rw [Finsupp.sum_add_index' (fun _ ↦ by simp) (fun _ _ _ ↦ by split <;> simp),
    Finsupp.sum_single_index (by simp)]

theorem embedding : IsEmbedding (chart (X := X) 0) := by
  classical
  refine ⟨⟨TopologicalSpace.ext (funext fun U ↦ propext ⟨fun hu ↦ ?_, ?_⟩)⟩, ?_⟩
  · refine ⟨{v | 0 < weight U v.val}, fun a ↦ ?_, ?_⟩
    · by_cases h : 0 < weight U a
      · have he : (chart a) ⁻¹' {v | 0 < weight U v.val} = univ := by
          ext x
          simp only [mem_preimage, mem_ofPred_eq, weight_chart, mem_univ, iff_true]
          split <;> omega
        rw [he]
        exact isOpen_univ
      by_cases hn : weight U a = 0
      · convert hu using 1
        ext x
        by_cases hx : x ∈ U <;> simp [weight_chart, hn, hx]
      have he : (chart a) ⁻¹' {v | 0 < weight U v.val} = ∅ := by
        ext x
        simp only [mem_preimage, mem_ofPred_eq, weight_chart, notMem_empty, iff_false]
        split <;> omega
      rw [he]
      exact isOpen_empty
    ext x
    simp only [mem_preimage, mem_ofPred_eq, weight_chart]
    by_cases hx : x ∈ U <;> simp [weight, hx]
  · rintro ⟨V, hV, rfl⟩
    exact hV 0
  intro x y h
  exact Finsupp.single_left_injective (one_ne_zero : (1 : ℤ) ≠ 0)
    (add_left_cancel (congrArg val h))

theorem pseudo (h : Pseudo X) : Pseudo (Hull X) := by
  refine ⟨fun A ha ↦ isOpen_compl_iff.mp fun a ↦ ?_⟩
  exact (h.out _ (ha.preimage (continuous_chart a))).isOpen_compl

end Hull

end TopologyByExample.CubeBeta
