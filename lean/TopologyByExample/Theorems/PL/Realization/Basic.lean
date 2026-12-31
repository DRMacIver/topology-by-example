/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Realization.Cone
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Topology.Algebra.Ring.Real
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Finite simplicial realizations

A point is a system of nonnegative weights with total mass one, supported
in a face. Its support is the smallest such face. Passing to a subcomplex
amounts to retaining the points whose support is in that subcomplex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Set Topology

variable {V : Type*} [Fintype V] {K L M : PreAbstractSimplicialComplex V} {v : V}

/-- Barycentric coordinates in the finite complex, with the subspace topology. -/
abbrev Realization (K : PreAbstractSimplicialComplex V) :=
  {w : V → ℝ // (∀ i, 0 ≤ w i) ∧ (∑ i, w i) = 1 ∧ ∃ s ∈ K, ∀ i, 0 < w i → i ∈ s}

namespace Realization

/-- The vertices carrying positive weight. -/
def support (x : Realization K) : Finset V := Finset.univ.filter fun i ↦ 0 < x.val i

@[simp] theorem mem_support (x : Realization K) (i : V) :
    i ∈ support x ↔ 0 < x.val i :=
  Finset.mem_filter.trans (and_iff_right (Finset.mem_univ _))

theorem nonneg (x : Realization K) (i : V) : 0 ≤ x.val i := x.property.1 i

theorem sum_eq_one (x : Realization K) : ∑ i, x.val i = 1 := x.property.2.1

theorem le_one (x : Realization K) (i : V) : x.val i ≤ 1 :=
  (Finset.single_le_sum (f := x.val) (fun j _ ↦ x.nonneg j) (Finset.mem_univ i)).trans_eq
    x.sum_eq_one

theorem notMem_support_iff (x : Realization K) (i : V) :
    i ∉ support x ↔ x.val i = 0 := by
  rw [mem_support, not_lt]
  exact ⟨fun h ↦ le_antisymm h (x.nonneg _), fun h ↦ h.le⟩

theorem support_nonempty (x : Realization K) : (support x).Nonempty := by
  by_contra h
  have he (i : V) : x.val i = 0 :=
    (x.notMem_support_iff i).mp (fun hi ↦ h ⟨i, hi⟩)
  exact zero_ne_one (α := ℝ) (by simpa only [he, Finset.sum_const_zero] using x.sum_eq_one)

/-- The support itself is a face. -/
theorem support_mem (x : Realization K) : support x ∈ K := by
  obtain ⟨s, hs, h⟩ := x.property.2.2
  exact face_of_subset hs (fun i hi ↦ h i ((mem_support x i).mp hi)) x.support_nonempty

theorem continuous_coord (K : PreAbstractSimplicialComplex V) (i : V) :
    Continuous fun x : Realization K ↦ x.val i :=
  (continuous_apply i).comp continuous_subtypeVal

theorem coord_eq_zero (x : Realization K) (h : {v} ∉ K) : x.val v = 0 :=
  (x.notMem_support_iff _).mp fun hv ↦
    h (face_of_subset x.support_mem (Finset.singleton_subset_iff.mpr hv)
      (Finset.singleton_nonempty _))

end Realization

/-- The inclusion from a subcomplex preserves all coordinates. -/
def incl (h : K ≤ L) (x : Realization K) : Realization L :=
  ⟨x.val, x.property.1, x.sum_eq_one, x.support, h x.support_mem,
    fun i hi ↦ (x.mem_support i).mpr hi⟩

@[simp] theorem incl_val (h : K ≤ L) (x : Realization K) : (incl h x).val = x.val := rfl

@[simp] theorem support_incl (h : K ≤ L) (x : Realization K) :
    (incl h x).support = x.support := rfl

theorem continuous_incl (h : K ≤ L) : Continuous (incl h) :=
  Continuous.subtype_mk continuous_subtypeVal _

theorem incl_injective (h : K ≤ L) : Function.Injective (incl h) :=
  fun _ _ he ↦ Subtype.ext (congrArg (fun z : Realization L ↦ z.val) he)

@[simp] theorem incl_incl (h : K ≤ L) (h' : L ≤ M) (x : Realization K) :
    incl h' (incl h x) = incl (h.trans h') x := rfl

/-- The inclusion has image exactly the points supported in the subcomplex. -/
theorem mem_range_incl (h : K ≤ L) (x : Realization L) :
    x ∈ range (incl h) ↔ x.support ∈ K := by
  constructor
  · rintro ⟨y, rfl⟩
    exact y.support_mem
  · intro hx
    exact ⟨⟨x.val, x.property.1, x.sum_eq_one, x.support, hx,
      fun i hi ↦ (x.mem_support i).mpr hi⟩, rfl⟩

theorem mem_range_incl_deletion (x : Realization K) :
    x ∈ range (incl (deletion_le K v)) ↔ x.val v = 0 := by
  rw [mem_range_incl, mem_deletion, and_iff_right x.support_mem, x.notMem_support_iff]

theorem deletion_coord_zero (x : Realization (deletion K v)) : x.val v = 0 :=
  (x.notMem_support_iff _).mp x.support_mem.2

/-- Under the coordinate embedding each closed simplex is a closed set.
There are only finitely many such simplices, so the realization is compact. -/
instance (K : PreAbstractSimplicialComplex V) : CompactSpace (Realization K) := by
  classical
  let S : Set (V → ℝ) := {w | (∀ i, 0 ≤ w i) ∧ (∑ i, w i) = 1 ∧
    ∃ s ∈ K, ∀ i, 0 < w i → i ∈ s}
  have h₁ : IsClosed {w : V → ℝ | ∀ i, 0 ≤ w i} := by
    rw [show {w : V → ℝ | ∀ i, 0 ≤ w i} = ⋂ i, {w | 0 ≤ w i} by
      ext; simp only [mem_ofPred_eq, mem_iInter]]
    exact isClosed_iInter fun i ↦ isClosed_le continuous_const (continuous_apply i)
  have h₂ : IsClosed {w : V → ℝ | (∑ i, w i) = 1} :=
    isClosed_eq (continuous_finsetSum _ fun i _ ↦ continuous_apply i) continuous_const
  have h₃ : IsClosed {w : V → ℝ | ∃ s ∈ K, ∀ i, 0 < w i → i ∈ s} := by
    rw [show {w : V → ℝ | ∃ s ∈ K, ∀ i, 0 < w i → i ∈ s} =
        ⋃ s ∈ K.faces, ⋂ i, {w | 0 < w i → i ∈ s} by
      ext; simp only [mem_ofPred_eq, mem_iUnion, mem_iInter, exists_prop]; rfl]
    refine K.faces.toFinite.isClosed_biUnion fun s _ ↦ isClosed_iInter fun i ↦ ?_
    by_cases h : i ∈ s
    · simp only [h, implies_true, ofPred_true, isClosed_univ]
    · simp only [h, imp_false, not_lt]
      exact isClosed_le (continuous_apply i) continuous_const
  have hc : IsClosed S := h₁.inter (h₂.inter h₃)
  suffices h : IsCompact S from isCompact_iff_compactSpace.mp h
  exact (isCompact_Icc (a := (0 : V → ℝ)) (b := (1 : V → ℝ))).of_isClosed_subset hc
    fun w hw ↦ ⟨hw.1, (show Realization K from ⟨w, hw⟩).le_one⟩

end TopologyByExample.PL
