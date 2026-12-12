/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3453.Fusion

/-!
# Matching countable dense sets inside a countably controlled set

The main theorem of this file, `exists_homeomorph_match`: if `P ⊆ ℕ → ℕ → Bool` is closed under
moves and countably controlled, then any two countable dense subsets of the cube contained in `P`
are matched by a self-homeomorphism of the cube which maps `P` onto itself. The control family is
taken for the (countable) closure of `A ∪ B` under all moves, and the back-and-forth stages of
`Fusion` are run along enumerations of `A`, `B` and the control family.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3453

/-- Apply a list of moves, the last one first. -/
def moves (l : List (List (List Bool) × List (List Bool))) (z : Z) : Z :=
  l.foldr (fun p z ↦ move p.1 p.2 z) z

/-- **Matching theorem.** Let `P ⊆ ℕ → ℕ → Bool` be closed under moves and countably controlled.
Then any two countable dense subsets `A`, `B` of the cube contained in `P` are matched by a
homeomorphism of the cube which maps `P` onto itself. -/
theorem exists_homeomorph_match {P A B : Set Z}
    (hPm : ∀ qs ps z, z ∈ P → move qs ps z ∈ P) (hA : A ⊆ P) (hB : B ⊆ P)
    (hAc : A.Countable) (hBc : B.Countable) (hAd : Dense A) (hBd : Dense B)
    (hctrl : ∀ D : Set Z, D.Countable → D ⊆ P → ∃ K : ℕ → Set Z, (∀ j, IsClosed (K j)) ∧
      (∀ j, Disjoint (K j) D) ∧ ∀ z ∉ P, ∃ j, z ∈ K j) :
    ∃ h : Z ≃ₜ Z, h '' P = P ∧ h '' A = B := by
  classical
  -- the closure of `A ∪ B` under moves
  let D : Set Z := ⋃ l, moves l '' (A ∪ B)
  have hDc : D.Countable := countable_iUnion fun _ ↦ (hAc.union hBc).image _
  have hAD : A ⊆ D := fun z hz ↦ mem_iUnion.2 ⟨[], z, Or.inl hz, rfl⟩
  have hBD : B ⊆ D := fun z hz ↦ mem_iUnion.2 ⟨[], z, Or.inr hz, rfl⟩
  have hDm : ∀ qs ps z, z ∈ D → move qs ps z ∈ D := by
    intro qs ps z hz
    obtain ⟨l, z₀, hz₀, rfl⟩ := mem_iUnion.1 hz
    exact mem_iUnion.2 ⟨(qs, ps) :: l, z₀, hz₀, rfl⟩
  have hDP : D ⊆ P := by
    intro z hz
    obtain ⟨l, z₀, hz₀, rfl⟩ := mem_iUnion.1 hz
    induction l with
    | nil => exact hz₀.elim (fun h ↦ hA h) fun h ↦ hB h
    | cons p l ih => exact hPm p.1 p.2 _ (ih (mem_iUnion.2 ⟨l, z₀, hz₀, rfl⟩))
  obtain ⟨K, hKc, hKD, hKP⟩ := hctrl D hDc hDP
  obtain ⟨a, ha⟩ := hAc.exists_eq_range hAd.nonempty
  obtain ⟨b, hb⟩ := hBc.exists_eq_range hBd.nonempty
  have haA : ∀ k, a k ∈ A := fun k ↦ ha ▸ mem_range_self k
  have hbB : ∀ k, b k ∈ B := fun k ↦ hb ▸ mem_range_self k
  have step : ∀ (k : ℕ) (s : Stage P A B), ∃ t : Stage P A B, Extends k s t ∧ K k ⊆ t.L ∧
      K k ⊆ t.e '' t.L ∧ a k ∈ t.L ∧ b k ∈ t.e '' t.L := by
    intro k s
    obtain ⟨t₁, h₁, k₁⟩ := exists_freeze hPm hDm hAD hBD s k (hKc k) (hKD k)
    obtain ⟨t₂, h₂, k₂⟩ := exists_freeze_image hPm hDm hAD hBD t₁ k (hKc k) (hKD k)
    obtain ⟨t₃, h₃, k₃⟩ := exists_forth hA hB hBd t₂ k (haA k)
    obtain ⟨t₄, h₄, k₄⟩ := exists_back hA hB hAd t₃ k (hbB k)
    exact ⟨t₄, h₁.trans (h₂.trans (h₃.trans h₄)), k₁.trans (h₂.sub.trans (h₃.sub.trans h₄.sub)),
      k₂.trans (h₃.image_subset.trans h₄.image_subset), h₄.sub k₃, k₄⟩
  choose next hnext using step
  let s₀ : Stage P A B := ⟨Homeomorph.refl Z, ∅, isClosed_empty, by simp, by simp⟩
  let seq : ℕ → Stage P A B := fun k ↦ Nat.rec s₀ (fun k s ↦ next k s) k
  have hseq : ∀ k, Extends k (seq k) (seq (k + 1)) ∧ K k ⊆ (seq (k + 1)).L ∧
      K k ⊆ (seq (k + 1)).e '' (seq (k + 1)).L ∧ a k ∈ (seq (k + 1)).L ∧
      b k ∈ (seq (k + 1)).e '' (seq (k + 1)).L := fun k ↦ hnext k (seq k)
  have chain : ∀ k m, k ≤ m → (seq k).L ⊆ (seq m).L ∧
      ∀ x ∈ (seq k).L, (seq m).e x = (seq k).e x := by
    intro k m hkm
    induction m, hkm using Nat.le_induction with
    | base => exact ⟨subset_rfl, fun _ _ ↦ rfl⟩
    | succ m _ ih =>
      exact ⟨ih.1.trans (hseq m).1.sub, fun x hx ↦
        ((hseq m).1.eq x (ih.1 hx)).trans (ih.2 x hx)⟩
  obtain ⟨h, hh⟩ := exists_limit (fun k ↦ (seq k).e) (fun k x ↦ (hseq k).1.near x)
    (fun k y ↦ (hseq k).1.near_symm y)
  have hL : ∀ m, ∀ x ∈ (seq m).L, h x = (seq m).e x := by
    intro m x hx
    funext i j
    rw [hh x i j (max (max i j + 1) m) (le_max_left _ _),
      (chain m _ (le_max_right _ _)).2 x hx]
  have hR : ∀ m y, y ∈ (seq m).e '' (seq m).L → h.symm y ∈ (seq m).L := by
    rintro m _ ⟨x, hx, rfl⟩
    rw [← hL m x hx, h.symm_apply_apply]
    exact hx
  have hPiff : ∀ x, h x ∈ P ↔ x ∈ P := by
    intro x
    by_cases hx : ∃ m, x ∈ (seq m).L
    · obtain ⟨m, hm⟩ := hx
      rw [hL m x hm]
      exact ((seq m).hP x hm).symm
    · simp only [not_exists] at hx
      have hxP : x ∈ P := by
        by_contra hxP
        obtain ⟨j, hj⟩ := hKP x hxP
        exact hx (j + 1) ((hseq j).2.1 hj)
      refine ⟨fun _ ↦ hxP, fun _ ↦ ?_⟩
      by_contra hhx
      obtain ⟨j, hj⟩ := hKP _ hhx
      have := hR (j + 1) (h x) ((hseq j).2.2.1 hj)
      rw [h.symm_apply_apply] at this
      exact hx (j + 1) this
  refine ⟨h, ?_, ?_⟩
  · ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact (hPiff x).2 hx
    · intro hy
      exact ⟨h.symm y, (hPiff _).1 (by rwa [h.apply_symm_apply]), h.apply_symm_apply y⟩
  · ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      obtain ⟨k, rfl⟩ : x ∈ range a := ha ▸ hx
      rw [hL (k + 1) _ (hseq k).2.2.2.1]
      exact ((seq (k + 1)).hAB _ (hseq k).2.2.2.1).1 hx
    · intro hy
      obtain ⟨k, rfl⟩ : y ∈ range b := hb ▸ hy
      obtain ⟨x, hx, hxy⟩ := (hseq k).2.2.2.2
      exact ⟨x, ((seq (k + 1)).hAB x hx).2 (hxy ▸ hy), (hL (k + 1) x hx).trans hxy⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3453
