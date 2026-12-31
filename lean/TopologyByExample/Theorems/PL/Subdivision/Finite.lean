/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Subdivision.Weights
public import TopologyByExample.Theorems.PL.Weak.Finite
public import TopologyByExample.Theorems.PL.Weak.OrderFinite
public import TopologyByExample.Theorems.PL.Realization.Subdivision

/-!
# Barycentric interpolation on finite restrictions

Identify both weak spaces on finite label sets with their ordinary coordinate models.
The finite subdivision homeomorphism has the desired weight formula, since extending
the sum over the support to a sum over the entire face order adds only zeros.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Set Function

namespace Subdivision

variable {V : Type*} (K : PreAbstractSimplicialComplex V)

/-- Subdivision of a finite complex, expressed in the weak models on both sides. -/
def finiteEquiv [Fintype V] [Fintype K.faces] : OrderSpace K.faces ≃ₜ WeakRealization K :=
  (OrderSpace.finiteHomeomorph K.faces).trans
    ((subdivisionHomeomorph K).trans (WeakRealization.finiteHomeomorph K).symm)

theorem finiteEquiv_weight [Fintype V] [Fintype K.faces] (x : OrderSpace K.faces) (i : V) :
    (finiteEquiv K x).weight i = weight x i := by
  rw [← WeakRealization.finiteHomeomorph_val, finiteEquiv, Homeomorph.trans_apply,
    Homeomorph.trans_apply, Homeomorph.apply_symm_apply, subdivisionHomeomorph_apply,
    barycentric_val, weight]
  rw [← Finset.sum_subset (Finset.subset_univ x.support) (f := fun p ↦
    ((OrderSpace.finiteHomeomorph K.faces) x).weight p * (barycentre p).val i) ?_]
  · exact Finset.sum_congr rfl fun _ _ ↦ rfl
  · intro p _ hp
    rw [OrderSpace.finiteHomeomorph_weight,
      not_not.mp (mt WeakRealization.mem_support.mpr hp), zero_mul]

open Classical in
/-- The subdivision homeomorphism of the full subcomplex on a finite set of labels. -/
def partEquiv (s : Finset V) : OrderSpace (part K s).faces ≃ₜ WeakRealization (part K s) :=
  finiteEquiv (part K s)

theorem partEquiv_weight (s : Finset V) (x : OrderSpace (part K s).faces) (i : s) :
    (partEquiv K s x).weight i = weight x i := by
  classical
  exact finiteEquiv_weight _ _ _

/-- The point in the ambient realization given by subdivision of a finite restriction
has the same weights as interpolation of the ambient flag. -/
theorem partMap_partEquiv_weight (s : Finset V) (x : OrderSpace (part K s).faces) (i : V) :
    (partMap K s (partEquiv K s x)).weight i = weight (flagMap K s x) i := by
  let e := labelInclusion s
  have h : ∀ t ∈ part K s, t.map e ∈ K := fun _ ht ↦ ht
  by_cases hi : i ∈ range e
  · obtain ⟨j, rfl⟩ := hi
    exact (WeakRealization.map_weight e h _ j).trans
      ((partEquiv_weight K s x j).trans (weight_map e h x j).symm)
  exact (WeakRealization.map_weight_off e h _ hi).trans (weight_map_off e h x hi).symm

/-- Every weighted flag gives a point of the original realization. -/
theorem exists_interpolation (x : OrderSpace K.faces) :
    ∃ y : WeakRealization K, ∀ i, y.weight i = weight x i := by
  obtain ⟨z, hz⟩ := mem_range_flagMap_labels K x
  refine ⟨partMap K _ (partEquiv K _ z), fun i ↦ ?_⟩
  rw [partMap_partEquiv_weight, hz]

end Subdivision

end TopologyByExample.PL
