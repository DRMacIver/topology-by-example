/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.Requirements
public import Mathlib.Data.Finset.Max

/-!
# Witnessing the allowed patterns

Choose the sets by well-founded recursion on the labels. An increasing
enumeration of an allowed pattern determines a block almost contained in
every one of the sets indexed by that pattern.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

namespace Patterns

variable {κ : Cardinal.{0}} {S : Type} (Q : Patterns κ S) (T : Tower κ)
  {A : Label κ → Set (Ground κ S)}

theorem exists_steps (hr : κ.IsRegular) (hs : #S ≤ κ) :
    ∃ A : Label κ → Set (Ground κ S), ∀ b, Q.Step T A b (A b) := by
  classical
  let fill (b : Label κ) (f : ∀ a, a < b → Set (Ground κ S)) (a) :=
    if h : a < b then f a h else ∅
  let pick (b : Label κ) (B : Label κ → Set (Ground κ S)) :=
    if h : ∀ a < b, T.Avoids a (B a) then (Q.exists_step T hr hs h).choose else ∅
  let step (b : Label κ) (f : ∀ a, a < b → Set (Ground κ S)) := pick b (fill b f)
  let A : Label κ → Set (Ground κ S) := wellFounded_lt.fix step
  have he (b) : A b = pick b (fill b fun a _ ↦ A a) := WellFounded.fix_eq _ _ _
  refine ⟨A, ?_⟩
  intro b
  induction b using (wellFounded_lt : WellFounded ((· < ·) : Label κ → Label κ → Prop)).induction
    with
  | h b ih =>
    let B := fill b fun a _ ↦ A a
    have hb (a) (h : a < b) : B a = A a := dite_eq_left h
    have ht (a) (h : a < b) : T.Avoids a (B a) := by rw [hb a h]; exact (ih a h).avoid
    have hh : Q.Step T B b (A b) := by
      rw [show A b = pick b B from he b]
      simpa only [pick, dite_eq_left ht] using (Q.exists_step T hr hs ht).choose_spec
    refine ⟨hh.include_block, hh.avoid, fun v hv ↦ (hh.exclude v hv).mono ?_⟩
    rintro x ⟨hx, hvx, hn⟩
    exact ⟨hx, fun a ha ↦ (hb a (hv a ha)).symm ▸ hvx a ha, hn⟩

theorem exists_block (h : ∀ b, Q.Step T A b (A b)) {s : S} (p : Finset (Label κ))
    (hs : Q.ok s p) :
    ∃ u : List (Label κ), u.toFinset = p ∧ ∀ a ∈ p, Below κ (T.block s u \ A a) := by
  induction p using Finset.induction_on_max with
  | empty => exact ⟨[], rfl, by simp⟩
  | insert a p ha ih =>
    obtain ⟨u, he, hu⟩ := ih (Q.mono s _ _ (Finset.subset_insert a p) hs)
    subst p
    have hv : u ∈ Past a := fun x hx ↦ ha x (List.mem_toFinset.mpr hx)
    refine ⟨u ++ [a], ?_, ?_⟩
    · ext x
      simp
    · intro b hb
      rcases Finset.mem_insert.mp hb with rfl | hb
      · exact (h b).include_block s u hv hs
      · exact (hu b hb).mono (sdiff_subset_sdiff_left (T.block_prefix s u [a]))

theorem many (hr : κ.IsRegular) (h : ∀ b, Q.Step T A b (A b)) {s : S}
    (p : Finset (Label κ)) (hs : Q.ok s p) :
    κ ≤ #{x : Ground κ S | x.1 = s ∧ ∀ b ∈ p, x ∈ A b} := by
  obtain ⟨u, _, hu⟩ := Q.exists_block T h p hs
  let D (b : p) := T.block s u \ A b
  have hd := below_iUnion hr (show #(↥p) < κ from mk_lt_aleph0.trans_le hr.aleph0_le)
    (f := D) fun b ↦ hu _ b.property
  apply (large_sdiff hr.aleph0_le (T.block_size hr.aleph0_le s u).ge hd).trans
  apply mk_le_mk_of_subset
  rintro _ ⟨⟨x, hx, rfl⟩, hn⟩
  exact ⟨rfl, fun a ha ↦ by_contra fun he ↦
    hn (mem_iUnion.mpr ⟨⟨a, ha⟩, ⟨x, hx, rfl⟩, he⟩)⟩

end Patterns

end TopologyByExample.WeakPPoints
