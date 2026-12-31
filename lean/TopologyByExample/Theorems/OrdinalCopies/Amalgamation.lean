/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalCopies.Hull
import Mathlib.Data.Set.Card

/-!
# Amalgamation below a marked support

Given a condition in a prescribed dense set, retain its initial segment
strictly below the marked support. The tuple of the remaining points
is attainable by successively choosing from large sets. We can therefore
replace these points by a tuple inside the required window, recorded by
the support. The new labels fit immediately below the marked one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Order

namespace TopologyByExample.OrdinalCopies

open SetTheory

namespace Guide

variable {Y : Type} [TopologicalSpace Y] [CountablyCompactSpace Y] {D : Guide Y}

open Token

namespace Chain

/-- Concatenate two chains when all labels of the second chain come
above the labels of the first. -/
def append (p q : D.Chain)
    (h : ∀ a ∈ p.val, ∀ b ∈ q.val, a.atoms ⊆ b.base.val) : D.Chain where
  val := p.val ∪ q.val
  finite := p.finite.union q.finite
  uniq := by
    rintro a (ha | ha) b (hb | hb) he
    · exact p.uniq ha hb he
    · exact ((Label.lt_of_atoms (h a ha b hb)).ne he).elim
    · exact ((Label.lt_of_atoms (h b hb a ha)).ne he.symm).elim
    · exact q.uniq ha hb he
  nested := by
    rintro a (ha | ha) b (hb | hb) hab
    · exact p.nested a ha b hb hab
    · exact h a ha b hb
    · exact (hab.not_ge (Label.lt_of_atoms (h b hb a ha)).le).elim
    · exact q.nested a ha b hb hab

theorem le_append (p q : D.Chain)
    (h : ∀ a ∈ p.val, ∀ b ∈ q.val, a.atoms ⊆ b.base.val) : p ≤ p.append q h := by
  refine ⟨subset_union_left, ?_⟩
  rintro b (hb | hb) hn a ha
  · exact (hn hb).elim
  · exact (ha.2.1.not_ge (Label.lt_of_atoms (h a ha.1 b hb)).le).elim

/-- A chain with a single mark. -/
def single (a : D.Label) : D.Chain where
  val := {a}
  finite := finite_singleton a
  uniq := fun _ x _ y _ ↦ (mem_singleton_iff.mp x).trans (mem_singleton_iff.mp y).symm
  nested := by
    rintro b (rfl : b = a) c (rfl : c = b) h
    exact (lt_irrefl _ h).elim

theorem top (p : D.Chain) (a : D.Label) (h : p.atoms ⊆ a.base.val) :
    ∃ q : D.Chain, p ≤ q ∧ a ∈ q.val := by
  have hp : ∀ b ∈ p.val, ∀ c ∈ (single a).val, b.atoms ⊆ c.base.val := by
    rintro b hb c (rfl : c = a)
    exact p.atoms_spec.mp h b hb
  exact ⟨p.append _ hp, p.le_append _ hp, Or.inr rfl⟩

/-- Restrict a chain to a subfamily of its labels. -/
def cut (p : D.Chain) (f : D.Label → Prop) : D.Chain where
  val := {a ∈ p.val | f a}
  finite := p.finite.subset fun _ h ↦ h.1
  uniq := p.uniq.mono fun _ h ↦ h.1
  nested := fun a ha b hb ↦ p.nested a ha.1 b hb.1

