/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UpperLabels
public import Mathlib.Topology.Homotopy.Contractible
import TopologyByExample.Theorems.SplitSupports
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Compact subsets of the upper label space

Retain infinitely many labels of each point of a compact set while reserving
two infinite sets of positions. Add identity labels on one of these sets
and then erase the retained labels. Each step is a homotopy by specialisation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.UpperLabels

open SpecializationContractions

variable {G : Type*} {K : Set (Total G)}

private theorem supports (hk : IsCompact K) :
    ∃ A B D : Set ℕ, (∀ x : K, (A ∩ x.val.support).Infinite) ∧ B.Infinite ∧ D.Infinite ∧
      Disjoint A B ∧ Disjoint A D ∧ Disjoint B D := by
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover principal open_principal fun x _ ↦
    mem_iUnion.mpr ⟨x, mem_principal x⟩
  obtain ⟨A, B, D, ha, hb, hd, hdisj⟩ :=
    split_supports (fun x : s ↦ x.val.support) (fun x ↦ x.val.labels)
  refine ⟨A, B, D, fun x ↦ ?_, hb, hd, hdisj⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hs x.property)
  exact (ha ⟨y, hy⟩).mono (inter_subset_inter_right _ (Restricts.support_subset hxy))

private theorem continuous_of_restricts (f : K → Total G)
    (h : ∀ x y : K, Restricts x.val y.val → Restricts (f x) (f y)) : Continuous f := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  refine ⟨Subtype.val ⁻¹' principal x.val, ?_,
    (open_principal _).preimage continuous_subtypeVal, mem_principal _⟩
  exact fun y hy ↦ (isOpen_iff.mp hu) _ hx (h x y hy)

variable [One G]

open Classical in
private noncomputable def patch (A B D : Set ℕ)
    (ha : ∀ x : K, (A ∩ x.val.support).Infinite) (hd : D.Infinite)
    (had : Disjoint A D) (hbd : Disjoint B D) : C(K, Total G) where
  toFun x := {
    val n := if n ∈ A then x.val.val n else if n ∈ B then some 1 else none
    blanks := by
      refine hd.mono fun n hn ↦ ?_
      simp [disjoint_right.mp had hn, disjoint_right.mp hbd hn]
    labels := by
      refine (ha x).mono fun n hn ↦ ?_
      simpa only [Total.support, mem_ofPred_eq, hn.1, ↓reduceIte] using hn.2 }
  continuous_toFun := by
    apply continuous_of_restricts
    intro x y h n a hn
    by_cases he : n ∈ A
    · simp only [he, ↓reduceIte] at hn ⊢
      exact h n a hn
    · simpa only [he, ↓reduceIte] using hn

/-- The inclusion of any compact subset into the upper label space is nullhomotopic. -/
theorem nullhomotopic (hk : IsCompact K) : (ContinuousMap.subtypeVal K).Nullhomotopic := by
  classical
  obtain ⟨A, B, D, ha, hb, hd, hab, had, hbd⟩ := supports hk
  let f := patch A ∅ D ha hd had (by simp)
  let g := patch A B D ha hd had hbd
  let z : Total G := {
    val n := if n ∈ B then some 1 else none
    blanks := hd.mono fun n hn ↦ by simp [disjoint_right.mp hbd hn]
    labels := hb.mono fun n hn ↦ by simp [hn] }
  have h₁ : (ContinuousMap.subtypeVal K).Homotopic f := by
    apply homotopic_of_specializes
    intro x
    refine specializes_iff.mpr fun n a h ↦ ?_
    by_cases hn : n ∈ A
    · simpa [f, patch, hn] using h
    · simp [f, patch, hn] at h
  have h₂ : g.Homotopic f := by
    apply homotopic_of_specializes
    intro x
    refine specializes_iff.mpr fun n a h ↦ ?_
    by_cases hn : n ∈ A
    · simpa [f, g, patch, hn] using h
    · simp [f, patch, hn] at h
  have h₃ : g.Homotopic (ContinuousMap.const K z) := by
    apply homotopic_of_specializes
    intro x
    refine specializes_iff.mpr fun n a h ↦ ?_
    by_cases hn : n ∈ B
    · simpa [z, g, patch, hn, disjoint_right.mp hab hn] using h
    · simp [z, hn] at h
  exact ⟨z, (h₁.trans h₂.symm).trans h₃⟩

end TopologyByExample.UpperLabels
