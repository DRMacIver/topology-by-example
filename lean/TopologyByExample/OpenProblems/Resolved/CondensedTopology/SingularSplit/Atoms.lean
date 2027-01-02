/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.SyntaxSupport
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Book
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Memory
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A common alphabet for the codes of splitting conditions

Labels and individual Cohen assignments are uncountable sets, so
the recursive action on countable nodes stops when it reaches them.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Atoms

open Forcing Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {d x y z I L I' L' : ZFSet.{u}}

/-- Tag by an uncountable ordinal. -/
def mark (d x : ZFSet.{u}) := insert (ZFSet.pair d x) d

/-- An atom for an open-set coordinate. -/
def label (d x : ZFSet.{u}) := mark d (ZFSet.pair ∅ x)

/-- An atom for one assigned Cohen bit. -/
def digit (d x : ZFSet.{u}) := mark d (ZFSet.pair ZFSet.omega x)

/-- Possible Cohen assignments, listed by column, bit position and value. -/
def digits (d I : ZFSet.{u}) :=
  ZFSet.prod (ZFSet.prod (ZFSet.prod I d) ZFSet.omega) (zfNat 2)

/-- The image of a set under a function. -/
def mapset (f : ZFSet.{u} → ZFSet.{u}) (x : ZFSet.{u}) := ZFSet.range fun i : x ↦ f i.val

theorem mem_mapset {f : ZFSet.{u} → ZFSet.{u}} : y ∈ mapset f x ↔ ∃ i ∈ x, f i = y := by
  rw [mapset, ZFSet.mem_range]
  exact ⟨fun ⟨i, h⟩ ↦ ⟨i.val, i.property, h⟩, fun ⟨i, hi, h⟩ ↦ ⟨⟨i, hi⟩, h⟩⟩

theorem mapset_mem {f : ZFSet.{u} → ZFSet.{u}} (hx : x ∈ V)
    (hd : Definable2 V fun i t ↦ t = f i) (hm : ∀ i ∈ x, f i ∈ V) : mapset f x ∈ V := by
  obtain ⟨Y, hy, he⟩ := replacement_of_definable hd hx
    fun i hi ↦ ⟨_, ⟨hm i hi, rfl⟩, fun _ h ↦ h.2⟩
  have h : mapset f x = Y := ZFSet.ext fun t ↦ by
    rw [mem_mapset, he]
    exact ⟨fun ⟨i, hi, h⟩ ↦ ⟨h ▸ hm i hi, i, hi, h.symm⟩,
      fun ⟨_, i, hi, h⟩ ↦ ⟨i, hi, h.symm⟩⟩
  exact h.symm ▸ hy

/-- The alphabet for a restriction to indices I and labels L. -/
def alphabet (d I L : ZFSet.{u}) := mapset (label d) L ∪ mapset (digit d) (digits d I)

theorem mem_alphabet : z ∈ alphabet d I L ↔
    (∃ a ∈ L, label d a = z) ∨ ∃ y ∈ digits d I, digit d y = z := by
  rw [alphabet, ZFSet.mem_union, mem_mapset, mem_mapset]

theorem mark_injective (hd : ZFSet.IsOrdinal d) : Function.Injective (mark d) := by
  intro a b he
  have h : ZFSet.pair d a ∈ mark d b := he ▸ ZFSet.mem_insert _ _
  rcases ZFSet.mem_insert_iff.1 h with h | h
  · exact (ZFSet.pair_inj.1 h).2
  have h1 : ({d} : ZFSet.{u}) ∈ d :=
    hd.isTransitive _ h (ZFSet.mem_pair.2 (Or.inl rfl))
  exact (ZFSet.mem_irrefl d (hd.isTransitive _ h1 (ZFSet.mem_singleton.2 rfl))).elim

theorem label_injective (hd : ZFSet.IsOrdinal d) : Function.Injective (label d) :=
  fun _ _ h ↦ (ZFSet.pair_inj.1 (mark_injective hd h)).2

theorem digit_injective (hd : ZFSet.IsOrdinal d) : Function.Injective (digit d) :=
  fun _ _ h ↦ (ZFSet.pair_inj.1 (mark_injective hd h)).2

theorem label_ne_digit (hd : ZFSet.IsOrdinal d) : label d x ≠ digit d y := by
  intro h
  have he := (ZFSet.pair_inj.1 (mark_injective hd h)).1
  exact ZFSet.notMem_empty _ (he.symm ▸ ZFSet.omega_zero)

theorem mem_label (hd : ZFSet.IsOrdinal d) : label d x ∈ alphabet d I L ↔ x ∈ L := by
  rw [mem_alphabet]
  exact ⟨fun
    | .inl ⟨_, h, he⟩ => label_injective hd he ▸ h
    | .inr ⟨_, _, he⟩ => (label_ne_digit hd he.symm).elim,
    fun h ↦ .inl ⟨_, h, rfl⟩⟩

