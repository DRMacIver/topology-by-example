/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.View

/-!
# Local properties of the reindexed base

Even after permuting the points, finite unions of columns omit some
point from the distinguished initial part of the original table.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IncidenceTable.View

open TransitiveModel

open StageReflection

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Y U : ZFSet.{u}}
  (s : View V Y U)

/-- Local refinement of an intersection. -/
theorem refine_base (hb : Base (aleph1In V) Y U) :
    ∀ B ∈ s.D, ∀ C ∈ s.D, ∀ x ∈ B, x ∈ C → ∃ A ∈ s.D, x ∈ A ∧ A ⊆ B ∧ A ⊆ C := by
  intro B hB C hC x hx hy
  have ht := s.subset hB hx
  obtain ⟨i, hi, rfl⟩ := s.index hB
  obtain ⟨j, hj, rfl⟩ := s.index hC
  obtain ⟨k, hk, ha, hu, hv⟩ := hb.refine i hi j hj _ (s.point ht)
    ((s.read _ hi _ ht).mp hx) ((s.read _ hj _ ht).mp hy)
  exact ⟨_, s.column hk, (s.read _ hk _ ht).mpr ha, s.sub hk hi hu, s.sub hk hj hv⟩

/-- Local shrinking in the reindexed base. -/
theorem shrink (hb : Base (aleph1In V) Y U) :
    ∀ x ∈ aleph1In V, ∃ B ∈ s.D, x ∈ B ∧ ∃ C ∈ s.D,
      ∀ y ∈ aleph1In V, y ∉ C → ∃ A ∈ s.D, y ∈ A ∧ ∀ z ∈ A, z ∉ B := by
  intro x hx
  obtain ⟨i, hi, ha, j, hj, h⟩ := hb.shrink _ (s.point hx)
  refine ⟨_, s.column hi, (s.read _ hi _ hx).mpr ha, _, s.column hj, fun y hy hn ↦ ?_⟩
  obtain ⟨k, hk, hu, hd⟩ := h _ (s.point hy) (mt (s.read _ hj _ hy).mpr hn)
  refine ⟨_, s.column hk, (s.read _ hk _ hy).mpr hu, fun z hz he ↦ ?_⟩
  have ht := s.subset (s.column hk) hz
  exact hd _ (s.point ht) ((s.read _ hk _ ht).mp hz) ((s.read _ hi _ ht).mp he)

private theorem bounds (hb : Base (aleph1In V) Y U)
    (a : Set ZFSet.{u}) (ha : a.Finite) (hs : ∀ B ∈ a, B ∈ s.D) :
    ∃ γ ∈ aleph1In V, ∀ B ∈ a, ∀ x ∈ B, apply s.e x ∈ aleph1In V → apply s.e x ∈ γ := by
  induction a, ha using Set.Finite.induction_on with
  | empty => exact ⟨_, omega_mem_aleph1In, fun _ h ↦ h.elim⟩
  | @insert A a _ _ ih =>
    obtain ⟨γ, hg, hu⟩ := ih fun B h ↦ hs B (Set.mem_insert_of_mem _ h)
    have hA := hs A (Set.mem_insert _ _)
    obtain ⟨i, hi, he⟩ := s.index hA
    obtain ⟨δ, hd, hd'⟩ := hb.bounded i hi
    have h : ∃ θ ∈ aleph1In V, γ ⊆ θ ∧ δ ⊆ θ := by
      rcases (isOrdinal_aleph1In.mem hg).subset_total (isOrdinal_aleph1In.mem hd) with h | h
      · exact ⟨δ, hd, h, fun _ h ↦ h⟩
      exact ⟨γ, hg, fun _ h ↦ h, h⟩
    obtain ⟨θ, ht, h1, h2⟩ := h
    refine ⟨θ, ht, fun B hB x hx hm ↦ ?_⟩
    rcases Set.mem_insert_iff.mp hB with rfl | h
    · exact h2 (hd' _ hm ((s.read i hi x (s.subset hA hx)).mp (he ▸ hx)))
    exact h1 (hu _ h x hx hm)

/-- The basic cover has no finite subcover. -/
theorem noncompact (hb : Base (aleph1In V) Y U) (hY : aleph1In V ⊆ Y) :
    ∀ a ∈ b3FinSubsetsIn V s.D, ∃ y ∈ aleph1In V, ∀ B ∈ a, y ∉ B := by
  intro a ha
  obtain ⟨_, hs, hf⟩ := (mem_b3FinSubsetsIn s.mem).mp ha
  obtain ⟨γ, hg, h⟩ := s.bounds hb _ (CohenSymmetry.finite_out hf) (fun _ h ↦ hs h)
  obtain ⟨x, hx, he⟩ := s.onto (hY hg)
  refine ⟨x, hx, fun B hB ht ↦ ?_⟩
  have hu := h B hB x ht (he.symm ▸ hg)
  rw [he] at hu
  exact (lt_irrefl _) (ZFSet.rank_lt_of_mem hu)

end TopologyByExample.Forcing.IncidenceTable.View
