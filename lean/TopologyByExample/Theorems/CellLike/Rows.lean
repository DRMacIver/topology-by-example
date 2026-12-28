/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Monomials

/-!
# The matching of monomials

A row consists of arbitrary base factors, base powers, square-free
fibre factors and arbitrary terminal factors. Among indices occurring
in the middle two positions, move the least one from fibre to base if
it occurs in the fibre. Reversing the move accounts for every target.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

/-- Indices for the base-fibre product calculation. -/
abbrev Row (J K I : Type*) := (J × Multiset K) × (Finset K × I)

namespace Row

variable {J K I : Type*} [LinearOrder K] {k l : K} {z w : Row J K I}

/-- The indices present in base powers or fibre factors. -/
def support (z : Row J K I) : Finset K := z.1.2.toFinset ∪ z.2.1

theorem mem_support : k ∈ support z ↔ k ∈ z.1.2 ∨ k ∈ z.2.1 := by simp [support]

/-- Move the selected fibre index to the base powers. -/
def move (z : Row J K I) (k : K) : Row J K I :=
  ((z.1.1, k ::ₘ z.1.2), z.2.1.erase k, z.2.2)

theorem support_move (h : k ∈ z.2.1) : support (move z k) = support z := by
  ext j
  simp only [mem_support, move, Multiset.mem_cons, mem_erase]
  by_cases hj : j = k
  · simp [hj, h]
  · simp [hj]

theorem move_inj (hz : k ∈ z.2.1) (hw : k ∈ w.2.1) (he : move z k = move w k) :
    z = w := by
  obtain ⟨⟨j, m⟩, s, i⟩ := z
  obtain ⟨⟨j', m'⟩, s', i'⟩ := w
  simp only [move, Prod.mk.injEq, Multiset.cons_inj_right] at he
  obtain ⟨⟨rfl, rfl⟩, he, rfl⟩ := he
  have hs := congrArg (insert k) he
  rw [insert_erase (show k ∈ s from hz), insert_erase (show k ∈ s' from hw)] at hs
  rw [hs]

theorem move_injective (z : Row J K I) : Injective (move z) := by
  intro k l he
  exact (Multiset.cons_inj_left z.1.2).mp (congrArg (fun w ↦ w.1.2) he)

/-- Selected index of a source. -/
def Select (z : Row J K I) (k : K) : Prop :=
  k ∈ z.2.1 ∧ ∀ j ∈ support z, k ≤ j

/-- Rows where the least occurring index can be moved from fibre to base. -/
def Source (z : Row J K I) : Prop := ∃ k, Select z k

/-- Matched row, with the identity as the fallback away from sources. -/
def dest (z : Row J K I) : Row J K I := by
  classical
  exact if h : Source z then move z h.choose else z

theorem Select.mem (h : Select z k) : k ∈ support z := mem_support.mpr (.inr h.1)

theorem Select.unique (h : Select z k) (h' : Select w l) (he : support z = support w) : k = l :=
  le_antisymm (h.2 _ (he.symm ▸ h'.mem)) (h'.2 _ (he ▸ h.mem))

theorem Select.dest_eq (h : Select z k) : dest z = move z k := by
  classical
  have hz : Source z := ⟨_, h⟩
  rw [dest, dite_eq_left hz, h.unique hz.choose_spec rfl]

theorem Select.other (h : Select z k) (hl : l ∈ z.2.1) (hn : k ≠ l) :
    Source (move z l) :=
  ⟨k, mem_erase.mpr ⟨hn, h.1⟩, by rw [support_move hl]; exact h.2⟩

theorem support_dest (h : Source z) : support (dest z) = support z := by
  obtain ⟨k, hk⟩ := h
  rw [hk.dest_eq, support_move hk.1]

theorem dest_inj (hz : Source z) (hw : Source w) (he : dest z = dest w) : z = w := by
  have hs := (support_dest hz).symm.trans ((congrArg support he).trans (support_dest hw))
  obtain ⟨k, hk⟩ := hz
  obtain ⟨l, hl⟩ := hw
  have := hk.unique hl hs
  subst l
  rw [hk.dest_eq, hl.dest_eq] at he
  exact move_inj hk.1 hl.1 he

theorem dest_not_source (hz : Source z) : ¬Source (dest z) := by
  have hs := support_dest hz
  obtain ⟨k, hk⟩ := hz
  rintro ⟨l, hl⟩
  have := hl.unique hk hs
  subst l
  rw [hk.dest_eq] at hl
  exact notMem_erase k _ hl.1

theorem target (hz : ¬Source z) (hs : (support z).Nonempty) :
    ∃ w, Source w ∧ dest w = z := by
  let k := (support z).min' hs
  have hk : k ∈ support z := min'_mem _ _
  have hm : ∀ l ∈ support z, k ≤ l := fun l ↦ min'_le _ _
  have hn : k ∉ z.2.1 := fun h ↦ hz ⟨k, h, hm⟩
  have hf := (mem_support.mp hk).resolve_right hn
  let w : Row J K I := ((z.1.1, z.1.2.erase k), insert k z.2.1, z.2.2)
  have hw : k ∈ w.2.1 := mem_insert_self _ _
  have he : move w k = z := by
    unfold move w
    simp only [Multiset.cons_erase hf, erase_insert hn]
  have ht : Select w k := by
    refine ⟨hw, ?_⟩
    rw [← support_move hw, he]
    exact hm
  exact ⟨w, ⟨k, ht⟩, ht.dest_eq.trans he⟩

theorem free_iff : (¬Source z ∧ ¬∃ w, Source w ∧ dest w = z) ↔ z.1.2 = 0 ∧ z.2.1 = ∅ := by
  have ht : support z = ∅ ↔ z.1.2 = 0 ∧ z.2.1 = ∅ := by simp [support]
  rw [← ht]
  constructor
  · exact fun h ↦ not_nonempty_iff_eq_empty.mp fun hs ↦ h.2 (target h.1 hs)
  · have hn (w : Row J K I) (h : Source w) : support w ≠ ∅ :=
      (show (support w).Nonempty from ⟨_, Select.mem h.choose_spec⟩).ne_empty
    intro h
    refine ⟨fun g ↦ hn z g h, ?_⟩
    rintro ⟨w, hw, rfl⟩
    exact hn w hw ((support_dest hw).symm.trans h)

end Row

end TopologyByExample.CellLike
