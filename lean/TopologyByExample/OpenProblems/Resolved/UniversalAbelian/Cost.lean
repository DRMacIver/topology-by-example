/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniversalAbelian.Tags
import Mathlib.Tactic

/-!
# The cost of a word on tagged generators

A representation is a finite sum of words from branches. Its cost is
the sum of their seminorms. To bound the cost from below on one branch,
collect all terms on another branch. Its last generator must occur elsewhere
in the sum or in the target word. Move the collected term to that branch
without changing its value or cost and repeat.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.UniversalAbelian

variable {I : Type} [LinearOrder I]

/-- A representation by branches from `S` at the stated cost. -/
inductive Cost (S : Set (Branch I)) : (Tag I →₀ ℤ) → ℝ → Prop
  | zero : Cost S 0 0
  | term (p : Branch I) (hp : p ∈ S) (x : I →₀ ℤ) : Cost S (copyWord p x) (p x)
  | add {x y a b} : Cost S x a → Cost S y b → Cost S (x + y) (a + b)

namespace Cost

variable {S T : Set (Branch I)} {x : Tag I →₀ ℤ} {a : ℝ}

theorem nonneg (h : Cost S x a) : 0 ≤ a := by
  induction h with
  | zero => exact le_rfl
  | term p _ y => exact apply_nonneg p y
  | add _ _ ha hb => exact add_nonneg ha hb

theorem neg (h : Cost S x a) : Cost S (-x) a := by
  induction h with
  | zero => rw [neg_zero]; exact zero
  | term p hp y => simpa only [map_neg, map_neg_eq_map] using term p hp (-y)
  | add _ _ hx hy => rw [neg_add]; exact add hx hy

theorem mono (h : Cost S x a) (hst : S ⊆ T) : Cost T x a := by
  induction h with
  | zero => exact zero
  | term p hp y => exact term p (hst hp) y
  | add _ _ hx hy => exact add hx hy

private theorem finite (h : Cost S x a) : ∃ T : Set (Branch I), T.Finite ∧ Cost T x a := by
  induction h with
  | zero => exact ⟨∅, finite_empty, zero⟩
  | term p _ y => exact ⟨{p}, finite_singleton _, term p rfl y⟩
  | add _ _ hx hy =>
    obtain ⟨s, hs, h⟩ := hx
    obtain ⟨t, ht, k⟩ := hy
    exact ⟨s ∪ t, hs.union ht, add (h.mono subset_union_left) (k.mono subset_union_right)⟩

private theorem occurs (h : Cost S x a) {t : Tag I} (ht : x t ≠ 0) :
    ∃ p ∈ S, t ∈ range (tag p) := by
  induction h with
  | zero => exact (ht rfl).elim
  | term p hp _ => exact ⟨p, hp, tag_mem ht⟩
  | @add x y _ _ _ _ hx hy =>
    by_cases he : x t = 0
    · exact hy (by simpa only [Finsupp.add_apply, he, zero_add] using ht)
    · exact hx he

private theorem collect {q : Branch I} (h : Cost (insert q S) x a) :
    ∃ w y b, Cost S y b ∧ x = copyWord q w + y ∧ q w + b ≤ a := by
  induction h with
  | zero => exact ⟨0, 0, 0, zero, by simp, by simp⟩
  | term p hp v =>
    rcases hp with he | hp
    · subst p
      exact ⟨v, 0, 0, zero, by simp, by simp⟩
    · exact ⟨0, _, _, term p hp v, by simp, by simp⟩
  | add _ _ hx hy =>
    obtain ⟨w, v, b, hv, rfl, hb⟩ := hx
    obtain ⟨w', v', b', hv', rfl, hb'⟩ := hy
    refine ⟨w + w', _, _, add hv hv', ?_, ?_⟩
    · rw [map_add, add_add_add_comm]
    · apply le_trans _ (add_le_add hb hb')
      rw [add_add_add_comm (q w)]
      exact add_le_add_left (map_add_le_add q w w') _

private theorem replace {p q : Branch I} {z : I →₀ ℤ} (h : Cost (insert q S) (copyWord p z) a)
    (hp : p ∈ S) : ∃ b ≤ a, Cost S (copyWord p z) b := by
  obtain ⟨w, y, b, hy, he, hb⟩ := collect h
  by_cases hw : w = 0
  · subst w
    simp only [map_zero, zero_add] at he hb
    exact ⟨b, hb, he.symm ▸ hy⟩
  have hs := Finsupp.support_nonempty_iff.mpr hw
  let i := w.support.max' hs
  have hi : copyWord q w (tag q i) ≠ 0 := by
    rw [copy_apply]
    exact Finsupp.mem_support_iff.mp (Finset.max'_mem _ hs)
  have hit : ∃ r ∈ S, tag q i ∈ range (tag r) := by
    by_cases ht : y (tag q i) = 0
    · exact ⟨p, hp, tag_mem (by rw [he, Finsupp.add_apply, ht, add_zero]; exact hi)⟩
    · exact hy.occurs ht
  obtain ⟨r, hr, htag⟩ := hit
  obtain ⟨hwr, hrw⟩ := last_tag (x := w) (fun j hj ↦ Finset.le_max' _ j hj) htag
  rw [hrw] at hb
  exact ⟨_, hb, by rw [he, hwr]; exact add (term r hr w) hy⟩

private theorem single {p : Branch I} (h : Cost {p} x a) :
    ∃ w, x = copyWord p w ∧ p w ≤ a := by
  induction h with
  | zero => exact ⟨0, by simp, by simp⟩
  | term q hq v =>
    obtain rfl : q = p := hq
    exact ⟨v, rfl, le_rfl⟩
  | add _ _ hx hy =>
    obtain ⟨u, rfl, hu⟩ := hx
    obtain ⟨v, rfl, hv⟩ := hy
    exact ⟨u + v, (map_add _ _ _).symm, (map_add_le_add p _ _).trans (add_le_add hu hv)⟩

private theorem lower {p : Branch I} {z : I →₀ ℤ} (hs : S.Finite)
    (h : Cost (insert p S) (copyWord p z) a) : p z ≤ a := by
  induction S, hs using Set.Finite.induction_on generalizing a with
  | empty =>
    rw [show insert p (∅ : Set _) = {p} by ext; simp] at h
    obtain ⟨w, hw, ha⟩ := single (p := p) h
    rw [copy_injective p hw]
    exact ha
  | @insert q s _ _ ih =>
    rw [Set.insert_comm] at h
    obtain ⟨b, hb, h'⟩ := replace h (mem_insert _ _)
    exact (ih h').trans hb

/-- Every representation of a word from one branch costs at least its seminorm. -/
theorem bound {p : Branch I} {z : I →₀ ℤ} (h : Cost S (copyWord p z) a) : p z ≤ a := by
  obtain ⟨T, ht, hT⟩ := h.finite
  exact lower ht (hT.mono (subset_insert _ _))

end Cost
end TopologyByExample.OpenProblems.Resolved.UniversalAbelian
