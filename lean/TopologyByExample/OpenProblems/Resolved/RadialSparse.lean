/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.RadialCountable

/-!
# Sparse closed sets

Outside a countable set of coordinates D each coordinate occurs in at
most one of the selected points. For a large radial section of this set
the center must be supported in D and agree there with a selected point.
This confines all such centers to the prescribed sequence of inputs.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.Radial

variable {I : Type} {X : Set (V I)} {D : Set I} {F : Set X}

private theorem sparse_ordinary (hf : slab X D ⊆ F)
    (hs : ∀ j ∉ D, {x ∈ F | x.val j ≠ 0}.Subsingleton) : Ordinary F := by
  classical
  intro x hx
  have hn : x ∉ slab X D := fun h ↦ hx (hf h)
  obtain ⟨j, hj⟩ := not_forall.mp hn
  obtain ⟨hj, he⟩ := not_imp.mp hj
  by_cases h : ∃ y ∈ F, y.val j ≠ 0
  · obtain ⟨y, hy, hy'⟩ := h
    obtain ⟨t, ht⟩ := ordinary_singleton y x (show x ∉ ({y} : Set X) by
      rintro rfl; exact hx hy)
    refine ⟨insert j t, fun w hw ew ↦ ?_⟩
    have hw' : w.val j ≠ 0 := fun e ↦ he ((ew j (by simp)).trans e)
    have eq : w = y := hs j hj ⟨hw, hw'⟩ ⟨hy, hy'⟩
    exact ht w eq fun i hi ↦ ew i (Finset.mem_insert_of_mem hi)
  exact ⟨{j}, fun w hw ew ↦ h ⟨w, hw, fun e ↦ he ((ew j (by simp)).trans e)⟩⟩

namespace Layout

variable (L : Layout I)

private theorem sparse_outside (t : ℕ ↪ V I) (c : V I)
    (hs : ∀ j ∉ D, {x ∈ F | x.val j ≠ 0}.Subsingleton) {j : I} (hj : j ∉ D)
    (hc : c j ≠ 0) : (L.radial t c F).Countable := by
  have h := (((hs j hj).countable.image Subtype.val).preimage (varying c)).insert j
  refine h.mono ?_
  rintro i ⟨_, x, hx, he⟩
  by_cases hji : j = i
  · exact .inl hji.symm
  refine .inr ⟨x, ⟨hx, ?_⟩, he⟩
  rw [he, Finsupp.add_apply, axis_away hji, add_zero]
  exact hc

private theorem sparse_prior (t : ℕ ↪ V I) (c : V I) (hd : D.Countable)
    (h : ∀ x ∈ F, ∀ i ∈ L.block t, i ∉ D → x.val i = 0) :
    (L.radial t c F).Countable := by
  refine (hd.union c.support.countable_toSet).mono ?_
  rintro i ⟨hi, x, hx, he⟩
  by_cases e : i ∈ D
  · exact .inl e
  right
  refine Finsupp.mem_support_iff.mpr fun hz ↦ ?_
  have ho := h x hx i hi e
  rw [he, Finsupp.add_apply, hz, zero_add, axis_apply] at ho
  exact one_ne_zero ho

private theorem sparse_same (s : ℕ ↪ V I) (c : V I) (hd : D.Countable)
    (hs : ∀ j ∉ D, {x ∈ F | x.val j ≠ 0}.Subsingleton)
    (h : (∀ j ∉ D, c j = 0) → ∀ x ∈ F, x ∉ slab X D → (∀ j ∈ D, c j = x.val j) → False) :
    (L.radial s c F).Countable := by
  by_cases hc : ∀ j ∉ D, c j = 0
  · refine hd.mono ?_
    rintro i ⟨_, x, hx, he⟩
    by_contra hi
    have hn : x ∉ slab X D := by
      intro ho
      have := ho i hi
      rw [he, Finsupp.add_apply, hc i hi, zero_add, axis_apply] at this
      exact one_ne_zero this
    apply h hc x hx hn
    intro j hj
    rw [he, Finsupp.add_apply, axis_away (show j ≠ i by rintro rfl; exact hi hj), add_zero]
  obtain ⟨j, hj⟩ := not_forall.mp hc
  obtain ⟨hj, he⟩ := not_imp.mp hj
  exact L.sparse_outside s c hs hj he