theorem mem_digit (hd : ZFSet.IsOrdinal d) : digit d x ∈ alphabet d I L ↔ x ∈ digits d I := by
  rw [mem_alphabet]
  exact ⟨fun
    | .inl ⟨_, _, he⟩ => (label_ne_digit hd he).elim
    | .inr ⟨_, h, he⟩ => digit_injective hd he ▸ h,
    fun h ↦ .inr ⟨_, h, rfl⟩⟩

theorem digits_mono (d : ZFSet.{u}) (hs : I ⊆ I') : digits d I ⊆ digits d I' := by
  intro z hz
  obtain ⟨v, hv, b, hb, rfl⟩ := ZFSet.mem_prod.1 hz
  obtain ⟨u, hu, j, hj, rfl⟩ := ZFSet.mem_prod.1 hv
  obtain ⟨k, hk, ν, hν, rfl⟩ := ZFSet.mem_prod.1 hu
  exact ZFSet.pair_mem_prod.2 ⟨ZFSet.pair_mem_prod.2 ⟨ZFSet.pair_mem_prod.2 ⟨hs hk, hν⟩, hj⟩, hb⟩

theorem alphabet_mono (d : ZFSet.{u}) (hs : I ⊆ I') (ht : L ⊆ L') :
    alphabet d I L ⊆ alphabet d I' L' := by
  intro z hz
  rw [mem_alphabet] at hz ⊢
  rcases hz with ⟨a, ha, h⟩ | ⟨a, ha, h⟩
  exacts [.inl ⟨a, ht ha, h⟩, .inr ⟨a, digits_mono d hs ha, h⟩]

theorem mark_mem (hd : d ∈ V) (hx : x ∈ V) : mark d x ∈ V :=
  insert_mem (pair_mem hd hx) hd

theorem label_mem (hd : d ∈ V) (hx : x ∈ V) : label d x ∈ V :=
  mark_mem hd (pair_mem (empty_mem _) hx)

theorem digit_mem (hd : d ∈ V) (hx : x ∈ V) : digit d x ∈ V :=
  mark_mem hd (pair_mem omega_mem hx)

theorem digits_mem (hd : d ∈ V) (hi : I ∈ V) : digits d I ∈ V :=
  prod_mem (prod_mem (prod_mem hi hd) omega_mem) zfNat_two_mem

theorem def_label (hd : d ∈ V) : Definable2 V fun x y ↦ y = label d x := by
  have h := empty_mem V
  unfold label mark
  zfdef

theorem def_digit (hd : d ∈ V) : Definable2 V fun x y ↦ y = digit d x := by
  have h : ZFSet.omega.{u} ∈ V := omega_mem
  unfold digit mark
  zfdef

theorem alphabet_mem (hd : d ∈ V) (hi : I ∈ V) (hl : L ∈ V) : alphabet d I L ∈ V :=
  union_mem (mapset_mem hl (def_label hd) fun _ h ↦ label_mem hd (trans hl h))
    (mapset_mem (digits_mem hd hi) (def_digit hd)
      fun _ h ↦ digit_mem hd (trans (digits_mem hd hi) h))

theorem large (hi : I ∈ V) (hl : L ∈ V) : Syntax.Large V (alphabet (aleph1In V) I L) := by
  intro x hx hc
  refine not_isCountableIn_aleph1In (isCountableIn_of_subset aleph1In_mem
    (trans (alphabet_mem aleph1In_mem hi hl) hx) ?_ hc)
  rcases mem_alphabet.1 hx with ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ <;>
    exact fun _ h ↦ ZFSet.mem_insert_of_mem _ h

/-- Common carrier for the restricted vertical iteration. -/
def frame (hi : I ∈ V) (hl : L ∈ V) : FSFrame V :=
  FSFrame.allPreorders (Syntax.W_mem (alphabet_mem aleph1In_mem hi hl)) aleph1In_mem
    isOrdinal_aleph1In (Syntax.ordinal_mem (alphabet_mem aleph1In_mem hi hl)
      (omega_subset_aleph1In ZFSet.omega_zero))

instance (hi : I ∈ V) (hl : L ∈ V) : (frame hi hl).AllPreorders := by
  unfold frame
  infer_instance

theorem frame_mono (hi : I ∈ V) (hl : L ∈ V) (hi' : I' ∈ V) (hl' : L' ∈ V)
    (hs : I ⊆ I') (ht : L ⊆ L') : (frame hi hl).W ⊆ (frame hi' hl').W :=
  Syntax.W_mono (alphabet_mem aleph1In_mem hi hl) (alphabet_mem aleph1In_mem hi' hl')
    (alphabet_mono _ hs ht)

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Atoms
