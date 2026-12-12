/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0752.Matching
public import TopologyByExample.OpenProblems.Solutions.TbeOp0752.Matrix
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Ordinal.Basic

/-!
# Selecting disjoint pairs for a family of tests

Enumerate real matrices with continuum many repetitions of each. At any stage fewer than
continuum many vertices have been used, so an edge in a prescribed matching of size continuum
can still be chosen. No regularity of the continuum is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0752

open Set Function Cardinal
open scoped Cardinal

/-- One stage for every matrix together with a repetition index. -/
abbrev Stage := (𝔠 : Cardinal.{0}).ord.ToType

/-- An enumeration with continuum many repetitions. -/
def tests : Stage ≃ (ℕ → ℕ → ℝ) × (ℕ → Bool) := by
  apply Classical.choice
  apply Cardinal.eq.mp
  unfold Stage
  simp only [mk_ord_toType, mk_prod, mk_arrow, mk_real, mk_nat, mk_bool, lift_id,
    continuum_power_aleph0, two_power_aleph0, continuum_mul_self]

/-- The stages testing a fixed matrix are uncountable. -/
theorem uncountable_tests (M : ℕ → ℕ → ℝ) : ¬ {i : Stage | (tests i).1 = M}.Countable := by
  intro h
  have sub : range (fun b : ℕ → Bool ↦ tests.symm (M, b)) ⊆ {i : Stage | (tests i).1 = M} := by
    rintro _ ⟨b, rfl⟩
    simp
  have h' := (h.mono sub).to_subtype
  have hr := mk_le_aleph0_iff.mpr h'
  rw [mk_range_eq (f := fun b : ℕ → Bool ↦ tests.symm (M, b)) (by
    intro x y h
    simpa using tests.symm.injective h), mk_arrow, mk_bool, mk_nat, lift_id, lift_id,
    two_power_aleph0] at hr
  exact aleph0_lt_continuum.not_ge hr

private theorem fresh {X : Type} {s : Set X} (hs : #s < 𝔠)
    (g : (ℕ → Bool) → X × X)
    (hg : Pairwise fun i j ↦ Disjoint (vertices (g i)) (vertices (g j))) :
    ∃ i, Disjoint (vertices (g i)) s := by
  by_contra! h
  choose x hx hxs using fun i ↦ not_disjoint_iff.mp (h i)
  have hi : Injective (fun i ↦ (⟨x i, hxs i⟩ : s)) := by
    intro i j e
    by_contra hn
    exact disjoint_iff_forall_ne.mp (hg hn) (hx i) (hx j) (congrArg Subtype.val e)
  have hcard := (mk_le_of_injective hi).trans_lt hs
  simp only [mk_arrow, mk_bool, mk_nat, lift_id, two_power_aleph0, lt_self_iff_false] at hcard

private theorem select {X : Type} (A : Stage → Set (X × X))
    (h : ∀ i, ∃ g : (ℕ → Bool) → X × X, (∀ b, g b ∈ A i) ∧
      Pairwise fun b c ↦ Disjoint (vertices (g b)) (vertices (g c))) (i : Stage)
    (f : ∀ j : Stage, j < i → X × X) :
    ∃ p ∈ A i, ∀ j, ∀ hji : j < i, Disjoint (vertices p) (vertices (f j hji)) := by
  let u := fun j : Iio i ↦ (f j j.property).1
  let v := fun j : Iio i ↦ (f j j.property).2
  have hi : #(Iio i) < 𝔠 := by
    have hi := Cardinal.mk_Iio_lt i (by rw [mk_ord_toType, Ordinal.type_toType])
    rwa [mk_ord_toType] at hi
  have hs : #↥(range u ∪ range v) < 𝔠 := (mk_union_le _ _).trans_lt
    (add_lt_of_lt aleph0_lt_continuum.le (mk_range_le.trans_lt hi) (mk_range_le.trans_lt hi))
  obtain ⟨g, hg, hd⟩ := h i
  obtain ⟨b, hb⟩ := fresh hs g hd
  refine ⟨g b, hg b, fun j hji ↦ hb.mono_right ?_⟩
  rintro x (rfl | rfl)
  · exact Or.inl ⟨⟨j, hji⟩, rfl⟩
  · exact Or.inr ⟨⟨j, hji⟩, rfl⟩

/-- Select an edge at each stage, with different stages using disjoint vertex sets. -/
theorem choose_pairs {X : Type} (A : Stage → Set (X × X))
    (h : ∀ i, ∃ g : (ℕ → Bool) → X × X, (∀ b, g b ∈ A i) ∧
      Pairwise fun b c ↦ Disjoint (vertices (g b)) (vertices (g c))) :
    ∃ f : Stage → X × X, (∀ i, f i ∈ A i) ∧
      Pairwise fun i j ↦ Disjoint (vertices (f i)) (vertices (f j)) := by
  let F := fun i u ↦ (select A h i u).choose
  let f : Stage → X × X := wellFounded_lt.fix (C := fun _ ↦ X × X) F
  have hf (i : Stage) : f i ∈ A i ∧
      ∀ j, j < i → Disjoint (vertices (f i)) (vertices (f j)) := by
    have he : f i = F i (fun j _ ↦ f j) := WellFounded.fix_eq _ _ _
    rw [he]
    exact (select A h i (fun j _ ↦ f j)).choose_spec
  refine ⟨f, fun i ↦ (hf i).1, fun i j hij ↦ ?_⟩
  rcases lt_or_gt_of_ne hij with hlt | hlt
  · exact ((hf j).2 i hlt).symm
  · exact (hf i).2 j hlt

end TopologyByExample.OpenProblems.Solutions.TbeOp0752
