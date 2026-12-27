/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Basic

/-!
# Reflexivity from a pairing

A continuous bilinear pairing giving all the continuous linear functionals on each
side makes both spaces reflexive. Reflexivity passes to the dual, to linearly
isomorphic spaces, and to products.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function NormedSpace ContinuousLinearMap

namespace TopologyByExample.Banach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- If the two maps associated to a pairing are onto the respective dual spaces,
the paired spaces are reflexive. Interchange the variables to get the other conclusion. -/
theorem isReflexive_of_pairing (B : E →L[ℝ] F →L[ℝ] ℝ) (h : Surjective B)
    (h' : Surjective B.flip) : IsReflexive E := by
  intro Φ
  obtain ⟨x, hx⟩ := h (Φ.comp B.flip)
  refine ⟨x, ContinuousLinearMap.ext fun f ↦ ?_⟩
  obtain ⟨y, rfl⟩ := h' f
  exact DFunLike.congr_fun hx y

/-- The continuous dual of a reflexive space is reflexive. -/
theorem IsReflexive.strongDual (h : IsReflexive E) : IsReflexive (StrongDual ℝ E) :=
  isReflexive_of_pairing (inclusionInDoubleDual ℝ E).flip (fun f ↦ ⟨f, rfl⟩) h

/-- Reflexivity is invariant under continuous linear equivalence. -/
theorem IsReflexive.of_equiv (h : IsReflexive E) (e : E ≃L[ℝ] F) : IsReflexive F := by
  intro Φ
  let B := (compL ℝ F E ℝ).flip e.symm.toContinuousLinearMap
  obtain ⟨x, hx⟩ := h (Φ.comp B)
  refine ⟨e x, ContinuousLinearMap.ext fun f ↦ ?_⟩
  have he : B (f.comp e.toContinuousLinearMap) = f := by
    ext y
    exact congrArg f (e.apply_symm_apply y)
  exact (DFunLike.congr_fun hx (f.comp e.toContinuousLinearMap)).trans (congrArg Φ he)

/-- A product of two reflexive spaces is reflexive with the maximum norm. -/
theorem IsReflexive.prod (h : IsReflexive E) (h' : IsReflexive F) :
    IsReflexive (E × F) := by
  intro Φ
  let L := (compL ℝ (E × F) E ℝ).flip (fst ℝ E F)
  let R := (compL ℝ (E × F) F ℝ).flip (snd ℝ E F)
  obtain ⟨x, hx⟩ := h (Φ.comp L)
  obtain ⟨y, hy⟩ := h' (Φ.comp R)
  refine ⟨(x, y), ContinuousLinearMap.ext fun f ↦ ?_⟩
  let l := f.comp (inl ℝ E F)
  let r := f.comp (inr ℝ E F)
  have he : L l + R r = f := by
    refine ContinuousLinearMap.ext fun z ↦ ?_
    change f (z.1, 0) + f (0, z.2) = f z
    rw [← map_add, Prod.mk_add_mk, add_zero, zero_add]
  calc
    f (x, y) = (L l + R r) (x, y) := by rw [he]
    _ = Φ (L l) + Φ (R r) :=
      congrArg₂ (· + ·) (DFunLike.congr_fun hx l) (DFunLike.congr_fun hy r)
    _ = Φ f := by rw [← map_add, he]

/-- Finite products of reflexive spaces are reflexive, also for a dependent family. -/
theorem isReflexive_pi {ι : Type*} [Fintype ι] {X : ι → Type*}
    [∀ i, NormedAddCommGroup (X i)] [∀ i, NormedSpace ℝ (X i)]
    (h : ∀ i, IsReflexive (X i)) : IsReflexive (∀ i, X i) := by
  classical
  intro Φ
  let L (i : ι) := (compL ℝ (∀ j, X j) (X i) ℝ).flip (proj i)
  choose x hx using fun i ↦ h i (Φ.comp (L i))
  refine ⟨x, ContinuousLinearMap.ext fun f ↦ ?_⟩
  let f' (i : ι) := f.comp (single ℝ X i)
  have he : ∑ i, L i (f' i) = f := by
    refine ContinuousLinearMap.ext fun y ↦ ?_
    rw [sum_apply]
    exact sum_comp_single ℝ X f y
  calc
    f x = ∑ i, f' i (x i) := (sum_comp_single ℝ X f x).symm
    _ = ∑ i, Φ (L i (f' i)) := Finset.sum_congr rfl fun i _ ↦ DFunLike.congr_fun (hx i) (f' i)
    _ = Φ f := by rw [← map_sum, he]

end TopologyByExample.Banach
