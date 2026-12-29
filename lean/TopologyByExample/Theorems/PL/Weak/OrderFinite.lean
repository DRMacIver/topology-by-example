/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Weak.Order
public import TopologyByExample.Theorems.PL.Weak.Finite
public import TopologyByExample.Theorems.PL.Realization.OrderEmbedding
public import TopologyByExample.Theorems.OrderRealizationCW

/-!
# Finite suborders of the weak order complex

On a finite poset the barycentric models with the weak and product
topologies agree. A finite suborder is therefore a closed piece of
any larger weak order complex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.PL.OrderSpace

variable {P Q : Type*} [PartialOrder P] [Fintype P] [PartialOrder Q]

/-- On a finite order take the same barycentric coordinates in the product topology. -/
def toFinite (x : OrderSpace P) : McCord.Realization P :=
  ⟨x.weight, x.nonneg, x.sum_of_subset (Finset.subset_univ _), fun _ _ ↦ comparable x⟩

theorem bijective_toFinite : Bijective (toFinite (P := P)) := by
  classical
  refine ⟨fun x y h ↦ WeakRealization.ext fun i ↦ congrArg (fun z ↦ z.weight i) h, fun x ↦ ?_⟩
  let s := Finset.univ.filter fun i ↦ 0 < x.weight i
  have hs (i : P) : i ∈ s ↔ 0 < x.weight i := by simp [s]
  obtain ⟨i, hi⟩ := x.exists_pos_weight
  have hm : s ∈ orderComplex P := mem_orderComplex.mpr
    ⟨⟨i, (hs i).mpr hi⟩, fun j hj k hk ↦ x.weight_comparable ((hs j).mp hj) ((hs k).mp hk)⟩
  have hz (i : P) (h : i ∉ s) : x.weight i = 0 :=
    (le_of_not_gt (mt (hs i).mpr h)).antisymm (x.weight_nonneg i)
  refine ⟨⟨x.weight, x.weight_nonneg, s, hm, fun i h ↦ by_contra fun hn ↦ h (hz i hn), ?_⟩,
    rfl⟩
  exact (Finset.sum_subset (Finset.subset_univ s) (fun i _ ↦ hz i)).trans x.sum_weight

/-- Agreement of the weak and product models on a finite order. -/
def finiteHomeomorph (P : Type*) [PartialOrder P] [Fintype P] :
    OrderSpace P ≃ₜ McCord.Realization P := by
  have : T2Space (McCord.Realization P) := McCord.Realization.t2Space
  exact Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective _ bijective_toFinite)
    (Continuous.subtype_mk (continuous_pi fun i ↦ WeakRealization.continuous_weight _ i) _)

@[simp] theorem finiteHomeomorph_weight (P : Type*) [PartialOrder P] [Fintype P]
    (x : OrderSpace P) (p : P) : ((finiteHomeomorph P) x).weight p = x.weight p := rfl

@[simp] theorem finiteHomeomorph_symm_weight (x : McCord.Realization P) (i : P) :
    ((finiteHomeomorph P).symm x).weight i = x.weight i := by
  rw [← finiteHomeomorph_weight, Homeomorph.apply_symm_apply]

end TopologyByExample.PL.OrderSpace
