/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin022
public import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.SetTheory.Cardinal.Finsupp

/-!
# Prescribing continuum many values of a rational linear map

Given continuum many relations, each defined on a set of size
continuum, choose a fresh vector in each domain outside the span
of the previous ones. The resulting independent family can be
sent to the prescribed values by a linear map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs

open TopologicalSpace
open Cardinal hiding univ

open BernsteinRecursion

variable {X Y : Type} [AddCommGroup X] [Module ℚ X] [AddCommGroup Y] [Module ℚ Y]

private theorem independent (v : Index → X)
    (hv : ∀ a, v a ∉ Submodule.span ℚ (v '' Iio a)) : LinearIndependent ℚ v := by
  classical
  refine linearIndependent_iff.mpr fun l hl ↦ ?_
  by_contra hn
  have hs := Finset.ne_empty_iff_nonempty.mp (mt Finsupp.support_eq_empty.mp hn)
  let a := l.support.max' hs
  have ha : a ∈ l.support := Finset.max'_mem _ hs
  have he : l a • v a = - ∑ i ∈ l.support.erase a, l i • v i := by
    rw [eq_neg_iff_add_eq_zero,Finset.add_sum_erase _ (fun i ↦ l i • v i) ha]
    exact hl
  let M := Submodule.span ℚ (v '' Iio a)
  refine hv a ((M.smul_mem_iff (Finsupp.mem_support_iff.mp ha)).mp ?_)
  rw [he]
  refine M.neg_mem (M.sum_mem fun i hi ↦ M.smul_mem _ (Submodule.subset_span ?_))
  obtain ⟨hne,him⟩ := Finset.mem_erase.mp hi
  exact mem_image_of_mem _ ((Finset.le_max' _ _ him).lt_of_ne hne)

private theorem extend (v : Index → X) (hv : LinearIndependent ℚ v) (w : Index → Y) :
    ∃ f : X →ₗ[ℚ] Y, ∀ a, f (v a) = w a := by
  obtain ⟨g,hg⟩ := LinearMap.exists_leftInverse_of_injective _ (linearIndependent_iff_ker.mp hv)
  refine ⟨(Finsupp.linearCombination ℚ w).comp g,fun a ↦ ?_⟩
  have he : g (v a) = Finsupp.single a 1 := by
    simpa [LinearMap.comp_apply] using DFunLike.congr_fun hg (Finsupp.single a 1)
  simp [he]

private theorem small_span (a : Index) (v : Iio a → X) :
    #(Submodule.span ℚ (range v)) < 𝔠 := by
  let w : ℕ ⊕ Iio a → X := Sum.elim 0 v
  have hsub : Submodule.span ℚ (range v) ≤ Submodule.span ℚ (range w) :=
    Submodule.span_mono (by rintro _ ⟨i,rfl⟩; exact ⟨Sum.inr i,rfl⟩)
  refine (mk_le_mk_of_subset hsub).trans_lt ?_
  rw [← Finsupp.range_linearCombination]
  change #(range (Finsupp.linearCombination ℚ w)) < 𝔠
  refine mk_range_le.trans_lt ?_
  rw [mk_finsupp_lift_of_infinite,lift_id,lift_id,mk_sum,lift_id,lift_id,mk_nat]
  exact max_lt (add_lt_of_lt aleph0_lt_continuum.le aleph0_lt_continuum (cardinal_initial a))
    (mk_le_aleph0.trans_lt aleph0_lt_continuum)

theorem prescribe {T : Type} (ht : #T ≤ 𝔠) (R : T → X → Y → Prop)
    (hR : ∀ t, 𝔠 ≤ #{x | ∃ y, R t x y}) :
    ∃ f : X →ₗ[ℚ] Y, ∀ t, ∃ x, R t x (f x) := by
  classical
  cases isEmpty_or_nonempty T with
  | inl he => exact ⟨0,fun t ↦ isEmptyElim t⟩
  | inr he =>
    obtain ⟨e⟩ := (show #T ≤ #Index by rwa [cardinal_index])
    let next (a : Index) (old : ∀ b, b < a → X × Y) :
        ∃ p : X × Y, R (invFun e a) p.1 p.2 ∧
          p.1 ∉ Submodule.span ℚ (range fun b : Iio a ↦ (old b b.property).1) := by
      by_contra! h
      exact (small_span a (fun b ↦ (old b b.property).1)).not_ge
        ((hR (invFun e a)).trans (mk_le_mk_of_subset (by
          rintro x ⟨y,hy⟩
          exact h (x,y) hy)))
    let p : Index → X × Y :=
      wellFounded_lt.fix (C := fun _ ↦ X × Y) fun a old ↦ (next a old).choose
    let v (a) := (p a).1
    have hp (a : Index) : R (invFun e a) (v a) (p a).2 ∧
        v a ∉ Submodule.span ℚ (v '' Iio a) := by
      have h := (next a (fun b _ ↦ p b)).choose_spec
      have he : p a = (next a (fun b _ ↦ p b)).choose := by
        unfold p
        rw [WellFounded.fix_eq]
      rw [← he] at h
      simpa only [v,image_eq_range] using h
    obtain ⟨f,hf⟩ := extend v (independent v fun a ↦ (hp a).2) (fun a ↦ (p a).2)
    refine ⟨f,fun t ↦ ⟨v (e t),?_⟩⟩
    rw [hf]
    simpa only [leftInverse_invFun e.injective t] using (hp (e t)).1

end TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs
