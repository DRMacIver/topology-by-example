/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ContinuaAndDimension
import TopologyByExample.OpenProblems.Resolved.HereditaryProductsFamily
import TopologyByExample.OpenProblems.Resolved.HereditaryProductsSelection
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Tactic

/-!
# A union exceeding the product dimension by at least two

We follow van Mill and Pol, *An example concerning the Menger-Urysohn formula*,
Proc. Amer. Math. Soc. 138 (2010), 3749–3752, Example 1.1, using three grids to
select the two subspaces. Only the dimension inequalities are needed here.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.UnionProduct

/-- A separable metrizable union of dimension at least three whose two nonempty
parts have product of dimension at most one. -/
theorem op3600 : ContinuaAndDimension.SeparableMetricUnionDimGtProductPlusOne := by
  obtain ⟨K, hk, h0, hdim⟩ := family
  obtain ⟨D, hd, hd'⟩ := exists_countable_dense ℝ
  obtain ⟨E, heD, he, he'⟩ := (hd.dense_compl ℝ).exists_countable_dense_subset
  obtain ⟨F, hfDE, hf, hf'⟩ := ((hd.union he).dense_compl ℝ).exists_countable_dense_subset
  have hde : Disjoint D E := disjoint_left.2 fun _ hx hy ↦ heD hy hx
  have hdf : Disjoint D F := disjoint_left.2 fun _ hx hy ↦ hfDE hy (Or.inl hx)
  have hef : Disjoint E F := disjoint_left.2 fun _ hx hy ↦ hfDE hy (Or.inr hx)
  let A := leftPart K D
  let B := rightPart K D E F
  let X := A ∪ B
  have hx : ¬ CoveringDimLe 2 X :=
    hdim X (fun _ ↦ hits hk hd he hf he' hde hdf hef) (union_subset
      (fun _ h ↦ h.1) (fun _ h ↦ h.1))
  obtain ⟨d, hD, hd0, hd1⟩ := hd'.exists_between (zero_lt_one : (0 : ℝ) < 1)
  obtain ⟨e, hE, he0, he1⟩ := he'.exists_between (zero_lt_one : (0 : ℝ) < 1)
  let a : unitInterval := ⟨d, hd0.le, hd1.le⟩
  let b : unitInterval := ⟨e, he0.le, he1.le⟩
  let c : Code := fun _ ↦ false
  have ha : (c, fun _ ↦ b) ∈ A :=
    ⟨h0 _, Or.inl fun ⟨_, h⟩ ↦ disjoint_left.1 hde h hE⟩
  let z : Point := (c, fun i ↦ if i = 0 then a else b)
  have hb : z ∈ B := by
    refine ⟨h0 _, ⟨0, hD⟩, (1, ⟨e, hE⟩), rfl, Or.inl ?_⟩
    rintro ⟨i, hi⟩
    change ((if i = 0 then a else b : unitInterval) : ℝ) ∈ F at hi
    split at hi
    · exact disjoint_left.1 hdf hD hi
    · exact disjoint_left.1 hef hE hi
  let L : Set X := Subtype.val ⁻¹' A
  let R : Set X := Subtype.val ⁻¹' B
  refine ⟨X, inferInstance, inferInstance, inferInstance, L, R, 1,
    eq_univ_of_forall (fun x ↦ x.property), ⟨⟨_, Or.inl ha⟩, ha⟩, ⟨⟨_, Or.inr hb⟩, hb⟩,
    DimBasic.coveringDimLe_iff.2 ?_, hx⟩
  exact selection_product hd' he he' hf' hde hdf hef
    (IsInducing.subtypeVal.comp IsInducing.subtypeVal)
    (IsInducing.subtypeVal.comp IsInducing.subtypeVal) (S := K)
    (fun x ↦ x.property) (fun x ↦ x.property)

end TopologyByExample.OpenProblems.Resolved.UnionProduct
