/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BiconnectedMarkers.Box

/-!
# Reading the final generator of an element

Write each non-seed element as a nonzero rational multiple of its
last generator plus an earlier element. This applies both the
avoidance condition and the sign conditions to the whole group.

The construction adapts code written by Codex under the direction of
Deklan Webster in `TopologyByExample.Spaces.BiconnectedGroups.Example`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BiconnectedMarkers

open TopologicalSpace
open Cardinal hiding univ


open BiconnectedGroups

/-- A point of the product of planes. -/
abbrev Row := I → Plane
/-- A rational vector subspace of the product of planes. -/
abbrev GroupSpace := Space Plane

variable {d : ℕ → Row} {p : Stage → Row}

theorem monotone_generated {J K : Set Stage} (h : J ⊆ K) :
    generated d p J ≤ generated d p K :=
  Submodule.span_mono (union_subset_union_right _ (image_mono h))

theorem prior_generated (d : ℕ → Row) (p : Stage → Row) (a : Stage) :
    prior d a (fun b _ ↦ p b) = generated d p (Iio a) := by
  unfold prior generated
  rw [← image_eq_range]

theorem after (a : Stage) : ∃ b, a < b := by
  by_contra! h
  have hc := BernsteinRecursion.cardinal_initial a
  have he : insert a (Iio a) = univ := eq_univ_of_forall fun i ↦ (h i).eq_or_lt
  have hm : #(↥(insert a (Iio a))) < 𝔠 :=
    mk_insert_le.trans_lt (add_one_lt_of_lt aleph0_lt_continuum.le hc)
  rw [he,mk_univ,BernsteinRecursion.cardinal_index] at hm
  exact lt_irrefl _ hm

private theorem bounded {J : Set Stage} {x : Row} (hx : x ∈ generated d p J) :
    x ∈ Submodule.span ℚ (range d) ∨ ∃ a ∈ J, x ∈ generated d p (Iic a) := by
  have hs (a : Stage) : Submodule.span ℚ (range d) ≤ generated d p (Iic a) :=
    Submodule.span_mono subset_union_left
  induction hx using Submodule.span_induction with
  | mem x h =>
    rcases h with h | ⟨a,ha,rfl⟩
    · exact Or.inl (Submodule.subset_span h)
    exact Or.inr ⟨a,ha,Submodule.subset_span (Or.inr ⟨a,by simp,rfl⟩)⟩
  | zero => exact Or.inl (Submodule.zero_mem _)
  | add x y _ _ hx hy =>
    rcases hx with hx | ⟨a,ha,hx⟩ <;> rcases hy with hy | ⟨b,hb,hy⟩
    · exact Or.inl (Submodule.add_mem _ hx hy)
    · exact Or.inr ⟨b,hb,Submodule.add_mem _ (hs b hx) hy⟩
    · exact Or.inr ⟨a,ha,Submodule.add_mem _ hx (hs a hy)⟩
    refine Or.inr ⟨max a b,?_,Submodule.add_mem _
      (monotone_generated (Iic_subset_Iic.mpr (le_max_left _ _)) hx)
      (monotone_generated (Iic_subset_Iic.mpr (le_max_right _ _)) hy)⟩
    rcases max_choice a b with h | h
    · rwa [h]
    rwa [h]
  | smul r x _ hx =>
    rcases hx with hx | ⟨a,ha,hx⟩
    · exact Or.inl (Submodule.smul_mem _ r hx)
    exact Or.inr ⟨a,ha,Submodule.smul_mem _ r hx⟩

theorem last_generator {x : Row} (hx : x ∈ generated d p univ)
    (hn : x ∉ Submodule.span ℚ (range d)) :
    ∃ a, ∃ q : ℚ, q ≠ 0 ∧ ∃ y ∈ generated d p (Iio a), x = q • p a + y := by
  let J := {a | x ∈ generated d p (Iic a)}
  obtain ⟨b,_,hb⟩ := (bounded hx).resolve_left hn
  obtain ⟨a,ha,hmin⟩ := wellFounded_lt.has_min J ⟨b,hb⟩
  have hprior : x ∉ generated d p (Iio a) := by
    intro h
    obtain ⟨i,hi,hxi⟩ := (bounded h).resolve_left hn
    exact hmin _ hxi hi
  change x ∈ Submodule.span ℚ (range d ∪ p '' Iic a) at ha
  rw [← insert_Iio,image_insert_eq,union_insert,Submodule.mem_span_insert] at ha
  obtain ⟨q,y,hy,he⟩ := ha
  refine ⟨a,q,?_,y,hy,he⟩
  rintro rfl
  exact hprior (by simpa [he] using (show y ∈ generated d p (Iio a) from hy))

end TopologyByExample.OpenProblems.Resolved.BiconnectedMarkers
