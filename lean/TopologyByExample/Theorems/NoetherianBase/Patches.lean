/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoetherianBase.Regular

/-!
# Disjoint regular open patches

Any open set meeting an infinite set in infinitely many points contains a sequence
of disjoint regular open subsets, each meeting that same set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase

variable {X I : Type} [TopologicalSpace X] {U V Y : Set X}

/-- A collection of pairwise disjoint nonempty regular open subsets of `U`. -/
def Packs (U : Set X) (I : Type) : Prop :=
  ∃ P : I → Set X, (∀ i, Region (P i) ∧ P i ⊆ U) ∧
    Pairwise (fun i j ↦ Disjoint (P i) (P j))

theorem Packs.mono (h : Packs U I) (hu : U ⊆ V) : Packs V I := by
  obtain ⟨P, hp, hd⟩ := h
  exact ⟨P, fun i ↦ ⟨(hp i).1, (hp i).2.trans hu⟩, hd⟩

theorem Packs.smaller {J : Type} (h : Packs U I) (hj : #J ≤ #I) : Packs U J := by
  obtain ⟨P, hp, hd⟩ := h
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hj
  exact ⟨P ∘ e, fun i ↦ hp _, fun _ _ h ↦ hd (e.injective.ne h)⟩

theorem Packs.le_mk (h : Packs U I) : #I ≤ #U := by
  obtain ⟨P, hp, hd⟩ := h
  choose x hx using fun i ↦ (hp i).1.2
  apply mk_le_of_injective (f := fun i ↦ (⟨x i, (hp i).2 (hx i)⟩ : U))
  exact fun i j he ↦ by_contra fun h ↦ (hd h).ne_of_mem (hx i) (hx j) (congrArg Subtype.val he)

variable [RegularSpace X] [T1Space X]

theorem split_regions (hu : IsOpen U) (h : U.Nontrivial) :
    ∃ V W, Region V ∧ Region W ∧ V ⊆ U ∧ W ⊆ U ∧ Disjoint V W := by
  obtain ⟨x, hx, y, hy, hxy⟩ := h
  obtain ⟨S, T, hs, ht, hx', hy', hd⟩ := t2_separation hxy
  obtain ⟨V, hv, hv'⟩ := region_inside (hu.inter hs) ⟨x, hx, hx'⟩
  obtain ⟨W, hw, hw'⟩ := region_inside (hu.inter ht) ⟨y, hy, hy'⟩
  exact ⟨V, W, hv, hw, hv'.trans inter_subset_left, hw'.trans inter_subset_left,
    hd.mono (hv'.trans inter_subset_right) (hw'.trans inter_subset_right)⟩

private theorem split_infinite (hu : IsOpen U) (h : (U ∩ Y).Infinite) :
    ∃ V W, Region V ∧ V ⊆ U ∧ (V ∩ Y).Nonempty ∧ IsOpen W ∧ W ⊆ U ∧
      (W ∩ Y).Infinite ∧ Disjoint V W := by
  obtain ⟨x, hx, y, hy, hxy⟩ := h.nontrivial
  obtain ⟨S, T, hs, ht, hx', hy', hd⟩ := t2_separation hxy
  by_cases hS : (S ∩ U ∩ Y).Infinite
  · obtain ⟨V, hv, hyV, hv'⟩ := regular_inside (ht.inter hu) ⟨hy', hy.1⟩
    have hsv : V ⊆ T ∩ U := subset_closure.trans hv'
    exact ⟨V, S ∩ U, ⟨hv, y, hyV⟩, hsv.trans inter_subset_right, ⟨y, hyV, hy.2⟩,
      hs.inter hu, inter_subset_right, hS, hd.symm.mono (hsv.trans inter_subset_left)
        inter_subset_left⟩
  · obtain ⟨V, hv, hxV, hv'⟩ := regular_inside (hs.inter hu) ⟨hx', hx.1⟩
    have hsv : V ⊆ S ∩ U := subset_closure.trans hv'
    refine ⟨V, U \ closure V, ⟨hv, x, hxV⟩, hsv.trans inter_subset_right, ⟨x, hxV, hx.2⟩,
      hu.sdiff isClosed_closure, sdiff_subset, ?_, disjoint_left.mpr fun _ hv hw ↦
        hw.2 (subset_closure hv)⟩
    apply (h.sdiff (not_infinite.mp hS)).mono
    intro z h
    exact ⟨⟨h.1.1, fun hv ↦ h.2 ⟨hv' hv, h.1.2⟩⟩, h.1.2⟩

theorem infinite_patches (hu : IsOpen U) (h : (U ∩ Y).Infinite) :
    ∃ P : ℕ → Set X, (∀ n, Region (P n) ∧ P n ⊆ U ∧ (P n ∩ Y).Nonempty) ∧
      Pairwise (fun i j ↦ Disjoint (P i) (P j)) := by
  let D := {W : Set X // IsOpen W ∧ (W ∩ Y).Infinite}
  have step (W : D) : ∃ V : Set X, ∃ W' : D,
      Region V ∧ V ⊆ W.val ∧ (V ∩ Y).Nonempty ∧ W'.val ⊆ W.val ∧ Disjoint V W'.val := by
    obtain ⟨V, T, hv, hv', hV, ht, ht', hT, hd⟩ :=
      split_infinite W.property.1 W.property.2
    exact ⟨V, ⟨T, ht, hT⟩, hv, hv', hV, ht', hd⟩
  choose V g hv hs hV ht hd using step
  let W (n : ℕ) : D := g^[n] ⟨U, hu, h⟩
  have he (n) : W (n + 1) = g (W n) := iterate_succ_apply' _ _ _
  have hm : Antitone (fun n ↦ (W n).val) :=
    antitone_nat_of_succ_le fun n ↦ by rw [he]; exact ht _
  refine ⟨fun n ↦ V (W n), fun n ↦ ⟨hv _, (hs _).trans (hm (Nat.zero_le n)), hV _⟩, ?_⟩
  have hl (i j : ℕ) (hij : i < j) : Disjoint (V (W i)) (V (W j)) := by
    have h' : (W j).val ⊆ (W (i + 1)).val := hm hij
    rw [he] at h'
    exact (hd _).mono_right ((hs _).trans h')
  exact fun i j h ↦ (lt_or_gt_of_ne h).elim (hl i j) fun h ↦ (hl _ _ h).symm

end TopologyByExample.NoetherianBase
