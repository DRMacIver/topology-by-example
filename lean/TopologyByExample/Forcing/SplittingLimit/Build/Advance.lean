/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Seeds

/-!
# The next frame of the inverse system

At the new level the forks over a lower level are exactly its previous forks
and the projection of the point split. In particular they still form a countable set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {a b c H H' s P x t : ZFSet.{u}}

/-- Adding a final value to a table. -/
theorem append_value {A B y : ZFSet.{u}} (ha : A ∈ V) (hb : B ∈ V) (hH : H ∈ V)
    (hv : ∀ b ∈ A, apply H b ∈ B) (hy : y ∈ B) :
    ∃ H' ∈ V, ZFSet.IsFunc (insert A A) B H' ∧
      (∀ b ∈ A, apply H' b = apply H b) ∧ apply H' A = y := by
  have hym := trans hb hy
  let P := fun b z ↦ (b ∈ A → z = apply H b) ∧ (b = A → z = y)
  have hh : ∀ b ∈ insert A A, ∃ z ∈ B, P b z := by
    intro b h
    rcases ZFSet.mem_insert_iff.mp h with rfl | h
    · exact ⟨y, hy, fun h ↦ (ZFSet.mem_irrefl _ h).elim, fun _ ↦ rfl⟩
    exact ⟨_, hv b h, fun _ ↦ rfl, fun he ↦ (ZFSet.mem_irrefl A (he ▸ h)).elim⟩
  obtain ⟨H', hm, hg, hs⟩ := exists_selector_of_definable (succ_ordinal_mem ha) hb
    (P := P) (by unfold P; zfdef) hh
  exact ⟨H', hm, hg, fun b h ↦ (hs _ (before_last h)).1 h, (hs _ (last A)).2 rfl⟩

namespace Frame

variable (h : Frame V a H)

include h

theorem next_fork (hs : s ∈ apply H a) (hb : b ∈ insert a a) :
    Fork (forkAt V a (apply H a) s P) b t ↔
      Fork (apply H a) b t ∨ s ∩ b = t := by
  have hl := h.below hb
  constructor
  · rintro ⟨x, hx, y, hy, he, he', hn⟩
    by_cases heq : x ∩ a = y ∩ a
    · right
      have hx' : x ∩ a = s :=
        Classical.byContradiction fun hd ↦ hn (forkAt_unique h.am hx hy heq hd)
      exact (cut_eq hx' hl).symm.trans he
    exact .inl ⟨_, forkAt_down hx, _, forkAt_down hy,
      (cut_cut hl).trans he, (cut_cut hl).trans he', heq⟩
  rintro (⟨x, hx, y, hy, he, he', hn⟩ | rfl)
  · obtain ⟨z, hz, hz'⟩ := forkAt_onto h.am h.top s P hx
    obtain ⟨w, hw, hw'⟩ := forkAt_onto h.am h.top s P hy
    exact ⟨z, hz, w, hw, (cut_eq hz' hl).trans he, (cut_eq hw' hl).trans he',
      fun hh ↦ hn (hz'.symm.trans (hh ▸ hw'))⟩
  exact (forkAt_splits h.am h.top hs P).lower hl

theorem extend (hs : s ∈ apply H a) (hp : P ∈ V) (hl : Local V a (apply H a) s P) :
    ∃ H', Frame V (insert a a) H' ∧ (∀ b ∈ insert a a, apply H' b = apply H b) ∧
      apply H' (insert a a) = forkAt V a (apply H a) s P := by
  let L := forkAt V a (apply H a) s P
  have hc := forkAt_closed h.am h.top hl
  have hm := forkAt_mem h.am h.km (trans h.km hs) hp
  have hi := succ_mem_aleph1 h.small
  have ha := succ_ordinal_mem h.am
  have hv := level_of_subset hi hm hc.1
  obtain ⟨H', hH, hg, he, he'⟩ := append_value ha levels_mem h.mem
    (fun _ hb ↦ apply_mem_codomain h.graph hb) hv
  have hdown (b) (hb : b ∈ insert a a) (x) (hx : x ∈ L) : x ∩ b ∈ apply H b := by
    rw [← cut_cut (x := x) (h.below hb)]
    exact h.drop hb (forkAt_down hx)
  have hs' (x) (hx : x ∈ L) : x ⊆ insert a a :=
    ((mem_powersetIn ha).mp (hc.1 hx)).2
  refine ⟨H', ⟨hi, hH, hg, ?_, ?_, ?_, ?_, ?_⟩, he, he'⟩
  · rw [he _ (zero_up_to h.ord)]
    exact h.root
  · intro b hb
    rcases ZFSet.mem_insert_iff.mp hb with rfl | hb
    · rwa [he']
    rw [he _ hb]
    exact h.closed _ hb
  · intro b hb c hc' hbc
    rcases ZFSet.mem_insert_iff.mp hc' with rfl | hc'
    · rw [he']
      rcases ZFSet.mem_insert_iff.mp hb with rfl | hb
      · rw [he']
        exact fun x hx ↦ by rwa [cut_self (hs' x hx)]
      rw [he _ hb]
      exact hdown _ hb
    have hb' := mem_up_to h.ord ((isOrdinal_insert_self (isOrdinal_insert_self h.ord)).mem hb)
      (fun _ hx ↦ h.below hc' (hbc hx))
    rw [he _ hb', he _ hc']
    exact h.down _ hb' _ hc' hbc
  · intro b hb c hc' hbc
    rcases ZFSet.mem_insert_iff.mp hc' with rfl | hc'
    · rw [he']
      rcases ZFSet.mem_insert_iff.mp hb with rfl | hb
      · rw [he']
        exact fun x hx ↦ ⟨x, hx, cut_self (hs' _ hx)⟩
      rw [he _ hb]
      intro x hx
      obtain ⟨y, hy, hy'⟩ := h.project hb hx
      obtain ⟨z, hz, hz'⟩ := forkAt_onto h.am h.top s P hy
      exact ⟨z, hz, (cut_eq hz' (h.below hb)).trans hy'⟩
    have hb' := mem_up_to h.ord ((isOrdinal_insert_self (isOrdinal_insert_self h.ord)).mem hb)
      (fun _ hx ↦ h.below hc' (hbc hx))
    rw [he _ hb', he _ hc']
    exact h.onto _ hb' _ hc' hbc
  intro b hb
  rcases ZFSet.mem_insert_iff.mp hb with rfl | hb
  · have heq : forked H' (insert a a) (insert a a) = ∅ := by
      ext x
      rw [mem_forked, he']
      exact iff_of_false (fun h ↦ fork_self hs' h.2) (ZFSet.notMem_empty _)
    rw [heq]
    exact isCountableIn_empty
  have hb' := h.at_mem hb
  refine isCountableIn_of_subset (forked_mem hH ha hb')
    (insert_mem (inter_mem (trans h.km hs) hb') (forked_mem h.mem h.am hb')) ?_
    (isCountableIn_insert (inter_mem (trans h.km hs) hb') (forked_mem h.mem h.am hb')
      (h.forks _ hb))
  intro x hx
  rw [mem_forked, he _ hb, he'] at hx
  exact ZFSet.mem_insert_iff.mpr (((h.next_fork hs hb).mp hx.2).elim
    (fun hf ↦ .inr (mem_forked.mpr ⟨hx.1, hf⟩)) fun ht ↦ .inl ht.symm)

end Frame

end TopologyByExample.Forcing.SplittingLimit.Build
