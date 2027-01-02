/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.Cofinite
import TopologyByExample.Theorems.TinyBundle047

/-!
# K-Lusin sets with a partition for each test

Problem 4.1 of Haberl, Szewczak and Zdomskyy, Concentrated sets and
γ-sets in the Miller model (arXiv:2310.03864v2), asks whether a set of
increasing enumerations as below can have size greater than ℵ₁.
A cofinite scale suffices when the bounding number is ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics RowGraphs

/-- Both requirements in Problem 4.1, leaving the size question separate. -/
def ExceedancePartitions (X : Set (ℕ → ℕ)) : Prop :=
  (∀ x ∈ X, StrictMono x) ∧ ∀ f : ℕ → ℕ, StrictMono f →
    {x ∈ X | x ≤ᶠ[atTop] f}.Countable ∧
    ∃ a : ℕ → ℕ, StrictMono a ∧ ∀ x ∈ X, ¬ x ≤ᶠ[atTop] f →
      ∀ᶠ n in atTop, ∃ k ∈ Ico (a n) (a (n + 1)), f k < x k

variable {X : Set (ℕ → ℕ)}

/-- Make a single partition for a countable family of infinite sets. -/
private theorem countable_partition {C : Set (Set ℕ)} (hc : C.Countable)
    (hi : ∀ E ∈ C, E.Infinite) :
    ∃ a : ℕ → ℕ, StrictMono a ∧ ∀ E ∈ C,
      ∀ᶠ n in atTop, ∃ k ∈ Ico (a n) (a (n + 1)), k ∈ E := by
  choose p hp hg using fun (i : C) n ↦ (hi i.val i.property).exists_gt n
  obtain ⟨q, hq⟩ := isEventuallyBounded_of_cardinal_lt (F := range p)
    (mk_range_le.trans_lt (hc.le_aleph0.trans_lt aleph0_lt_boundingNumber))
  let a : ℕ → ℕ := Nat.rec 0 fun _ n ↦ n + q n + 1
  have hs : StrictMono a :=
    strictMono_nat_of_lt_succ fun n ↦ Nat.lt_succ_of_le (Nat.le_add_right _ _)
  refine ⟨a, hs, fun E he ↦ ?_⟩
  let i : C := ⟨E, he⟩
  obtain ⟨m, hm⟩ := eventually_atTop.mp (hq _ (mem_range_self i))
  filter_upwards [eventually_ge_atTop m] with n hn
  have h := hm _ (hn.trans (hs.id_le n))
  exact ⟨_, ⟨(hg i (a n)).le, Nat.lt_succ_of_le (h.trans (Nat.le_add_left _ _))⟩, hp i _⟩

/-- One infinite set of successes suffices except on a countable
subfamily. Insert the infinite exceedance sets of those exceptions. -/
theorem RowGraphs.CofiniteScale.exceedance (h : CofiniteScale X)
    (hb : boundingNumber = ℵ₁) : ExceedancePartitions X := by
  refine ⟨h.2.1, fun f hf ↦ ?_⟩
  obtain ⟨t, -, hu, he⟩ := h.2.2 f hf
  let C := {x ∈ X | ¬ t ≤ᶠ[atTop] x}
  have hc : C.Countable := by
    rw [hb] at he
    exact le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp he)
  refine ⟨hc.mono ?_, ?_⟩
  · rintro x ⟨hx, hxf⟩
    refine ⟨hx, fun ht ↦ ?_⟩
    obtain ⟨N, hN⟩ := eventually_atTop.mp (ht.trans hxf)
    exact hu ((finite_Iio N).subset fun n hn ↦ lt_of_not_ge fun h ↦ hn.not_ge (hN n h))
  let E (x : ℕ → ℕ) := {k | f k < x k}
  have hi (x : ℕ → ℕ) (hxf : ¬ x ≤ᶠ[atTop] f) : (E x).Infinite := by
    intro hfin
    obtain ⟨N, hN⟩ := hfin.bddAbove
    exact hxf ((eventually_gt_atTop N).mono fun k hk ↦ le_of_not_gt fun h' ↦ hk.not_ge (hN h'))
  have hd := ((hc.mono (sep_subset _ (fun x ↦ ¬ x ≤ᶠ[atTop] f))).image E).insert (E t)
  obtain ⟨a, ha, h⟩ := countable_partition hd (by
    rintro _ (rfl | ⟨x, hx, rfl⟩)
    · exact hu
    exact hi x hx.2)
  refine ⟨a, ha, fun x hx hxf ↦ ?_⟩
  by_cases ht : t ≤ᶠ[atTop] x
  · obtain ⟨N, hN⟩ := eventually_atTop.mp ht
    filter_upwards [h _ (mem_insert _ _), eventually_ge_atTop N] with n hn hmn
    obtain ⟨k, hk, hkt⟩ := hn
    exact ⟨k, hk, lt_of_lt_of_le hkt (hN _ ((hmn.trans (ha.id_le n)).trans hk.1))⟩
  exact h _ (.inr ⟨x, ⟨⟨hx, ht⟩, hxf⟩, rfl⟩)

end TopologyByExample.Alpha
