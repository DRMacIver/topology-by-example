/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.Ceiling
public import Mathlib.Data.Finset.Max

/-!
# Simultaneous prefix conditions at an intermediate stage

For each condition take its last good length in an upper word. Smaller cuts are filled
in the length order. This puts a single good prefix above all preceding words while
keeping infinitely many places available.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

namespace Tree

variable {B X I : Type u} [LinearOrder B] [BoundedOrder B] [LinearOrder X]
  [LinearOrder I] [WellFoundedLT I] {T : Tree B X} {κ : Cardinal.{u}}

/-- At an intermediate stage we can meet fewer than κ tests at once. -/
theorem trim_many (hT : T.Treetops κ) (hB : Below B κ)
    (hi : #I < κ) (w : I → Word B X) (hw : ∀ i, w i ∈ T.node)
    (hr : ∀ i, T.Room (w i)) (hc : Chain w)
    (P : Set (Set (Entry X) → Prop)) (hp : #P < κ) (ht : ∀ p ∈ P, Test p)
    (h : ∀ i, ∀ p ∈ P, p (w i).used) :
    ∃ z ∈ T.node, T.Room z ∧ (∀ i, (w i).Prefix z) ∧ ∀ p ∈ P, p z.used := by
  classical
  cases finite_or_infinite I with
  | inl hf =>
    cases isEmpty_or_nonempty I with
    | inl he =>
      obtain ⟨z, hz, hz0⟩ := T.root
      refine ⟨z, hz, T.root_room hz0, isEmptyElim, fun p hP ↦ ?_⟩
      rw [Word.used_root hz0]
      exact (ht p hP).empty
    | inr hn =>
      let := Fintype.ofFinite I
      obtain ⟨j, _, hj⟩ := Finset.univ.exists_max_image (id : I → I) Finset.univ_nonempty
      refine ⟨w j, hw j, hr j, fun i ↦ ?_, h j⟩
      rcases (show i ≤ j from hj i (Finset.mem_univ i)).eq_or_lt with rfl | hij
      · exact .refl _
      exact (hc hij).1
  | inr hinf =>
    have hκ : ℵ₀ < κ := (aleph0_le_mk I).trans_lt hi
    obtain ⟨y, hy, hwy⟩ := hT hi.le w hw hc
    choose e he using fun p : P ↦ T.longest y hy p.val (ht _ p.property)
    let U := insert y.len (range e ∪ T.terminal)
    have hu : #U < κ := by
      apply mk_insert_le.trans_lt
      refine add_lt_of_lt hκ.le ((mk_union_le _ _).trans_lt ?_) (one_lt_aleph0.trans hκ)
      exact add_lt_of_lt hκ.le (mk_range_le.trans_lt hp) (T.terminal_small.trans_lt hκ)
    have hsep : ∀ a ∈ range (fun i ↦ (w i).len), ∀ b ∈ U, a ≤ b := by
      rintro _ ⟨i, rfl⟩ b (rfl | (⟨p, rfl⟩ | hb))
      · exact (hwy i).1
      · apply (he p).2
        exact ⟨(hwy i).1, by rw [Word.trim_used (hwy i)]; exact h i _ p.property⟩
      exact (hr i).before hb
    obtain ⟨b, hb, hb'⟩ := hB _ _ (mk_range_le.trans_lt hi) hu hsep
    have hby : b ≤ y.len := hb' _ (mem_insert _ _)
    refine ⟨y.trim b, T.restrict y hy b hby, ?_, fun i ↦ ?_, fun p hP ↦ ?_⟩
    · apply room_of_before (hby.trans (T.bound y hy))
      exact fun a ha ↦ hb' a (mem_insert_of_mem _ (Or.inr ha))
    · exact Word.prefix_trim (hwy i) (hb _ (mem_range_self i))
    · refine (ht p hP).mono (Word.trim_mono ?_) (he ⟨p, hP⟩).1.2
      exact hb' _ (mem_insert_of_mem _ (Or.inl (mem_range_self _)))

end Tree

end TopologyByExample.CofinalitySpectrum
