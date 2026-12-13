/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0809.Blocks
public import TopologyByExample.OpenProblems.Solutions.TbeOp0809.Tails

/-!
# Countable hitting sets for prescribed probes

Each recursion step remembers the current block together with a countable set of
exceptions. After the recursion we keep an uncountable set of stages with the same
kind of exception bound.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0809

open Set Metric Topology TopologicalSpace Function

noncomputable section


variable {X : Type} [MetricSpace X] {f : Spaced O X}

/-- Pairwise disjoint sets simultaneously splitting all specified large sets. -/
theorem split_many (P : O → Set O) (h : ∀ i, ¬(P i).Countable) :
    ∃ S : O → Set O, Pairwise (fun i j ↦ Disjoint (S i) (S j)) ∧
      ∀ i j, ¬(S i ∩ P j).Countable := by
  obtain ⟨e⟩ := repeat_requests
  let label (t : O) := (e t).1
  let task (t : O) := (e (e t).2).1
  obtain ⟨a, ha⟩ := select (fun i : O ↦ {i}) (fun _ ↦ countable_singleton _)
    (fun t N i ↦ i ∈ P (task t) ∧ i ∉ N) (fun t _ hn ↦ fresh (h (task t)) hn)
  have ne {i j} (hij : i < j) : a i ≠ a j :=
    fun he ↦ (ha j).2 (mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨hij, he.symm⟩⟩)
  have ai : Injective a := by
    intro i j he
    exact le_antisymm (le_of_not_gt fun h ↦ ne h he.symm) (le_of_not_gt fun h ↦ ne h he)
  let S (i : O) := a '' {t | label t = i}
  refine ⟨S, ?_, ?_⟩
  · intro i j hn
    apply disjoint_left.mpr
    rintro _ ⟨k, hk, rfl⟩ ⟨l, hl, he⟩
    exact hn ((show label k = i from hk).symm.trans ((ai he) ▸ (show label l = j from hl)))
  · intro i j hc
    let t (k : O) := e.symm (i, e.symm (j, k))
    have inj : Injective t := by
      intro k l hk
      exact (Prod.mk.inj (e.symm.injective (Prod.mk.inj (e.symm.injective hk)).2)).2
    apply many_range (ai.comp inj)
    apply Countable.mono _ hc
    rintro _ ⟨k, rfl⟩
    refine ⟨⟨t k, ?_, rfl⟩, ?_⟩
    · simp [t, label]
    · simpa [t, task] using (ha (t k)).1

/-- One of countably many labels occurs uncountably often. -/
theorem thin {J : Type} [Countable J] (label : O → J) :
    ∃ a : O → O, Injective a ∧ ∀ i j, label (a i) = label (a j) := by
  obtain ⟨j, hj⟩ : ∃ j, ¬{i | label i = j}.Countable := by
    by_contra! h
    apply not_countable_univ (α := O)
    apply Countable.mono _ (countable_iUnion h)
    exact fun i _ ↦ mem_iUnion.mpr ⟨label i, rfl⟩
  obtain ⟨a, ha, h⟩ := many hj
  exact ⟨a, ha, fun i k ↦ (show label (a i) = j from h i).trans
    (show label (a k) = j from h k).symm⟩

/-- Extract a countably infinite block within a prescribed part of a probe. -/
theorem choose_block (p : Probe X) (S : Set O) (h : (near f p ∩ S).Infinite) :
    ∃ b : Block f, b.p = p ∧ b.B ⊆ S := by
  let a := Set.Infinite.natEmbedding _ h
  let g (n : ℕ) := (a n).val
  have hs : range g ⊆ near f p ∩ S := by
    rintro _ ⟨n, rfl⟩
    exact (a n).property
  exact ⟨⟨p, range g, infinite_range_of_injective (Subtype.val_injective.comp a.injective),
    countable_range g, hs.trans inter_subset_left⟩, rfl, hs.trans inter_subset_right⟩