/-- Each finite chain can be listed in increasing order. -/
theorem sorted (p : D.Chain) :
    ∃ L : List D.Label, p.val = {a | a ∈ L} ∧ L.Pairwise (fun a b ↦ a.ht < b.ht) := by
  suffices ∀ S ⊆ p.val, S.Finite → ∃ L : List D.Label, S = {a | a ∈ L} ∧
      L.Pairwise (fun a b ↦ a.ht < b.ht) from this p.val Subset.rfl p.finite
  intro S hs hf
  generalize hn : S.ncard = n
  induction n using Nat.strong_induction_on generalizing S with
  | ind n ih =>
    rcases S.eq_empty_or_nonempty with h | h
    · exact ⟨[], by simpa using h, .nil⟩
    obtain ⟨b, hb, hm⟩ := Set.exists_min_image S Label.ht hf h
    have hss : S \ {b} ⊂ S := ⟨sdiff_subset, fun h ↦ (h hb).2 rfl⟩
    obtain ⟨L, hL, ho⟩ := ih _ ((ncard_lt_ncard hss hf).trans_eq hn) _
      (hss.1.trans hs) (hf.subset hss.1) rfl
    refine ⟨b :: L, ?_, List.pairwise_cons.mpr ⟨?_, ho⟩⟩
    · ext a
      simp only [Set.mem_ofPred_eq, List.mem_cons]
      have hh : a ∈ L ↔ a ∈ S \ {b} := Set.ext_iff.mp hL.symm a
      rw [hh]
      exact ⟨fun ha ↦ or_iff_not_imp_left.mpr fun hn ↦ ⟨ha, hn⟩,
        fun ha ↦ ha.elim (fun he ↦ he.symm ▸ hb) And.left⟩
    · intro c hc
      have hh : c ∈ S \ {b} := hL.symm ▸ hc
      exact lt_of_le_of_ne (hm _ hh.1) fun he ↦ hh.2 (p.uniq (hs hh.1) (hs hb) he.symm)

/-- The initial segment below a specified height. -/
def lower (p : D.Chain) (a : D.Label) := p.cut fun b ↦ b.ht < a.ht

/-- The final segment beginning at a specified height. -/
def upper (p : D.Chain) (a : D.Label) := p.cut fun b ↦ a.ht ≤ b.ht

theorem lower_atoms {p : D.Chain} {a : D.Label} (ha : a ∈ p.val) :
    (p.lower a).atoms ⊆ a.base.val :=
  (p.lower a).atoms_spec.mpr fun b hb ↦ p.nested b hb.1 a ha hb.2

theorem upper_atoms {p : D.Chain} {a b : D.Label} (ha : a ∈ p.val)
    (hb : b ∈ (p.upper a).val) : a.base.val ⊆ b.base.val := by
  rcases hb.2.eq_or_lt with he | hl
  · exact (p.uniq ha hb.1 he) ▸ Subset.rfl
  · exact Label.base_mono (p.nested _ ha _ hb.1 hl)

