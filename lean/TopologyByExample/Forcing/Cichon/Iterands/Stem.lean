/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import TopologyByExample.Forcing.Boolean.Label.Step
public import TopologyByExample.Forcing.Cichon.Preparation.Names

/-!
# Three Boolean-valued orders on finite stems

At a stage of a finite-support iteration a family `s` of names is available.
Labels contain a stem of integers and finitely many guards from `s`. Each new
entry of a stronger label must respect every old guard. At index 0 this means
inclusion in a slalom, at 2 domination, and at 3 disagreement. The random
forcing at index 1 is handled separately.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

namespace TopologyByExample.Forcing.Preparation.Stem

open Cardinal

variable {B : Type u} [CompleteBooleanAlgebra B] {i : Fin 4} {s : Set (RealName B)}

/-- A finite condition with a width restriction for the localization order. -/
@[ext]
structure Label (i : Fin 4) (s : Set (RealName B)) where
  /-- Initial segment of the generic real. -/
  stem : List ℕ
  /-- Names imposing conditions on future entries. -/
  guards : Finset s
  /-- There is room for all the required values at the next slalom stage. -/
  width : i = 0 → guards.card ≤ stem.length

instance : Zero (Label i s) := ⟨⟨[], ∅, by simp⟩⟩

theorem mk_label_le (i : Fin 4) (s : Set (RealName B)) :
    #(Label i s) ≤ max ℵ₀ #s := by
  classical
  have h : Function.Injective (fun a : Label i s => (a.stem, a.guards)) :=
    fun _ _ he => Label.ext (congrArg Prod.fst he) (congrArg Prod.snd he)
  refine (mk_le_of_injective h).trans ?_
  rw [mk_prod, mk_list_eq_aleph0, lift_aleph0, lift_id']
  refine Cardinal.mul_le_of_le (le_max_left _ _) (le_max_left _ _) ?_
  exact (mk_le_of_surjective List.toFinset_surjective).trans (mk_list_le_max _)

/-- The ground test at coordinate n on a guard value k and a proposed entry j. -/
def accepts (i : Fin 4) (n k j : ℕ) : Prop :=
  if i = 0 then k ∈ (slalom n j).val else if i = 2 then k ≤ j else k ≠ j

/-- The Boolean value of the test against one guard. -/
def allowed (i : Fin 4) (n j : ℕ) (x : NatName B) : B :=
  ⨆ k, ⨆ _ : accepts i n k j, x.val k

namespace Label

/-- Read an entry, using zero beyond the end of the stem. -/
def entry (a : Label i s) (n : ℕ) : ℕ := a.stem.getD n 0

/-- The two conditions on an extension independent of the previous generic. -/
def Extends (a b : Label i s) : Prop := b.stem <+: a.stem ∧ b.guards ⊆ a.guards

variable {a b c : Label i s}

theorem Extends.entry_eq (h : a.Extends b) {n : ℕ} (hn : n < b.stem.length) :
    b.entry n = a.entry n := by
  rw [entry, entry, List.getD_eq_getElem?_getD, List.getD_eq_getElem?_getD,
    List.prefix_iff_getElem?.mp h.1 n hn, List.getElem?_eq_getElem hn]

open Classical in
/-- Truth value of a comparison of labels. -/
def compare (a b : Label i s) : B :=
  if a.Extends b then
    ⨅ n ∈ Finset.Ico b.stem.length a.stem.length,
      ⨅ x ∈ b.guards, allowed i n (a.entry n) (x.val n)
  else ⊥

theorem compare_of_not_extends (h : ¬ a.Extends b) : a.compare b = ⊥ :=
  ite_eq_right h

theorem le_compare {v : B} (h : a.Extends b)
    (hv : ∀ n, b.stem.length ≤ n → n < a.stem.length →
      ∀ x ∈ b.guards, v ≤ allowed i n (a.entry n) (x.val n)) :
    v ≤ a.compare b := by
  rw [compare, ite_eq_left h]
  exact le_iInf₂ fun n hn =>
    le_iInf₂ (hv n (Finset.mem_Ico.mp hn).1 (Finset.mem_Ico.mp hn).2)

theorem compare_le {n : ℕ} (hn : b.stem.length ≤ n) (hn' : n < a.stem.length)
    {x : s} (hx : x ∈ b.guards) : a.compare b ≤ allowed i n (a.entry n) (x.val n) := by
  unfold compare
  split
  · exact (iInf₂_le n (Finset.mem_Ico.mpr ⟨hn, hn'⟩)).trans (iInf₂_le x hx)
  · exact bot_le

theorem compare_of_same_stem (h : a.stem = b.stem) (hg : b.guards ⊆ a.guards) :
    a.compare b = ⊤ := by
  refine top_unique (le_compare ⟨h ▸ List.prefix_refl _, hg⟩ ?_)
  intro n hn hn'
  exact (hn'.not_ge (h ▸ hn)).elim

theorem trans (a b c : Label i s) : a.compare b ⊓ b.compare c ≤ a.compare c := by
  by_cases hab : a.Extends b
  swap
  · rw [compare_of_not_extends hab, bot_inf_eq]
    exact bot_le
  by_cases hbc : b.Extends c
  swap
  · rw [compare_of_not_extends hbc, inf_bot_eq]
    exact bot_le
  refine le_compare ⟨hbc.1.trans hab.1, hbc.2.trans hab.2⟩ ?_
  intro n hn hn' x hx
  rcases lt_or_ge n b.stem.length with h | h
  · rw [← hab.entry_eq h]
    exact inf_le_of_right_le (compare_le hn h hx)
  · exact inf_le_of_left_le (compare_le h hn' (hbc.2 hx))

end Label

/-- The localization, dominating and eventually different iterands. -/
def step (i : Fin 4) (s : Set (RealName B)) : Step (Label i s) B where
  rel := Label.compare
  refl _ := Label.compare_of_same_stem rfl (Finset.Subset.refl _)
  trans := Label.trans
  weakest _ := top_unique (Label.le_compare ⟨List.nil_prefix, Finset.empty_subset _⟩
    fun _ _ _ _ hx => (Finset.notMem_empty _ hx).elim)

end TopologyByExample.Forcing.Preparation.Stem