private theorem local_block (hn : WNormal X) (q : Probe X) (S : Set O)
    (h : ¬(S ∩ near f q).Countable) (k : ¬(near f q \ S).Countable) :
    ∃ b : Block f, Disjoint (trace f b.p) (trace f q)ᶜ ∧
      ((b.B ⊆ S ∧ (trace f b.p \ S).Countable) ∨ (trace f b.p).Countable) := by
  let M := (trace f q)ᶜ
  let R := S \ M
  have split : Split f M R := by
    refine ⟨fun hc ↦ h (Countable.mono ?_ hc), disjoint_sdiff_left, ?_,
      Or.inr ⟨q, disjoint_compl_right, fun hc ↦ k (Countable.mono ?_ hc)⟩⟩
    · exact fun _ hi ↦ ⟨hi.1, fun hm ↦ hm (near_sub _ _ hi.2)⟩
    · intro hc
      apply k
      apply Countable.mono _ hc
      exact fun _ hi hh ↦ hh.elim (fun hm ↦ hm (near_sub _ _ hi.1)) (fun hr ↦ hi.2 hr.1)
    · exact fun _ hi ↦ ⟨hi.1, fun hr ↦ hi.2 hr.1⟩
  by_cases hl : LargeProbe f M R
  · obtain ⟨p, hd, hc, hp⟩ := hl
    have cs : (trace f p \ S).Countable :=
      Countable.mono (sdiff_subset_sdiff Subset.rfl sdiff_subset) hc
    have hi : (near f p ∩ S).Infinite := by
      intro hf
      apply hp
      apply Countable.mono _ (cs.union hf.countable)
      intro i hi
      by_cases hs : i ∈ S
      · exact Or.inr ⟨hi, hs⟩
      · exact Or.inl ⟨near_sub _ _ hi, hs⟩
    obtain ⟨b, rfl, hb⟩ := choose_block p S hi
    exact ⟨b, hd, Or.inl ⟨hb, cs⟩⟩
  · obtain ⟨p, hd, hc, hi, _⟩ :=
      tails_test hn split hl ∅ countable_empty (fun _ ↦ ∅) (fun _ ↦ countable_empty)
    exact ⟨⟨p, near f p, hi, Countable.mono (near_sub _ _) hc, Subset.rfl⟩, hd, Or.inr hc⟩

/-- A countable set hits every enlarged ball if all the inner traces are uncountable. -/
theorem cover (hn : WNormal X) (q : O → Probe X)
    (h : ∀ j, ¬(near f (q j)).Countable) :
    ∃ N : Set O, N.Countable ∧ ∀ j, ∃ k ∈ N, k ∈ trace f (q j) := by
  classical
  by_contra! hmiss
  obtain ⟨S, hs, hparts⟩ := split_many _ h
  let J := {z : Block f × Set O // z.2.Countable}
  let P (i : O) (N : Set O) (z : J) :=
    Disjoint (trace f z.val.1.p) N ∧ z.val.1.B ⊆ z.val.2 ∧
      ((z.val.1.B ⊆ S i ∧ trace f z.val.1.p \ S i ⊆ z.val.2) ∨
        trace f z.val.1.p ⊆ z.val.2)
  have step (i : O) (N : Set O) (hc : N.Countable) : ∃ z, P i N z := by
    obtain ⟨j, hj⟩ := hmiss N hc
    obtain ⟨k, hk⟩ := exists_ne i
    have hlarge : ¬(near f (q j) \ S i).Countable := by
      intro h'
      apply hparts k j
      apply Countable.mono _ h'
      exact fun _ hm ↦ ⟨hm.2, disjoint_left.mp (hs hk) hm.1⟩
    obtain ⟨b, hd, hb⟩ := local_block hn _ _ (hparts i j) hlarge
    have dn : Disjoint (trace f b.p) N := hd.mono_right (fun _ hy ↦ hj _ hy)
    rcases hb with ⟨hsub, he⟩ | he
    · exact ⟨⟨(b, b.B ∪ (trace f b.p \ S i)), b.small.union he⟩, dn, subset_union_left,
        Or.inl ⟨hsub, subset_union_right⟩⟩
    · exact ⟨⟨(b, trace f b.p), he⟩, dn, b.hit.trans (near_sub _ _), Or.inr Subset.rfl⟩
  obtain ⟨z, hz⟩ := select (fun j : J ↦ j.val.2) (fun j ↦ j.property) P step
  let C (i : O) := (z i).val.1
  let E (i : O) := (z i).val.2
  obtain ⟨a, ha, eq⟩ := thin (fun i ↦ decide ((C i).B ⊆ S i))
  apply no_blocks hn (fun i ↦ C (a i))
  intro i j hij
  apply disjoint_left.mpr
  intro k hk hj
  have prev {m n : O} (hlt : m < n) {w : O} (hw : w ∈ trace f (C n).p) : w ∉ E m :=
    fun h ↦ disjoint_left.mp (hz n).1 hw (mem_iUnion.mpr ⟨m, mem_iUnion.mpr ⟨hlt, h⟩⟩)
  rcases lt_or_gt_of_ne (ha.ne hij) with hlt | hlt
  · apply prev hlt (near_sub _ _ ((C (a j)).hit hj))
    rcases (hz (a i)).2.2 with ⟨sub, hx⟩ | hx
    · have sub' : (C (a j)).B ⊆ S (a j) :=
        of_decide_eq_true ((eq i j).symm.trans (decide_eq_true sub))
      exact hx ⟨hk, fun h' ↦ disjoint_left.mp (hs (ha.ne hij)) h' (sub' hj)⟩
    · exact hx hk
  · exact prev hlt hk ((hz (a j)).2.1 hj)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0809
