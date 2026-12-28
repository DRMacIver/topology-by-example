/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.SzentmiklossyFirstCountableLSpace
public import TopologyByExample.Axioms.ProperForcingAxiom

/-!
# Finite blocks for a left-separated sequence

We use the argument of E. Reznichenko, arXiv:2611.04911, Lemma 3.1(a).
A centered family of singletons would yield an uncountable discrete set,
so an antichain gives the required finite blocks.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SelectCp

open SetTheory Szentmiklossy

variable {X : Type} [TopologicalSpace X] [HereditarilyLindelofSpace X]
    {x : OmegaOne → X} {V : OmegaOne → Set X}

private theorem not_ccc (h : PFA) (ho : ∀ a, IsOpen (V a)) (hx : ∀ a, x a ∈ V a)
    (he : ∀ a b, a < b → x a ∉ V b) : ¬ CCC (Cond x V) := by
  classical
  intro hc
  obtain ⟨F, hf, hF⟩ := exists_uncountable_centred_of_martinsAxiom
    (martinsAxiomKappa_alephOne_of_pfa h) hc fun a ↦ ⟨{a}, by simp⟩
  have inj : Injective x := by
    intro a b e
    rcases lt_trichotomy a b with hab | hab | hab
    · exact (he _ _ hab (e.symm ▸ hx b)).elim
    · exact hab
    · exact (he _ _ hab (e ▸ hx a)).elim
  have hn : ¬ (x '' F).Countable :=
    fun h' ↦ hf (countable_of_injective_of_countable_image inj.injOn h')
  obtain ⟨_, ⟨a, ha, rfl⟩, hz⟩ := exists_mem_forall_nhds_uncountable hn
  apply hz _ ((ho a).mem_nhds (hx a))
  refine (countable_singleton (x a)).mono ?_
  rintro _ ⟨hb, b, hb', rfl⟩
  rcases lt_trichotomy b a with hba | rfl | hab
  · exact (he _ _ hba hb).elim
  · rfl
  obtain ⟨p, hp⟩ := hF {a, b} (by simp [Set.insert_subset_iff, ha, hb'])
  exact (p.prop a (hp a (by simp) (by simp)) b (hp b (by simp) (by simp)) hab hb).elim

omit [TopologicalSpace X] [HereditarilyLindelofSpace X] in
private theorem cross {A : Set (Cond x V)} (hA : IsForcingAntichain A)
    {p q : Cond x V} (hp : p ∈ A) (hq : q ∈ A) (hne : p ≠ q)
    {D : Finset OmegaOne} (hd : D ⊆ p.val) (hd' : D ⊆ q.val)
    (hb : ∀ a ∈ p.val \ D, ∀ b ∈ q.val \ D, a < b) :
    ∃ a ∈ p.val \ D, ∃ b ∈ q.val \ D, x b ∈ V a := by
  classical
  by_contra! hn
  refine hA p hp q hq hne ⟨⟨p.val ∪ q.val, ?_⟩, Finset.subset_union_left,
    Finset.subset_union_right⟩
  intro a ha b hb' hab
  by_cases h : a ∈ p.val ∧ b ∈ p.val
  · exact p.prop a h.1 b h.2 hab
  by_cases h' : a ∈ q.val ∧ b ∈ q.val
  · exact q.prop a h'.1 b h'.2 hab
  rcases Finset.mem_union.mp ha with ha | ha
  · have hbp : b ∉ p.val := fun hh ↦ h ⟨ha, hh⟩
    have hbq := (Finset.mem_union.mp hb').resolve_left hbp
    exact hn a (Finset.mem_sdiff.mpr ⟨ha, fun hh ↦ h' ⟨hd' hh, hbq⟩⟩)
      b (Finset.mem_sdiff.mpr ⟨hbq, fun hh ↦ hbp (hd hh)⟩)
  · have hbq : b ∉ q.val := fun hh ↦ h' ⟨ha, hh⟩
    have hbp := (Finset.mem_union.mp hb').resolve_right hbq
    exact (hab.not_gt (hb b (Finset.mem_sdiff.mpr ⟨hbp, fun hh ↦ hbq (hd' hh)⟩)
      a (Finset.mem_sdiff.mpr ⟨ha, fun hh ↦ h ⟨hd hh, hbp⟩⟩))).elim

/-- Reznichenko's finite blocks, with each block enumerated by the same finite type. -/
theorem blocks (h : PFA) (ho : ∀ a, IsOpen (V a)) (hx : ∀ a, x a ∈ V a)
    (he : ∀ a b, a < b → x a ∉ V b) :
    ∃ (m : ℕ) (p : OmegaOne → Fin m → OmegaOne),
      (∀ a b, a < b → ∀ i j, p a i < p b j) ∧
      ∀ a b, a ≤ b → ∃ i j, x (p b j) ∈ V (p a i) := by
  classical
  obtain ⟨A, hA, hn⟩ := not_forall.mp (not_ccc h ho hx he) |>.imp fun _ ↦ not_imp.mp
  have hn' : ¬ (Subtype.val '' A).Countable := fun h' ↦
    hn (countable_of_injective_of_countable_image Subtype.val_injective.injOn h')
  obtain ⟨D, m, P, hi, hP, hd, hm, hb⟩ := exists_delta_block_sequence _ hn'
  choose r hr er using hP
  let e (a) : Fin m ≃ ↥(P a \ D) :=
    (Fintype.equivFinOfCardEq ((Fintype.card_coe _).trans (hm a))).symm
  let p (a) (i : Fin m) := (e a i).val
  have aux (a b : OmegaOne) (hab : a < b) : ∃ i j, x (p b j) ∈ V (p a i) := by
    have ne : r a ≠ r b := fun he' ↦ hab.ne (hi (by rw [← er a, ← er b, he']))
    have hc := cross hA (hr a) (hr b) ne (D := D) (by rw [er]; exact hd a)
      (by rw [er]; exact hd b) (by rw [er, er]; exact hb a b hab)
    rw [er, er] at hc
    obtain ⟨i, hia, j, hjb, hij⟩ := hc
    refine ⟨(e a).symm ⟨i, hia⟩, (e b).symm ⟨j, hjb⟩, ?_⟩
    simpa [p] using hij
  refine ⟨m, p, fun a b hab i j ↦ hb _ _ hab _ (e a i).prop _ (e b j).prop, ?_⟩
  intro a b hab
  rcases hab.eq_or_lt with rfl | hlt
  · obtain ⟨i, -⟩ := aux a _ (lt_succ a)
    exact ⟨i, i, hx _⟩
  exact aux _ _ hlt

end TopologyByExample.OpenProblems.Resolved.SelectCp
