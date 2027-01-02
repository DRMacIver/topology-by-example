/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.CopyAction
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Cohen
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Simultaneous changes of Cohen digits

Changing an arbitrary ground set of bits fixes all labels and acts by an
involution on the codes over the given alphabet.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy

open Forcing Forcing.TransitiveModel SplitModel SplitModel.Atoms

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V}

namespace Flip

variable {I L w x y z i ν n b a : ZFSet.{u}}

open Classical in
/-- Toggle the bit if the address belongs to the given set. -/
def bit (w i b : ZFSet.{u}) :=
  if i ∈ w then (if b = ∅ then zfNat 1 else ∅) else b

theorem bit_singleton (a i b : ZFSet.{u}) : bit {a} i b = Cohen.bit a i b := by
  unfold bit Cohen.bit
  by_cases he : i = a <;> simp only [ZFSet.mem_singleton, he, ↓reduceIte]

theorem bit_mem (w i : ZFSet.{u}) (hb : b ∈ zfNat 2) : bit w i b ∈ zfNat 2 := by
  by_cases h : i ∈ w
  · simpa [bit, Cohen.bit, h] using Cohen.bit_mem i i hb
  simpa [bit, h] using hb

theorem bit_twice (w i : ZFSet.{u}) (hb : b ∈ zfNat 2) : bit w i (bit w i b) = b := by
  by_cases h : i ∈ w
  · have he (b : ZFSet.{u}) : bit w i b = Cohen.bit i i b := by simp [bit, Cohen.bit, h]
    rw [he, he, Cohen.bit_twice i i hb]
  simp [bit, h]

/-- A bounded description of a bit change. -/
def Change (w t b c : ZFSet.{u}) :=
  (t ∉ w ∧ c = b) ∨ (t ∈ w ∧ ((b = ∅ ∧ c = zfNat 1) ∨ (b ≠ ∅ ∧ c = ∅)))

theorem change_iff {t c : ZFSet.{u}} : Change w t b c ↔ c = bit w t b := by
  by_cases ht : t ∈ w <;> by_cases hb : b = ∅ <;> simp [Change, bit, ht, hb]

/-- The action on one atom. -/
def Acts (d I L w x y : ZFSet.{u}) : Prop :=
  (∃ a ∈ L, x = label d a ∧ y = label d a) ∨
  ∃ i ∈ I, ∃ ν ∈ d, ∃ n ∈ ZFSet.omega, ∃ b ∈ zfNat 2, ∃ c ∈ zfNat 2,
    x = digitAt d i ν n b ∧ y = digitAt d i ν n c ∧ Change w (ZFSet.pair (ZFSet.pair i ν) n) b c

