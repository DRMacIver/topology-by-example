/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.Restriction
public import TopologyByExample.Theorems.CofinalitySpectrum.Decoding

/-!
# Representatives of words over a product order

Words are identified by length and entries before the end. The representation relation
allows arbitrary values outside the length, so that restrictions are literal truncations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

universe v

namespace Language

variable {A : Type v} {X : A → Type u} {M : Language X} {a : A}

variable [∀ i, LinearOrder (X i)]

/-- Representation by a word of the product order. -/
def Represents (M : Language X) (a : A) (z : M.W (M.quad a))
    (w : Word (X (M.quad a)) (X a)) : Prop :=
  w.len = M.len z ∧ ∀ i < w.len, w.read i = M.decode a (M.read z i)

theorem represents_unpack (M : Language X) (a : A) (z : M.W (M.quad a)) :
    M.Represents a z (M.unpack a z) := ⟨rfl, fun _ _ ↦ rfl⟩

variable {w : Word (X (M.quad a)) (X a)} {z : M.W (M.quad a)}

theorem Represents.used (h : M.Represents a z w) : w.used = (M.unpack a z).used := by
  have hp : w.Prefix (M.unpack a z) := ⟨h.1.le, h.2⟩
  have h' := Word.trim_used hp
  rw [h.1] at h'
  exact h'.symm

theorem Represents.trim (h : M.Represents a z w) {b} (hb : b ≤ w.len) :
    (w.trim b).used = ((M.unpack a z).trim b).used := by
  have hp : (w.trim b).Prefix (M.unpack a z) :=
    ⟨hb.trans h.1.le, fun i hi ↦ h.2 i (hi.trans_le hb)⟩
  exact (Word.trim_used hp).symm

variable [∀ i, BoundedOrder (X i)]

theorem Represents.restrict (h : M.Represents a z w) (hM : M.ESTT)
    {b} (hb : b ≤ w.len) : ∃ y, M.Represents a y (w.trim b) := by
  obtain ⟨y, hy, he⟩ := hM.restrict z b (hb.trans h.1.le)
  refine ⟨y, hy.symm, fun i hi ↦ ?_⟩
  exact (h.2 i (hi.trans_le hb)).trans (congrArg (M.decode a) (he i hi).symm)

theorem Represents.append (h : M.Represents a z w) (hM : M.ESTT)
    (hl : w.len < M.d (M.quad a)) (r : Entry (X a)) :
    ∃ v, (∃ y, M.Represents a y v) ∧ w.Prefix v ∧ w.len < v.len ∧
      (∀ b > w.len, v.len ≤ b) ∧ v.used = insert r w.used := by
  obtain ⟨x, hx⟩ := (M.decode_bijective a).2 r
  obtain ⟨y, hy, hs, he, hy'⟩ := hM.append z (h.1.symm.trans_lt hl) x
  let v := M.unpack a y
  have hlt : w.len < v.len := h.1.trans_lt hy
  have hp : w.Prefix v := by
    refine ⟨hlt.le, fun i hi ↦ ?_⟩
    exact (h.2 i hi).trans (congrArg (M.decode a) (he i (hi.trans_eq h.1)).symm)
  have hr : v.read w.len = r := by
    change M.decode a (M.read y w.len) = r
    rw [h.1, hy', hx]
  refine ⟨v, ⟨y, M.represents_unpack a y⟩, hp, hlt,
    fun b hb ↦ hs b (h.1.symm.trans_lt hb), Subset.antisymm ?_
      (insert_subset ⟨_, hlt, hr⟩ hp.used_mono)⟩
  rintro _ ⟨i, hi, rfl⟩
  rcases lt_trichotomy i w.len with hlt' | rfl | hlt'
  · exact mem_insert_of_mem _ ⟨i, hlt', hp.2 i hlt'⟩
  · exact mem_insert_iff.2 (.inl hr)
  exact (hi.not_ge (hs i (h.1.symm.trans_lt hlt'))).elim

end Language

end TopologyByExample.CofinalitySpectrum
