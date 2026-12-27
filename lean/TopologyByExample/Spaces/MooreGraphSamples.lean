/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphDemands

/-!
# Small samples of the conflict matrix

Retain the centres and two witnesses per conflict. This takes at
most κ points for a restricted problem with at most κ vertices on
each side, for every infinite cardinal κ.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Bases

open Set Cardinal

variable {X : Type} [TopologicalSpace X] (B : Bases X) (S T : Set (X × ℕ))

/-- A subspace retaining all conflicts on the selected rows and columns. -/
structure Sample where
  /-- The subspace. -/
  Y : Set X
  /-- Centres of the left requests. -/
  left (d : X × ℕ) : d ∈ S → d.1 ∈ Y
  /-- Centres of the right requests. -/
  right (r : X × ℕ) : r ∈ T → r.1 ∈ Y
  /-- Two witnesses to each conflict. -/
  witness (d : X × ℕ) : d ∈ S → ∀ r ∈ T, ∀ s k, B.Conflict d r s k →
    ∃ p q : Y, p.val ∈ B.inner d s ∧ p.val ∈ B.U r.1 k ∧ q.val ∈ B.U r.1 k ∧
      q.val ∉ B.U d.1 d.2

omit [TopologicalSpace X] in
private theorem union_le {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ) {U W : Set X}
    (hu : #U ≤ κ) (hw : #W ≤ κ) : #(U ∪ W : Set X) ≤ κ :=
  (mk_union_le _ _).trans ((add_le_add hu hw).trans_eq (Cardinal.add_eq_self hk))

variable {S T}

/-- A sample of cardinality at most κ. -/
theorem sample_exists {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ) (hs : #S ≤ κ) (ht : #T ≤ κ) :
    ∃ P : B.Sample S T, #P.Y ≤ κ := by
  classical
  let J := S × T × ℕ × ℕ
  have hj : #J ≤ κ := by
    simp only [J, mk_prod, lift_id, mk_nat, mul_eq_self le_rfl]
    exact (mul_le_mul' hs ((mul_le_mul' ht hk).trans_eq (mul_eq_self hk))).trans_eq
      (mul_eq_self hk)
  have help (a : J) : ∃ p q, B.Conflict a.1.val a.2.1.val a.2.2.1 a.2.2.2 →
      p ∈ B.inner a.1.val a.2.2.1 ∧ p ∈ B.U a.2.1.val.1 a.2.2.2 ∧
        q ∈ B.U a.2.1.val.1 a.2.2.2 ∧ q ∉ B.U a.1.val.1 a.1.val.2 := by
    by_cases h : B.Conflict a.1.val a.2.1.val a.2.2.1 a.2.2.2
    · obtain ⟨p, hp, hp'⟩ := h.2.1
      obtain ⟨q, hq, hq'⟩ := h.2.2
      exact ⟨p, q, fun _ ↦ ⟨hp, hp', hq, hq'⟩⟩
    exact ⟨a.1.val.1, a.1.val.1, fun h' ↦ (h h').elim⟩
  choose p q hp using help
  let Y := (Prod.fst '' S ∪ Prod.fst '' T) ∪ (range p ∪ range q)
  refine ⟨⟨Y, fun d hd ↦ .inl (.inl (mem_image_of_mem _ hd)),
    fun r hr ↦ .inl (.inr (mem_image_of_mem _ hr)), ?_⟩, ?_⟩
  · intro d hd r hr s k he
    let a : J := (⟨d, hd⟩, ⟨r, hr⟩, s, k)
    exact ⟨⟨p a, .inr (.inl (mem_range_self a))⟩,
      ⟨q a, .inr (.inr (mem_range_self a))⟩, hp a he⟩
  exact union_le hk (union_le hk (mk_image_le.trans hs) (mk_image_le.trans ht))
    (union_le hk (mk_range_le.trans hj) (mk_range_le.trans hj))

end TopologyByExample.MooreGraphs.Bases
