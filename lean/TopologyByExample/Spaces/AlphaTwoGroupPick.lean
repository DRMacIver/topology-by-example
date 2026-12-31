/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoGroupBasic
public import Mathlib.Data.Finset.Max
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Data.Set.Finite.Range

/-!
# Recursion with finite sets of exceptional row labels

Choose a strictly increasing sequence of columns, keeping the newly
discarded labels in disjoint finite blocks. One of the two subsequences
then leaves an ultrafilter-large family untouched.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.RamseyGroup

/-- Dependent recursion, recording an output at each change of state. -/
theorem steps {S Y : Type} (init : S) (P : ℕ → S → Y → S → Prop)
    (h : ∀ n s, ∃ y t, P n s y t) :
    ∃ (y : ℕ → Y) (s : ℕ → S), s 0 = init ∧ ∀ n, P n (s n) (y n) (s (n + 1)) := by
  choose v t ht using h
  let s : ℕ → S := Nat.rec init t
  exact ⟨fun n ↦ v n (s n), s, rfl, fun n ↦ ht n (s n)⟩

/-- The finite set of terms preceding the j-th term. -/
def prior (f : ℕ → ℕ) (j : ℕ) : Finset ℕ := (Finset.range j).image f

theorem prior_mem {f : ℕ → ℕ} {i j : ℕ} (h : i < j) : f i ∈ prior f j :=
  Finset.mem_image.mpr ⟨i, Finset.mem_range.mpr h, rfl⟩

theorem prior_succ (f : ℕ → ℕ) (j : ℕ) : prior f (j + 1) = insert (f j) (prior f j) := by
  rw [prior, prior, Finset.range_add_one, Finset.image_insert]

private theorem avoid_blocks (E : ℕ → Finset ℕ) (h : ∀ i j, i < j → Disjoint (E i) (E j)) :
    ∃ I : Set ℕ, I.Infinite ∧ ∃ R ∈ reserve, ∀ i ∈ I, ∀ t ∈ E i, t ∉ R := by
  let T := {t | ∃ i, t ∈ E (2 * i)}
  rcases reserve.mem_or_compl_mem T with hT | hT
  · refine ⟨range (fun n : ℕ ↦ 2 * n + 1), infinite_range_of_injective
      (by intro i j hij; dsimp at hij; omega), T, hT, ?_⟩
    rintro _ ⟨i, rfl⟩ t ht ⟨j, hj⟩
    rcases lt_or_gt_of_ne (show 2 * i + 1 ≠ 2 * j by omega) with hl | hl
    · exact Finset.disjoint_left.mp (h _ _ hl) ht hj
    exact Finset.disjoint_left.mp (h _ _ hl) hj ht
  refine ⟨range (fun n : ℕ ↦ 2 * n), infinite_range_of_injective
    (by intro i j hij; dsimp at hij; omega), Tᶜ, hT, ?_⟩
  rintro _ ⟨i, rfl⟩ t ht hn
  exact hn ⟨i, ht⟩

/-- Given any earlier finite choices, we may impose an arbitrary lower
bound on each newly discarded label. -/
theorem sparse_choices (P : Finset ℕ → Prop) (h₀ : P ∅) (Q : Finset ℕ → ℕ → Prop)
    (E : Finset ℕ → ℕ → Finset ℕ)
    (h : ∀ s, P s → ∀ b : ℕ, ∃ m, (∀ i ∈ s, i < m) ∧ P (insert m s) ∧
      Q s m ∧ ∀ t ∈ E s m, b < t) :
    ∃ f : ℕ → ℕ, StrictMono f ∧ (∀ j, Q (prior f j) (f j)) ∧
      ∃ I : Set ℕ, I.Infinite ∧ ∃ R ∈ reserve,
        ∀ j ∈ I, ∀ t ∈ E (prior f j) (f j), t ∉ R := by
  let S := {s : Finset ℕ // P s} × ℕ
  let init : S := (⟨∅, h₀⟩, 0)
  let A (_ : ℕ) (s : S) (m : ℕ) (t : S) :=
    t.1.val = insert m s.1.val ∧ s.2 ≤ t.2 ∧ (∀ i ∈ s.1.val, i < m) ∧
      Q s.1.val m ∧ ∀ k ∈ E s.1.val m, s.2 < k ∧ k ≤ t.2
  have hs (n : ℕ) (s : S) : ∃ m t, A n s m t := by
    obtain ⟨m, hm, hp, hq, he⟩ := h s.1.val s.1.property s.2
    obtain ⟨b, hb⟩ := (E s.1.val m).finite_toSet.bddAbove
    exact ⟨m, (⟨_, hp⟩, max s.2 b), rfl, le_max_left _ _, hm, hq, fun k hk ↦
      ⟨he k hk, (hb hk).trans (le_max_right _ _)⟩⟩
  obtain ⟨f, s, hinit, hstep⟩ := steps init A hs
  have heq (j) : prior f j = (s j).1.val := by
    induction j with
    | zero => simp [hinit, init, prior]
    | succ j ih => rw [prior_succ, ih, (hstep j).1]
  have hmono : Monotone (fun j ↦ (s j).2) := monotone_nat_of_le_succ fun j ↦ (hstep j).2.1
  refine ⟨f, fun i j hij ↦ (hstep j).2.2.1 _ ((heq j) ▸ prior_mem hij),
    fun j ↦ by rw [heq]; exact (hstep j).2.2.2.1, ?_⟩
  apply avoid_blocks (fun j ↦ E (prior f j) (f j))
  intro i j hij
  rw [heq, heq]
  refine Finset.disjoint_left.mpr fun k hi hj ↦ ?_
  exact ((hstep j).2.2.2.2 k hj).1.not_ge
    (((hstep i).2.2.2.2 k hi).2.trans (hmono (Nat.succ_le_of_lt hij)))

/-- A label is fixed or eventually exceeds every fixed bound. -/
theorem label_choice (u : Ultrafilter ℕ) (p : ℕ → ℕ) :
    ∃ c, ∀ b : ℕ, ∀ᶠ m in (u : Filter ℕ), p m = c ∨ b < p m := by
  by_cases h : ∃ c, ∀ᶠ m in (u : Filter ℕ), p m = c
  · obtain ⟨c, hc⟩ := h
    exact ⟨c, fun _ ↦ hc.mono fun _ hm ↦ Or.inl hm⟩
  refine ⟨0, fun b ↦ ?_⟩
  have ha (k) : ∀ᶠ m in (u : Filter ℕ), p m ≠ k :=
    Ultrafilter.eventually_not.mpr fun he ↦ h ⟨k, he⟩
  filter_upwards [(eventually_all_finset (Finset.range (b + 1))).mpr fun i _ ↦ ha i] with m hm
  exact Or.inr (lt_of_not_ge fun hn ↦
    hm _ (Finset.mem_range.mpr (Nat.lt_succ_of_le hn)) rfl)

end TopologyByExample.Alpha.RamseyGroup