public theorem sparse (hd : D.Countable) (s : ℕ ↪ V I) (z : ℕ → X)
    (hz : ∀ n, z n ∈ slab X D) (mix : ∀ h : V I, ∀ᶠ n in atTop, ∀ m, s n + h ≠ (z m).val)
    (w : ℕ × L.block s → X)
    (ha : ∀ p j, j ∈ D ∪ L.prior s → (w p).val j = (z p.1).val j)
    (hb : ∀ p q, p ≠ q → ∀ j, (w p).val j ≠ (z p.1).val j → (w q).val j = (z q.1).val j) :
    Ordinary (slab X D ∪ range w) ∧ L.smallTraces (slab X D ∪ range w) := by
  let F := slab X D ∪ range w
  have hs (j : I) (hj : j ∉ D) : {x ∈ F | x.val j ≠ 0}.Subsingleton := by
    rintro x ⟨hx, hx'⟩ y ⟨hy, hy'⟩
    rcases hx with hx | ⟨p, rfl⟩
    · exact (hx' (hx j hj)).elim
    rcases hy with hy | ⟨q, rfl⟩
    · exact (hy' (hy j hj)).elim
    by_cases e : p = q
    · exact congrArg w e
    exact (hy' ((hb p q e j fun h ↦ hx' (h.trans (hz p.1 j hj))).trans (hz q.1 j hj))).elim
  refine ⟨sparse_ordinary subset_union_left hs, fun t h ↦ ?_⟩
  by_cases e : t = s
  · subst t
    filter_upwards [mix h] with n hn
    refine (le_aleph0_iff_set_countable.mpr (L.sparse_same _ _ hd hs ?_)).trans_lt
      (L.uncountable s)
    intro hc x hx hxd he
    obtain ⟨p, rfl⟩ := hx.resolve_left hxd
    apply hn p.1
    refine Finsupp.ext fun j ↦ ?_
    by_cases hj : j ∈ D
    · exact (he j hj).trans (ha p j (.inl hj))
    exact (hc j hj).trans (hz p.1 j hj).symm
  rcases le_or_gt #(L.block t) #(L.block s) with lt | gt
  · refine Eventually.of_forall fun n ↦ ?_
    refine (le_aleph0_iff_set_countable.mpr (L.sparse_prior _ _ hd ?_)).trans_lt
      (L.uncountable t)
    rintro x (hx | ⟨p, rfl⟩) i hi hdi
    · exact hx i hdi
    exact (ha p i (.inr (L.below s t e lt hi))).trans (hz p.1 i hdi)
  have hF : #F ≤ #(L.block s) := by
    have lu := (L.uncountable s).le
    refine (mk_union_le _ _).trans (add_le_of_le lu ?_ (mk_range_le.trans ?_))
    · exact (le_aleph0_iff_set_countable.mpr (slab_countable hd)).trans lu
    rw [mk_prod, lift_uzero, lift_uzero, mk_nat, aleph0_mul_eq lu]
  refine Eventually.of_forall fun n ↦ ?_
  have hle : L.radial t (t n + h) F ⊆ (fun i ↦ t n + h + axis i) ⁻¹' (Subtype.val '' F) :=
    fun _ hi ↦ hi.2
  exact ((mk_le_mk_of_subset hle).trans ((mk_preimage_of_injective _ _
    (varying (t n + h))).trans (mk_image_le.trans hF))).trans_lt gt

end Layout

end TopologyByExample.OpenProblems.Resolved.Radial