theorem good_of_list (p : D.Chain) {L : List D.Label}
    (hs : ∀ a ∈ L, a ∈ p.val) (ho : L.Pairwise (fun a b ↦ a.ht < b.ht))
    {T : Set (List Y)} (ht : ∀ a ∈ L, tree T ∈ a.base.val)
    (hm : L.map Label.x ∈ T) : D.good L.length T := by
  induction L generalizing T with
  | nil => exact hm
  | cons a L ih =>
    have he := List.pairwise_cons.mp ho
    refine a.base.large_of_good (ht a List.mem_cons_self) _ ?_
    refine ih (fun b hb ↦ hs b (List.mem_cons_of_mem _ hb)) he.2 ?_ hm
    intro b hb
    have hb' := List.mem_cons_of_mem a hb
    exact b.base.tree_mem (ht b hb') (Label.x_mem
      (p.nested a (hs a List.mem_cons_self) b (hs b hb') (he.1 b hb)))

theorem good_of_split {p : D.Chain} {a : D.Label} {E : Set D.Chain}
    (ha : a ∈ p.val) (he : p ∈ E) (hr : Records a.base E) :
    ∃ k, D.good k (tuples E (p.lower a)) := by
  obtain ⟨L, hL, ho⟩ := (p.upper a).sorted
  have hl : ∀ b ∈ L, b ∈ (p.upper a).val := fun _ h ↦ hL.symm ▸ h
  refine ⟨L.length, p.good_of_list (fun b h ↦ (hl b h).1) ho (fun b h ↦
    upper_atoms ha (hl b h) (hr.tree_mem (lower_atoms ha))) ?_⟩
  refine ⟨p, he, L, ?_, fun b hb c hc ↦ hb.2.trans_le (hl c hc).2, ho, rfl⟩
  rw [← hL]
  ext x
  exact ⟨fun h ↦ (lt_or_ge x.ht a.ht).imp (And.intro h) (And.intro h),
    fun h ↦ h.elim And.left And.left⟩

theorem amalgamate {p r : D.Chain} {a : D.Label} (ha : a ∈ p.val)
    (hr : r.atoms ⊆ a.base.val) {t : List Y} (ht : realizes (p.lower a) t r)
    (hw : ∀ y ∈ t, y ∈ p.window a) : Compatible p r := by
  have h : ∀ b ∈ r.val, ∀ c ∈ (p.upper a).val, b.atoms ⊆ c.base.val :=
    fun b hb _ hc ↦ (r.atoms_spec.mp hr b hb).trans (upper_atoms ha hc)
  obtain ⟨L, hL, hlo, _, rfl⟩ := ht
  refine ⟨r.append _ h, ⟨?_, ?_⟩, r.le_append _ h⟩
  · intro b hb
    rcases lt_or_ge b.ht a.ht with hl | hg
    · exact Or.inl (hL.symm ▸ Or.inl ⟨hb, hl⟩)
    · exact Or.inr ⟨hb, hg⟩
  · rintro b (hb | hb) hn c hc
    · have hm : b ∈ L := (hL ▸ hb : b ∈ (p.lower a).val ∪ {z | z ∈ L}).resolve_left
        (fun h ↦ hn h.1)
      have hba := Label.lt_of_atoms (r.atoms_spec.mp hr b hb)
      have he : c = a := p.uniq hc.1 ha ((hc.2.2 a ha hba).antisymm <|
        le_of_not_gt fun hca ↦ hc.2.1.not_ge (hlo c ⟨hc.1, hca⟩ b hm).le)
      rw [he]
      exact hw _ (List.mem_map_of_mem hm)
    · exact (hn hb.1).elim

end Chain

theorem choose_tuple (M : D.Support) {T : Set (List Y)} (ht : tree T ∈ M.val)
    (n : ℕ) (h : D.good n T) {V : Set Y} (hv : IsOpen V) (hm : M.point ∈ V) :
    ∃ t ∈ T, ∀ y ∈ t, pt y ∈ M.val ∧ y ∈ V := by
  induction n generalizing T with
  | zero => exact ⟨[], h, by simp⟩
  | succ n ih =>
    obtain ⟨y, hy, hyv, hgood⟩ := M.choose_good ht n h hv hm
    obtain ⟨t, hmem, ht'⟩ := ih (M.tree_mem ht hy) hgood
    exact ⟨y :: t, hmem, List.forall_mem_cons.mpr ⟨⟨hy, hyv⟩, ht'⟩⟩

theorem compatible_record {p : D.Chain} {a : D.Label} {E : Set D.Chain}
    (ha : a ∈ p.val) (he : p ∈ E) (hr : Records a.base E) :
    ∃ r ∈ E, r.atoms ⊆ a.base.val ∧ Compatible p r := by
  obtain ⟨n, hn⟩ := Chain.good_of_split ha he hr
  obtain ⟨t, ht, hm⟩ := choose_tuple a.base (hr.tree_mem (Chain.lower_atoms ha))
    n hn (p.open_window a) (p.mem_window a)
  obtain ⟨r, h₁, h₂, h₃⟩ := hr.witness (Chain.lower_atoms ha) ht fun y h ↦ (hm y h).1
  exact ⟨r, h₁, h₃, Chain.amalgamate ha h₃ h₂ fun y h ↦ (hm y h).2⟩

end Guide

end TopologyByExample.OrdinalCopies
