/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.SetTheory.Cardinal.Free

/-!
# Projections onto finitely generated free groups

Deleting letters outside a finite set gives a countable system of values for each projection.
Together the projections separate points in a free group of arbitrary rank.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2872

variable {I : Type*}

/-- The free-group homomorphism deleting letters outside the indicated finite alphabet. -/
def project (J : Finset I) : FreeGroup I →* FreeGroup J := by
  classical
  exact FreeGroup.lift fun i => if hi : i ∈ J then FreeGroup.of ⟨i, hi⟩ else 1

/-- Projection preserves a generator inside the chosen alphabet. -/
theorem project_of_mem {J : Finset I} {i : I} (hi : i ∈ J) :
    project J (FreeGroup.of i) = FreeGroup.of ⟨i, hi⟩ := by simp [project, hi]

/-- Projection sends a generator outside the chosen alphabet to the identity. -/
theorem project_of_notMem {J : Finset I} {i : I} (hi : i ∉ J) :
    project J (FreeGroup.of i) = 1 := by simp [project, hi]

/-- Including a word over a finite alphabet is a section of the corresponding projection. -/
theorem project_include (J : Finset I) (w : FreeGroup J) :
    project J (FreeGroup.map Subtype.val w) = w := by
  have h : (project J).comp (FreeGroup.map Subtype.val) = MonoidHom.id _ := by
    apply FreeGroup.ext_hom
    intro j
    simp [project, j.prop]
  exact congr($(h) w)

/-- Agreement after projection onto a larger alphabet implies agreement on a smaller one. -/
theorem project_eq_of_subset {J K : Finset I} (hJK : J ⊆ K) {x y : FreeGroup I}
    (h : project K x = project K y) : project J x = project J y := by
  let q : FreeGroup K →* FreeGroup J := FreeGroup.lift fun k => project J (FreeGroup.of k.val)
  have hfac : q.comp (project K) = project J := by
    apply FreeGroup.ext_hom
    intro i
    by_cases hi : i ∈ K
    · simp [q, project, hi]
    · have hj : i ∉ J := fun hj => hi (hJK hj)
      simp [project, hi, hj]
  simpa only [← hfac, MonoidHom.comp_apply] using congrArg q h

private theorem eventually_retained (w : FreeGroup I) :
    ∃ J : Finset I, ∀ K : Finset I, J ⊆ K → FreeGroup.map Subtype.val (project K w) = w := by
  classical
  induction w with
  | one => exact ⟨∅, fun _ _ => by simp⟩
  | of i =>
    exact ⟨{i}, fun K h => by simp [project, h (Finset.mem_singleton_self i)]⟩
  | inv_of i ih =>
    obtain ⟨J, h⟩ := ih
    exact ⟨J, fun K hk => by simp [h K hk]⟩
  | mul x y ihx ihy =>
    obtain ⟨J, h⟩ := ihx
    obtain ⟨K, k⟩ := ihy
    exact ⟨J ∪ K, fun S hs => by
      simp [h S (Finset.subset_union_left.trans hs), k S (Finset.subset_union_right.trans hs)]⟩

/-- Two different words are distinguished by projection to some finite alphabet. -/
theorem exists_project_ne {x y : FreeGroup I} (h : x ≠ y) :
    ∃ J : Finset I, project J x ≠ project J y := by
  classical
  obtain ⟨J, hj⟩ := eventually_retained x
  obtain ⟨K, hk⟩ := eventually_retained y
  refine ⟨J ∪ K, fun hp => h ?_⟩
  exact (hj _ Finset.subset_union_left).symm.trans <|
    (congrArg _ hp).trans (hk _ Finset.subset_union_right)

end TopologyByExample.OpenProblems.Solutions.TbeOp2872
