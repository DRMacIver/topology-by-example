/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HyperspaceDimension.Masks
import Mathlib.Tactic.TypeStar

/-!
# Successive elimination of triple intersections

Shrink one triple of cover members at a time. Shrinking only removes
points, so all earlier empty-intersection requirements persist.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HyperspaceDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X ι : Type*} [TopologicalSpace X] [NormalSpace X] [Finite ι]

/-- A finite open cover can be shrunk to eliminate any one prescribed
triple intersection. -/
theorem AvoidsZero.triple (he : AvoidsZero X) (U : ι → Set X)
    (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) {i j k : ι}
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
    ∃ V : ι → Set X, (∀ l, IsOpen (V l)) ∧ (∀ l, V l ⊆ U l) ∧
      (⋃ l, V l = univ) ∧ V i ∩ V j ∩ V k = ∅ := by
  classical
  obtain ⟨f, hf, hz, hp⟩ := weights U ho hc
  let S := ({i, j, k} : Set ι)
  let F := (⋃ l ∉ S, U l)ᶜ
  have hF : IsClosed F := (isOpen_iUnion fun l ↦ isOpen_iUnion fun _ ↦ ho l).isClosed_compl
  have hpos (x) (hx : x ∈ F) : 0 < f i x ∨ 0 < f j x ∨ 0 < f k x := by
    obtain ⟨l, hl⟩ := hp x
    have hs : l ∈ S := by
      by_contra hn
      exact hx (mem_iUnion₂.mpr ⟨l, hn, by_contra fun he ↦ hl.ne' (hz l x he)⟩)
    rcases hs with rfl | rfl | rfl
    · exact .inl hl
    · exact .inr (.inl hl)
    · exact .inr (.inr hl)
  obtain ⟨P, Q, R, hP, hQ, hR, hs, h⟩ :=
    he.masks hF (ho i) (ho j) (ho k) (f i) (f j) (f k) (hz i) (hz j) (hz k)
      (fun x ↦ ⟨hf i x, hf j x, hf k x⟩) hpos
  let W := fun l ↦ if l = i then P else if l = j then Q else if l = k then R else univ
  have hw (l) : IsOpen (W l) := by
    unfold W
    split_ifs <;> first | assumption | exact isOpen_univ
  let V (l) := U l ∩ W l
  have hi : V i = U i ∩ P := by simp [V, W]
  have hj : V j = U j ∩ Q := by simp [V, W, hij.symm]
  have hk : V k = U k ∩ R := by simp [V, W, hik.symm, hjk.symm]
  refine ⟨V, fun l ↦ (ho l).inter (hw l), fun _ ↦ inter_subset_left, ?_, ?_⟩
  · apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ F
    · rw [← hi, ← hj, ← hk] at hs
      rcases hs hx with (h | h) | h
      · exact mem_iUnion.mpr ⟨i, h⟩
      · exact mem_iUnion.mpr ⟨j, h⟩
      · exact mem_iUnion.mpr ⟨k, h⟩
    · obtain ⟨l, hl, hu⟩ := mem_iUnion₂.mp (notMem_compl_iff.mp hx)
      simp only [S, mem_insert_iff, mem_singleton_iff, not_or] at hl
      exact mem_iUnion.mpr ⟨l, hu, by simp [W, hl.1, hl.2.1, hl.2.2]⟩
  · rw [hi, hj, hk]
    apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    have he : x ∈ P ∩ Q ∩ R := ⟨⟨hx.1.1.2, hx.1.2.2⟩, hx.2.2⟩
    rwa [h] at he

end TopologyByExample.HyperspaceDimension
