/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklySigmaDiscrete
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.DenseSets
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# A resolvable tree with cocountable branching

Open sets contain all but countably many children of each of their
points. Even and odd levels each have dense union. The subtrees give
clopen separators, and every countable intersection of opens is open.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.CocountableBranchTree

/-- The newest letter of a finite word comes first. -/
@[ext] structure Space where
  /-- A finite word with letters in the power set of the naturals. -/
  word : List (Set ℕ)

instance : Nonempty Space := ⟨⟨[]⟩⟩

instance : Nontrivial Space := ⟨⟨[]⟩, ⟨[∅]⟩, by simp⟩

/-- Prepend one letter. -/
def child (x : Space) (a : Set ℕ) : Space := ⟨a :: x.word⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, {a | child x a ∉ U}.Countable
  isOpen_univ := by simp
  isOpen_inter U V hu hv x hx := by
    apply ((hu x hx.1).union (hv x hx.2)).mono
    intro a ha
    exact or_iff_not_imp_left.mpr fun h hv ↦ ha ⟨not_not.mp h, hv⟩
  isOpen_sUnion F hf x hx := by
    obtain ⟨U, hU, hu⟩ := mem_sUnion.mp hx
    apply (hf U hU x hu).mono
    intro a ha h
    exact ha (mem_sUnion.mpr ⟨U, hU, h⟩)

/-- Only a countable union of countable sets of letters is lost. -/
instance pSpace : PSpace Space where
  isOpen_of_isGδ s hs := by
    obtain ⟨U, ho, rfl⟩ := hs.eq_iInter_nat
    intro x hx
    apply (countable_iUnion fun n ↦ ho n x (mem_iInter.mp hx n)).mono
    intro a ha
    exact mem_iUnion.mpr (not_forall.mp fun h ↦ ha (mem_iInter.mpr h))

/-- All the descendants of a node, including the node itself. -/
def cone (x : Space) : Set Space := {y | x.word <:+ y.word}

/-- A subtree is open, and a node outside it has at most one child inside. -/
theorem clopen_cone (x : Space) : IsClopen (cone x) := by
  constructor
  · apply isOpen_compl_iff.mp
    intro y hy
    apply Set.Subsingleton.countable
    intro a ha b hb
    have h (t : Set ℕ) (ht : child y t ∉ (cone x)ᶜ) : x.word = t :: y.word :=
      (List.suffix_cons_iff.mp (not_not.mp ht : child y t ∈ cone x)).resolve_right hy
    exact (List.cons.inj ((h a ha).symm.trans (h b hb))).1
  · intro y hy
    refine (countable_empty (α := Set ℕ)).mono fun a h ↦ False.elim (h ?_)
    exact List.suffix_cons_iff.mpr (Or.inr hy)

/-- Two different words are distinguished by a subtree. -/
instance t2 : T2Space Space where
  t2 x y h := by
    by_cases hx : x.word <:+ y.word
    · refine ⟨(cone y)ᶜ, cone y, (clopen_cone y).1.isOpen_compl, (clopen_cone y).2,
        fun hy ↦ h ?_, List.suffix_refl _, disjoint_compl_left⟩
      exact Space.ext (hx.eq_of_length_le (show y.word <:+ x.word from hy).length_le)
    · exact ⟨cone x, (cone x)ᶜ, (clopen_cone x).2, (clopen_cone x).1.isOpen_compl,
        List.suffix_refl _, hx, disjoint_compl_right⟩

/-- Layers of equal length are discrete and the finite initial segments
of layers are closed. -/
instance weaklySigmaDiscrete : WeaklySigmaDiscreteSpace Space := by
  let L (n : ℕ) := {x : Space | x.word.length = n}
  refine ⟨L, ?_, ?_, iUnion_eq_univ_iff.mpr fun x ↦ ⟨x.word.length, rfl⟩⟩
  · intro n
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    intro x hx
    refine ⟨cone x, (clopen_cone x).2, eq_singleton_iff_unique_mem.mpr
      ⟨⟨List.suffix_refl _, hx⟩, fun y hy ↦ ?_⟩⟩
    exact Space.ext ((show x.word <:+ y.word from hy.1).eq_of_length
      ((show x.word.length = n from hx).trans (show y.word.length = n from hy.2).symm)).symm
  · intro n
    apply isOpen_compl_iff.mp
    intro x hx
    have hle : n ≤ x.word.length := le_of_not_gt fun h ↦
      hx (mem_iUnion₂.mpr ⟨x.word.length, h, rfl⟩)
    refine (countable_empty (α := Set ℕ)).mono fun a ha ↦ False.elim ?_
    obtain ⟨k, hk, h⟩ := mem_iUnion₂.mp (not_not.mp ha)
    have he : x.word.length + 1 = k := h
    omega

private theorem child_in_open (U : Set Space) (ho : IsOpen U) {x : Space} (hx : x ∈ U) :
    ∃ a, child x a ∈ U := by
  have : Uncountable (Set ℕ) := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_set]
    exact (Cardinal.aleph0_le_mk ℕ).trans_lt (Cardinal.cantor _)
  by_contra! h
  have he : (univ : Set (Set ℕ)) ⊆ {a | child x a ∉ U} := fun a _ ↦ h a
  exact not_countable_univ ((ho x hx).mono he)

/-- Even and odd depths have disjoint dense unions. -/
theorem resolvable : ResolvableSpace Space := by
  let A := {x : Space | x.word.length % 2 = 0}
  let B := {x : Space | x.word.length % 2 = 1}
  have both (U : Set Space) (ho : IsOpen U) (hn : U.Nonempty) :
      (U ∩ A).Nonempty ∧ (U ∩ B).Nonempty := by
    obtain ⟨x, hx⟩ := hn
    obtain ⟨a, ha⟩ := child_in_open U ho hx
    have eq : (child x a).word.length = x.word.length + 1 := rfl
    by_cases h : x.word.length % 2 = 0
    · exact ⟨⟨x, hx, h⟩, ⟨child x a, ha, show (child x a).word.length % 2 = 1 by omega⟩⟩
    · exact ⟨⟨child x a, ha, show (child x a).word.length % 2 = 0 by omega⟩,
        ⟨x, hx, show x.word.length % 2 = 1 by omega⟩⟩
  refine ⟨A, B, dense_iff_inter_open.mpr fun U hu hn ↦ (both U hu hn).1,
    dense_iff_inter_open.mpr fun U hu hn ↦ (both U hu hn).2, disjoint_left.mpr ?_⟩
  intro x hx hy
  exact zero_ne_one ((show x.word.length % 2 = 0 from hx).symm.trans hy)

end TopologyByExample.CocountableBranchTree

end