theorem Acts.unique {d : ZFSet.{u}} (hd : ZFSet.IsOrdinal d) (hy : Acts d I L w x y)
    (hz : Acts d I L w x z) : y = z := by
  rcases hy with ⟨a, _, rfl, rfl⟩ | ⟨i, _, ν, _, n, _, b, _, c, _, rfl, rfl, h⟩ <;>
    rcases hz with ⟨t, _, e, rfl⟩ | ⟨j, _, μ, _, m, _, b', _, c', _, e, rfl, h'⟩
  · exact e
  · exact (label_ne_digit hd e).elim
  · exact (label_ne_digit hd e.symm).elim
  · obtain ⟨rfl, rfl, rfl, rfl⟩ := digitAt_injective hd e
    rw [change_iff.1 h, change_iff.1 h']

variable (hi : I ∈ V) (hl : L ∈ V) (hw : w ∈ V)

include hi hl hw in
theorem exists_atom :
    ∃ f ∈ V, ZFSet.IsFunc (alphabet (aleph1In V) I L) (alphabet (aleph1In V) I L) f ∧
      ∀ x ∈ alphabet (aleph1In V) I L, Acts (aleph1In V) I L w x (apply f x) := by
  have hd := aleph1In_mem (M := V)
  have ha := alphabet_mem hd hi hl
  have ho := isOrdinal_aleph1In (M := V)
  refine exists_selector_of_definable ha ha (P := Acts (aleph1In V) I L w) ?_ ?_
  · unfold Acts Change digitAt digit label mark
    zfdef
  · intro t ht
    rcases atom_cases ht with ⟨a, h, rfl⟩ | ⟨i, h, ν, hv, n, hn, b, hb, rfl⟩
    · exact ⟨_, (mem_label ho).2 h, .inl ⟨a, h, rfl, rfl⟩⟩
    · have ht := bit_mem w (ZFSet.pair (ZFSet.pair i ν) n) hb
      exact ⟨_, (digitAt_mem ho).2 ⟨h, hv, hn, ht⟩, .inr
        ⟨_, h, _, hv, _, hn, _, hb, _, ht, rfl, rfl, change_iff.2 rfl⟩⟩

/-- The internal map on atoms. -/
def atom := apply (exists_atom hi hl hw).choose

theorem atom_label (ha : a ∈ L) : atom hi hl hw (label (aleph1In V) a) = label (aleph1In V) a :=
  ((exists_atom hi hl hw).choose_spec.2.2 _ ((mem_label isOrdinal_aleph1In).2 ha)).unique
    isOrdinal_aleph1In (.inl ⟨a, ha, rfl, rfl⟩)

theorem atom_bit (hk : i ∈ I) (hv : ν ∈ aleph1In V) (hn : n ∈ ZFSet.omega) (hb : b ∈ zfNat 2) :
    atom hi hl hw (digitAt (aleph1In V) i ν n b) =
      digitAt (aleph1In V) i ν n (bit w (ZFSet.pair (ZFSet.pair i ν) n) b) :=
  ((exists_atom hi hl hw).choose_spec.2.2 _
    ((digitAt_mem isOrdinal_aleph1In).2 ⟨hk, hv, hn, hb⟩)).unique isOrdinal_aleph1In
      (.inr ⟨_, hk, _, hv, _, hn, _, hb, _, bit_mem _ _ hb, rfl, rfl, change_iff.2 rfl⟩)


local notation "A" => alphabet (aleph1In V) I L

theorem isLocal : Syntax.Local V A (atom hi hl hw) :=
  fun _ _ _ _ ↦ ⟨_, (exists_atom hi hl hw).choose_spec.1, fun _ _ ↦ rfl⟩

theorem atom_mem (hx : x ∈ A) : atom hi hl hw x ∈ A :=
  apply_mem_codomain (exists_atom hi hl hw).choose_spec.2.1 hx

theorem atom_twice (hx : x ∈ A) : atom hi hl hw (atom hi hl hw x) = x := by
  rcases atom_cases hx with ⟨a, ha, rfl⟩ | ⟨i, hk, ν, hv, n, hn, b, hb, rfl⟩
  · rw [atom_label hi hl hw ha, atom_label hi hl hw ha]
  · rw [atom_bit hi hl hw hk hv hn hb, atom_bit hi hl hw hk hv hn (bit_mem _ _ hb),
      bit_twice _ _ hb]

open Classical in
/-- The action extended by the identity outside the codes. -/
def push (x : ZFSet.{u}) :=
  if x ∈ Syntax.W V A then Syntax.move A (atom hi hl hw) x else x

theorem push_eq (hx : x ∈ Syntax.W V A) :
    push hi hl hw x = Syntax.move A (atom hi hl hw) x := by rw [push, ite_eq_left hx]

theorem push_mem (x : ZFSet.{u}) : push hi hl hw x ∈ Syntax.W V A ↔ x ∈ Syntax.W V A := by
  have ha := alphabet_mem aleph1In_mem hi hl
  unfold push
  split
  · next h => exact iff_of_true ((isLocal hi hl hw).maps ha ha (fun _ ↦ atom_mem hi hl hw) h) h
  · rfl

theorem push_twice (x : ZFSet.{u}) : push hi hl hw (push hi hl hw x) = x := by
  by_cases hx : x ∈ Syntax.W V A
  · rw [push_eq hi hl hw ((push_mem hi hl hw x).2 hx), push_eq hi hl hw hx]
    exact (isLocal hi hl hw).inv (alphabet_mem aleph1In_mem hi hl) (large hi hl)
      (fun _ ↦ atom_mem hi hl hw) (fun _ ↦ atom_twice hi hl hw) hx
  · simp [push, hx]

theorem exists_graph :
    ∃ r ∈ V, ZFSet.IsFunc (Syntax.W V A) (Syntax.W V A) r ∧
      ∀ x ∈ Syntax.W V A, apply r x = push hi hl hw x := by
  have ha := alphabet_mem aleph1In_mem hi hl
  have hm := Syntax.W_mem ha
  obtain ⟨r, hr, hf, he⟩ := exists_selector_of_definable hm hm
    (Syntax.def_move ha (exists_atom hi hl hw).choose_spec.1)
    (fun x hx ↦ ⟨_, (isLocal hi hl hw).maps ha ha (fun _ ↦ atom_mem hi hl hw) hx, rfl⟩)
  exact ⟨r, hr, hf, fun x hx ↦ (he x hx).trans (push_eq hi hl hw hx).symm⟩

/-- The involution on all codes. -/
def motion : Motion V (frame hi hl).W where
  fn := ⟨push hi hl hw, push hi hl hw, push_twice hi hl hw, push_twice hi hl hw⟩
  graph := fun _ _ hs _ ↦ by
    obtain ⟨r, hr, _, he⟩ := exists_graph hi hl hw
    exact ⟨r, hr, fun x hx ↦ he x (hs hx)⟩
  symm_graph := fun _ _ hs _ ↦ by
    obtain ⟨r, hr, _, he⟩ := exists_graph hi hl hw
    exact ⟨r, hr, fun x hx ↦ he x (hs hx)⟩

theorem motion_eq (hx : x ∈ (frame hi hl).W) :
    (motion hi hl hw).fn x = Syntax.move A (atom hi hl hw) x := push_eq hi hl hw hx

theorem motion_mem (x : ZFSet.{u}) :
    (motion hi hl hw).fn x ∈ (frame hi hl).W ↔ x ∈ (frame hi hl).W := push_mem hi hl hw x

theorem motion_twice (x : ZFSet.{u}) :
    (motion hi hl hw).fn ((motion hi hl hw).fn x) = x := push_twice hi hl hw x

end Flip

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy
