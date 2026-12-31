/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Section
public import TopologyByExample.Forcing.RandomGuess.Stage
import Mathlib.Tactic.Linarith

/-!
# Refining a finite closed cover by cylinders

On adding a closed set A, assign to it all the cylinders of some fixed
length meeting A. In those cylinders discard the points outside A. The
lost mass tends to zero with the length. Thus, with arbitrarily small
loss, one finite level can determine a covering set for each branch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.MeasuredTrees

open Forcing.PartitionTight Filter Topology

variable {𝒩 : Set (Set ℕ)} {m : Str → ℝ} {A B C : Set Str} {k : ℝ}

/-- Above some level every cone lies in a member of the family. -/
@[expose] def PartitionedBy (C : Set Str) (X : Set (Set Str)) : Prop :=
  ∃ L, ∀ t ∈ C, L ≤ t.length → ∃ A ∈ X, ∀ s ∈ C, t <+: s → s ∈ A

private def trim (A C : Set Str) (j : ℕ) : Set Str :=
  A ∪ {s ∈ C | ∀ t : Str, t <+: s → t.length = j → t ∉ A}

private theorem closed_union (ha : Closed A) (hb : Closed B) : Closed (A ∪ B) :=
  fun _ h _ hs ↦ h.elim (fun ht ↦ Or.inl (ha _ ht _ hs)) (fun ht ↦ Or.inr (hb _ ht _ hs))

private theorem closed_trim (ha : Closed A) (hc : Closed C) (j) : Closed (trim A C j) :=
  closed_union ha fun _ h _ hs ↦ ⟨hc _ h.1 _ hs, fun _ ht ↦ h.2 _ (ht.trans hs)⟩

private theorem exists_trim (hm : IsMass m) (ha : Closed A) (hb : Closed B) (hc : Closed C)
    (h : k < restrict m (B ∪ A ∪ C) []) : ∃ j, k < restrict m (B ∪ trim A C j) [] := by
  classical
  obtain ⟨j, hj⟩ := ((tendsto_restrict hm ha (s := [])).eventually_lt_const
    (show restrict m A [] < restrict m (B ∪ A ∪ C) [] + restrict m A [] - k by linarith)).exists
  let U := {s : Str | ∀ t : Str, t <+: s → t.length ≤ j → t ∈ A}
  have hu : Closed U := fun _ hs _ ht _ ht' ↦ hs _ (ht'.trans ht)
  have h1 : restrict m U [] ≤ sumAt (A.indicator m) [] j := by
    rw [← (isMass_restrict hm hu).sumAt_eq (k := j)]
    refine sumAt_le fun t _ ht ↦ ?_
    by_cases hh : t ∈ U
    · rw [Set.indicator_of_mem (hh t List.prefix_rfl (by simpa using ht.le))]
      exact restrict_le hm
    exact (restrict_le_indicator hm).trans (by
      rw [Set.indicator_of_notMem hh]
      exact Set.indicator_nonneg (fun _ _ ↦ hm.nonneg _) _)
  have h2 : restrict m (B ∪ A ∪ C) [] + restrict m A [] ≤
      restrict m (B ∪ trim A C j) [] + restrict m U [] := by
    refine le_of_tendsto_of_tendsto' ((tendsto_restrict hm
      (closed_union (closed_union hb ha) hc)).add (tendsto_restrict hm ha))
      ((tendsto_restrict hm (closed_union hb (closed_trim ha hc j))).add
        (tendsto_restrict hm hu)) fun n ↦ ?_
    rw [← sumAt_add, ← sumAt_add]
    refine sumAt_le fun s _ _ ↦ ?_
    have hsa (hs : s ∈ A) : s ∈ U := fun _ h _ ↦ ha _ hs _ h
    have hsc (hs : s ∈ C) (ht : s ∉ U) : s ∈ trim A C j := by
      refine Or.inr ⟨hs, fun t h h' ha' ↦ ht fun v hv hv' ↦ ?_⟩
      exact ha _ ha' _ (List.prefix_of_prefix_length_le hv h (hv'.trans_eq h'.symm))
    have hn := hm.nonneg s
    simp only [Set.indicator_apply, Set.mem_union]
    have hat (h : s ∈ A) : s ∈ trim A C j := Or.inl h
    split_ifs <;> grind
  exact ⟨j, by linarith⟩

