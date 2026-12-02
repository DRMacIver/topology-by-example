/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SorgenfreyLine
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Uniform boxes in finite Sorgenfrey powers

Finite products have a neighbourhood basis of lower-limit boxes with one common
positive reciprocal-integer width. Replacing one coordinate by the ordinary
real line gives the mixed products used in the perfectness induction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.SorgenfreyPower

variable {ι : Type*}

/-- A lower-limit box with common width in every coordinate. -/
def box (r : ℝₗ) (x : ι → ℝₗ) : Set (ι → ℝₗ) :=
  {y | ∀ i, x i ≤ y i ∧ y i < x i + r}

/-- Finite lower-limit boxes are open. -/
theorem isOpen_box [Finite ι] (r : ℝₗ) (x : ι → ℝₗ) : IsOpen (box r x) := by
  have he : box r x = ⋂ i, (fun y : ι → ℝₗ ↦ y i) ⁻¹' Ico (x i) (x i + r) := by
    ext y
    simp [box]
  rw [he]
  exact isOpen_iInter_of_finite fun i ↦
    (SorgenfreyLine.isOpen_Ico _ _).preimage (continuous_apply i)

/-- A positive-width box is a neighbourhood of its lower corner. -/
theorem box_mem_nhds [Finite ι] {r : ℝₗ} (hr : 0 < r) (x : ι → ℝₗ) : box r x ∈ 𝓝 x :=
  (isOpen_box r x).mem_nhds fun _ ↦ ⟨le_rfl, lt_add_of_pos_right _ hr⟩

/-- Reciprocal-integer boxes refine every open neighbourhood. -/
theorem exists_box_subset {U : Set (ι → ℝₗ)} (hU : IsOpen U) {x : ι → ℝₗ}
    (hx : x ∈ U) : ∃ n : ℕ+, box ((n : ℝₗ)⁻¹) x ⊆ U := by
  classical
  obtain ⟨J, A, hA, hsub⟩ := isOpen_pi_iff.1 hU x hx
  have hex (i : ι) : ∃ n : ℕ+, i ∈ J → Ico (x i) (x i + (n : ℝₗ)⁻¹) ⊆ A i := by
    by_cases hi : i ∈ J
    · obtain ⟨n, _, hn⟩ := (SorgenfreyLine.nhds_basis_Ico_inv_pnat (x i)).mem_iff.1
        ((hA i hi).1.mem_nhds (hA i hi).2)
      exact ⟨n, fun _ ↦ hn⟩
    · exact ⟨1, fun h ↦ False.elim (hi h)⟩
  choose a ha using hex
  let n : ℕ+ := ⟨J.sup (fun i ↦ (a i : ℕ)) + 1, by omega⟩
  refine ⟨n, fun y hy ↦ hsub ?_⟩
  intro i hi
  apply ha i hi
  refine ⟨(hy i).1, (hy i).2.trans_le ?_⟩
  apply add_le_add le_rfl
  apply inv_anti₀ (Nat.cast_pos.2 (a i).pos)
  apply Nat.cast_le.2
  exact (Finset.le_sup (f := fun i ↦ (a i : ℕ)) hi).trans (Nat.le_succ _)

/-- The mixed product with coordinate `i` given its ordinary real topology. -/
abbrev Mixed (i : ι) := ({j : ι // j ≠ i} → ℝₗ) × ℝ

/-- The coordinate-replacement bijection, continuous from the lower-limit product. -/
def mixedEquiv (i : ι) : (ι → ℝₗ) ≃ Mixed i := by
  classical
  exact
    { toFun := fun x ↦ (fun j ↦ x j, SorgenfreyLine.toReal (x i))
      invFun := fun z j ↦ if h : j = i then SorgenfreyLine.toReal.symm z.2 else z.1 ⟨j, h⟩
      left_inv := fun x ↦ by funext j; by_cases h : j = i <;> simp [h]
      right_inv := fun z ↦ by
        apply Prod.ext
        · funext j
          simp [j.property]
        · simp }

/-- The formula for the forward mixed-coordinate map. -/
@[simp] theorem mixedEquiv_apply (i : ι) (x : ι → ℝₗ) :
    mixedEquiv i x = (fun j : {j : ι // j ≠ i} ↦ x j, SorgenfreyLine.toReal (x i)) := rfl

/-- The mixed-coordinate map is continuous. -/
theorem continuous_mixedEquiv (i : ι) : Continuous (mixedEquiv i) :=
  (continuous_pi fun j ↦ continuous_apply j.val).prodMk
    (SorgenfreyLine.continuous_toReal.comp (continuous_apply i))

/-- The part of a set that is interior after replacing coordinate `i` by the real topology. -/
def mixedInterior (U : Set (ι → ℝₗ)) (i : ι) : Set (ι → ℝₗ) :=
  mixedEquiv i ⁻¹' interior (mixedEquiv i '' U)

/-- A mixed-topology interior is contained in the original set. -/
theorem mixedInterior_subset (U : Set (ι → ℝₗ)) (i : ι) : mixedInterior U i ⊆ U := by
  intro x hx
  obtain ⟨y, hy, he⟩ := interior_subset hx
  exact (mixedEquiv i).injective he ▸ hy

end TopologyByExample.SorgenfreyPower
