/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.Abelianization.Defs
public import Mathlib.GroupTheory.Finiteness
import Mathlib.Data.Set.Countable
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Tactic.TypeStar

/-!
# Detecting finite generation in countable subgroups

If a group is not finitely generated, it has a countable subgroup which
is not finitely generated and whose abelianization embeds in that of
the original group. At each finite stage record commutator witnesses
and adjoin an element outside the subgroup generated so far.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set
open scoped commutatorElement

namespace TopologyByExample

variable {G : Type*} [Group G]

private theorem commutator_witness (g : G) :
    ∃ T : Set G, T.Finite ∧
      (g ∈ commutator G → ∀ H : Subgroup G, T ⊆ H → g ∈ ⁅H, H⁆) := by
  by_cases hg : g ∈ commutator G
  · suffices ∃ T : Set G, T.Finite ∧ (∀ H : Subgroup G, T ⊆ H → g ∈ ⁅H, H⁆) by
      obtain ⟨T, ht, hp⟩ := this
      exact ⟨T, ht, fun _ ↦ hp⟩
    rw [commutator_eq_closure] at hg
    induction hg using Subgroup.closure_induction with
    | mem x hx =>
      obtain ⟨a, b, rfl⟩ := hx
      exact ⟨{a, b}, by simp, fun H hh ↦ Subgroup.commutator_mem_commutator
        (hh (by simp : a ∈ ({a, b} : Set G))) (hh (by simp))⟩
    | one => exact ⟨∅, finite_empty, fun H _ ↦ (⁅H, H⁆ : Subgroup G).one_mem⟩
    | mul a b _ _ ha hb =>
      obtain ⟨A, hA, hp⟩ := ha
      obtain ⟨B, hB, hq⟩ := hb
      exact ⟨A ∪ B, hA.union hB, fun H hh ↦ (⁅H, H⁆ : Subgroup G).mul_mem
        (hp H (subset_union_left.trans hh)) (hq H (subset_union_right.trans hh))⟩
    | inv a _ ha =>
      obtain ⟨A, hA, hp⟩ := ha
      exact ⟨A, hA, fun H hh ↦ (⁅H, H⁆ : Subgroup G).inv_mem (hp H hh)⟩
  exact ⟨∅, finite_empty, fun h ↦ (hg h).elim⟩

private theorem next_stage (h : ¬ Group.FG G) (A : Set G) (ha : A.Finite) :
    ∃ B : Set G, B.Finite ∧ A ⊆ B ∧ (∀ a ∈ A, a⁻¹ ∈ B) ∧ (∀ a ∈ A, ∀ b ∈ A, a * b ∈ B) ∧
      (∀ a ∈ A, a ∈ commutator G → ∀ H : Subgroup G, B ⊆ H → a ∈ ⁅H, H⁆) ∧
      ∃ g ∈ B, g ∉ Subgroup.closure A := by
  choose T ht hp using (commutator_witness (G := G))
  obtain ⟨g, hg⟩ : ∃ g, g ∉ Subgroup.closure A := by
    by_contra! hf
    exact h (Group.fg_iff.mpr ⟨A, eq_top_iff.mpr (fun a _ ↦ hf a), ha⟩)
  let M := (fun p : G × G ↦ p.1 * p.2) '' (A ×ˢ A)
  refine ⟨A ∪ (Inv.inv '' A ∪ (M ∪ ((⋃ a ∈ A, T a) ∪ {g}))),
    ha.union ((ha.image _).union (((ha.prod ha).image _).union
      ((ha.biUnion (fun a _ ↦ ht a)).union (finite_singleton _)))),
    subset_union_left, fun a hah ↦ Or.inr (Or.inl (mem_image_of_mem _ hah)),
    fun a hah b hbh ↦ Or.inr (Or.inr (Or.inl ⟨(a, b), ⟨hah, hbh⟩, rfl⟩)),
    fun a hah hac H hh ↦ hp a hac H ?_, g, Or.inr (Or.inr (Or.inr (Or.inr rfl))), hg⟩
  exact fun t ht' ↦ hh (Or.inr (Or.inr (Or.inr (Or.inl (mem_biUnion hah ht')))))

/-- Finite generation can be tested on those countable subgroups whose
abelianizations map injectively to the abelianization of the ambient group. -/
theorem fg_of_countable_subgroups (h : ∀ H : Subgroup G, Countable H →
    Function.Injective (Group.Abelianization.map H.subtype) → Group.FG H) : Group.FG G := by
  by_contra hn
  choose B hb hs hi hm hw hf using next_stage hn
  let S : ℕ → {s : Set G // s.Finite} := Nat.rec ⟨{1}, finite_singleton _⟩
    fun _ s ↦ ⟨B s.val s.property, hb s.val s.property⟩
  have mono : Monotone (fun n ↦ (S n).val) :=
    monotone_nat_of_le_succ fun n ↦ hs _ (S n).property
  let H : Subgroup G :=
    { carrier := ⋃ n, (S n).val
      one_mem' := mem_iUnion.mpr ⟨0, rfl⟩
      inv_mem' := by
        intro a ha
        obtain ⟨n, hn⟩ := mem_iUnion.mp ha
        exact mem_iUnion.mpr ⟨n + 1, hi _ (S n).property a hn⟩
      mul_mem' := by
        intro a b ha hb
        obtain ⟨m, hm'⟩ := mem_iUnion.mp ha
        obtain ⟨n, hn'⟩ := mem_iUnion.mp hb
        exact mem_iUnion.mpr ⟨max m n + 1, hm _ (S (max m n)).property a
          (mono (le_max_left _ _) hm') b (mono (le_max_right _ _) hn')⟩ }
  have sub (n : ℕ) : (S n).val ⊆ H := subset_iUnion (fun n ↦ (S n).val) n
  have hc : Countable H := countable_iUnion fun n ↦ (S n).property.countable
  have hinj : Function.Injective (Group.Abelianization.map H.subtype) := by
    apply (injective_iff_map_eq_one _).mpr
    intro a ha
    obtain ⟨g, rfl⟩ := Group.Abelianization.surjective_of H a
    rw [Group.Abelianization.map_of, ← MonoidHom.mem_ker, Group.Abelianization.ker_of] at ha
    rw [← MonoidHom.mem_ker, Group.Abelianization.ker_of]
    obtain ⟨n, hgn⟩ := mem_iUnion.mp (show g.val ∈ ⋃ n, (S n).val from g.property)
    have hg := hw _ (S n).property g hgn ha H (sub (n + 1))
    rw [← H.map_subtype_commutator] at hg
    obtain ⟨z, hz, he⟩ := hg
    exact (show z = g from Subtype.ext he) ▸ hz
  obtain ⟨T, ht, hfin⟩ := Group.fg_iff.mp (h H hc hinj)
  have : Finite T := hfin
  choose i hit using fun t : T ↦
    mem_iUnion.mp (show t.val.val ∈ ⋃ n, (S n).val from t.val.property)
  obtain ⟨n, hbound⟩ := (finite_range i).bddAbove
  have hg : (⊤ : Subgroup H) ≤ (Subgroup.closure (S n).val).comap H.subtype := by
    rw [← ht, Subgroup.closure_le]
    intro t htm
    exact Subgroup.subset_closure (mono (hbound (mem_range_self (⟨t, htm⟩ : T))) (hit ⟨t, htm⟩))
  obtain ⟨g, hgn, hgc⟩ := hf _ (S n).property
  exact hgc (hg (Subgroup.mem_top (⟨g, sub (n + 1) hgn⟩ : H)))

end TopologyByExample