private theorem PartitionedBy.trim {X : Set (Set Str)} (ha : Closed A)
    (hc : PartitionedBy C X) (j : ℕ) : PartitionedBy (trim A C j) (insert A X) := by
  obtain ⟨L, hL⟩ := hc
  refine ⟨max L j, fun t ht hl ↦ ?_⟩
  by_cases hx : ∃ v : Str, v <+: t ∧ v.length = j ∧ v ∈ A
  · obtain ⟨v, hv, hv', hva⟩ := hx
    refine ⟨A, Set.mem_insert _ _, fun s hs h ↦ ?_⟩
    exact hs.resolve_right fun h' ↦ h'.2 v (hv.trans h) hv' hva
  have hn {s} (h : t <+: s) : s ∉ A := by
    have hj := (le_max_right _ _).trans hl
    exact fun hs ↦ hx ⟨_, List.take_prefix j t, by simp [hj],
      ha _ hs _ ((List.take_prefix j t).trans h)⟩
  obtain ⟨D, hd, h⟩ := hL t (ht.resolve_left (hn List.prefix_rfl)).1 ((le_max_left _ _).trans hl)
  exact ⟨D, Set.mem_insert_of_mem _ hd, fun s hs ht ↦ h s (hs.resolve_left (hn ht)).1 ht⟩

/-- A finite family covers at least the requested mass on a set with a deciding level. -/
theorem exists_partition (h : ArithClosed 𝒩) (hm : IsMass m) {X : Set (Set Str)}
    (hf : X.Finite) (hx : ∀ A ∈ X, Closed A ∧ Ar 𝒩 fun s ↦ s ∈ A)
    (hk : k < restrict m (⋃₀ X) []) :
    ∃ C, Closed C ∧ (Ar 𝒩 fun s ↦ s ∈ C) ∧ PartitionedBy C X ∧ k < restrict m C [] := by
  suffices ∀ B, Closed B → k < restrict m (B ∪ ⋃₀ X) [] →
      ∃ C, Closed C ∧ (Ar 𝒩 fun s ↦ s ∈ C) ∧ PartitionedBy C X ∧
        k < restrict m (B ∪ C) [] by
    simpa using this ∅ (fun _ h ↦ h.elim) (by simpa)
  clear hk
  induction X, hf using Set.Finite.induction_on with
  | empty =>
    intro B _ hk
    exact ⟨∅, fun _ h ↦ h.elim, (Ar.of_iff (R := fun s : Str ↦ s ≠ s) (by arith h) (by simp)),
      ⟨0, fun _ h ↦ h.elim⟩, by simpa using hk⟩
  | @insert A X _ _ ih =>
    intro B hb hk
    obtain ⟨ha, ha'⟩ := hx A (Set.mem_insert _ _)
    obtain ⟨C, hc, hc', hs, h1⟩ := ih (fun a h ↦ hx a (Set.mem_insert_of_mem _ h))
      (B ∪ A) (closed_union hb ha) (by simpa [Set.union_assoc] using hk)
    obtain ⟨j, hj⟩ := exists_trim hm ha hb hc h1
    refine ⟨_, closed_trim ha hc j, ?_, hs.trim ha j, hj⟩
    obtain ⟨P, hp, ep⟩ : ∃ P, Ar 𝒩 P ∧ ∀ s, s ∈ A ↔ P s := ⟨_, ha', fun _ ↦ Iff.rfl⟩
    obtain ⟨Q, hq, eq⟩ : ∃ Q, Ar 𝒩 Q ∧ ∀ s, s ∈ C ↔ Q s := ⟨_, hc', fun _ ↦ Iff.rfl⟩
    simp only [trim, Set.mem_union, Set.mem_ofPred_eq, ep, eq]
    arith h [hp, hq]

end TopologyByExample.MeasuredTrees
