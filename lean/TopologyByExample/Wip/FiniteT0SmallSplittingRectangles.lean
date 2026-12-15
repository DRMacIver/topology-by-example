/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.FiniteT0SmallSplitting
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Four rectangles in a four-by-four square

If three rectangles omit the same two rows then the last rectangle alone must
cover those rows, although it misses two columns. The analogous observation
for columns leaves a choice of two complementary pairs of rectangles.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.FinitePoset.SmallSplitting

open Set

variable {X : Type} [Finite X]

private theorem inter_small {s t : Set X} (hs : s.ncard = 2) (ht : t.ncard = 2)
    (hne : s ≠ t) : (s ∩ t).Subsingleton := by
  apply ncard_le_one_iff_subsingleton.mp
  by_contra! h
  exact hne ((eq_of_subset_of_ncard_le inter_subset_left (by omega)).symm.trans
    (eq_of_subset_of_ncard_le inter_subset_right (by omega)))

/-- Choose two rectangles omitting different row sets so that the complementary
pair omit different column sets. In fact mere coverage suffices. -/
theorem rectangles (A B C : Set X) (U D : X → Set X) (_ha : A.ncard = 4)
    (_hb : B.ncard = 4) (hc : C.ncard = 4)
    (hu : ∀ x ∈ C, U x ⊆ A ∧ (U x).ncard = 2)
    (hd : ∀ x ∈ C, D x ⊆ B ∧ (D x).ncard = 2)
    (cov : ∀ a ∈ A, ∀ b ∈ B, ∃! x, x ∈ C ∧ a ∉ U x ∧ b ∉ D x) :
    ∃ u v w z, C = {u,v,w,z} ∧ (U u ∩ U v).Subsingleton ∧ (D w ∩ D z).Subsingleton := by
  obtain ⟨u, v, w, z, -, -, -, -, -, -, he⟩ := ncard_eq_four.mp hc
  have row (i j k : X) (h : C = {u,i,j,k}) : ¬(U u = U i ∧ U u = U j) := by
    have hm := hu u (by simp [h])
    have hn := hd k (by simp [h])
    obtain ⟨a, ha⟩ := (ncard_pos (s := U u)).mp (by rw [hm.2]; decide)
    obtain ⟨b, hb⟩ := (ncard_pos (s := D k)).mp (by rw [hn.2]; decide)
    obtain ⟨x, ⟨hx, hax, hbx⟩, -⟩ := cov a (hm.1 ha) b (hn.1 hb)
    simp only [h, mem_insert_iff, mem_singleton_iff] at hx
    grind
  have col : ¬(D v = D w ∧ D v = D z) := by
    have hm := hu u (by simp [he])
    have hn := hd v (by simp [he])
    obtain ⟨a, ha⟩ := (ncard_pos (s := U u)).mp (by rw [hm.2]; decide)
    obtain ⟨b, hb⟩ := (ncard_pos (s := D v)).mp (by rw [hn.2]; decide)
    obtain ⟨x, ⟨hx, hax, hbx⟩, -⟩ := cov a (hm.1 ha) b (hn.1 hb)
    simp only [he, mem_insert_iff, mem_singleton_iff] at hx
    grind
  have hw : C = {u,w,v,z} := by rw [he]; ext; simp; tauto
  have hz : C = {u,z,v,w} := by rw [he]; ext; simp; tauto
  have hvz : C = {u,v,z,w} := by rw [he]; ext; simp; tauto
  have hwz : C = {u,w,z,v} := by rw [he]; ext; simp; tauto
  have good : ∃ i j k, C = {u,i,j,k} ∧ U u ≠ U i ∧ D j ≠ D k := by
    have h₁ := row _ _ _ he
    have h₂ := row _ _ _ hvz
    have h₃ := row _ _ _ hwz
    by_cases hv : U u ≠ U v ∧ D w ≠ D z
    · exact ⟨v, w, z, he, hv⟩
    by_cases ht : U u ≠ U w ∧ D v ≠ D z
    · exact ⟨w, v, z, hw, ht⟩
    exact ⟨z, v, w, hz, by grind⟩
  obtain ⟨i, j, k, h, h₁, h₂⟩ := good
  exact ⟨u, i, j, k, h,
    inter_small (hu u (by simp [h])).2 (hu i (by simp [h])).2 h₁,
    inter_small (hd j (by simp [h])).2 (hd k (by simp [h])).2 h₂⟩

/-- Distinct rectangles cannot be nested in both coordinates. -/
theorem rectangles_incomparable (A B C : Set X) (U D : X → Set X) (ha : A.ncard = 4)
    (hb : B.ncard = 4) (_hc : C.ncard = 4)
    (hu : ∀ x ∈ C, U x ⊆ A ∧ (U x).ncard = 2)
    (hd : ∀ x ∈ C, D x ⊆ B ∧ (D x).ncard = 2)
    (cov : ∀ a ∈ A, ∀ b ∈ B, ∃! x, x ∈ C ∧ a ∉ U x ∧ b ∉ D x)
    (x y : X) (hx : x ∈ C) (hy : y ∈ C) (le : U y ⊆ U x) : x = y ∨ ¬ D x ⊆ D y := by
  apply or_iff_not_imp_right.mpr
  intro h
  have d := not_not.mp h
  have hx' : ¬ A ⊆ U x := fun s ↦ by
    have := ncard_le_ncard s
    rw [ha, (hu x hx).2] at this
    contradiction
  have hy' : ¬ B ⊆ D y := fun s ↦ by
    have := ncard_le_ncard s
    rw [hb, (hd y hy).2] at this
    contradiction
  obtain ⟨a, ha', hax⟩ := not_subset.mp hx'
  obtain ⟨b, hb', hby⟩ := not_subset.mp hy'
  exact (cov a ha' b hb').unique ⟨hx, hax, fun h ↦ hby (d h)⟩
    ⟨hy, fun h ↦ hax (le h), hby⟩

assert_standard_axioms rectangles
assert_standard_axioms rectangles_incomparable

end TopologyByExample.FinitePoset.SmallSplitting
