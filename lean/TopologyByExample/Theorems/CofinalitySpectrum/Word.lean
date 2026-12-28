/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Cofinality.Basic

/-!
# Prefixes in bounded trees of words

A word has a length in a discrete order and entries below that length. Each entry codes
four elements of another order. Values beyond the end of a word play no role.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

/-- The coordinates of a letter represent an edge, a threshold and an upper bound. -/
structure Entry (X : Type u) where
  /-- First vertex. -/
  x : X
  /-- Second vertex. -/
  y : X
  /-- Threshold on the edge. -/
  q : X
  /-- Bound on the first vertex. -/
  d : X

/-- A word indexed by an initial segment of the length order. -/
structure Word (B X : Type u) where
  /-- Length, exclusive. -/
  len : B
  /-- The entries, with arbitrary values beyond the end. -/
  read : B → Entry X

namespace Word

variable {B X : Type u} [LinearOrder B] {w z t : Word B X}

/-- Agreement on the domain of the shorter word. -/
def Prefix (w z : Word B X) : Prop :=
  w.len ≤ z.len ∧ ∀ i < w.len, w.read i = z.read i

@[refl]
theorem Prefix.refl (w : Word B X) : w.Prefix w := ⟨le_rfl, fun _ _ ↦ rfl⟩

theorem Prefix.trans (h : w.Prefix z) (k : z.Prefix t) : w.Prefix t :=
  ⟨h.1.trans k.1, fun i hi ↦ (h.2 i hi).trans (k.2 i (hi.trans_le h.1))⟩

/-- Set of letters occurring in a word. -/
def used (w : Word B X) : Set (Entry X) := w.read '' Iio w.len

theorem Prefix.used_mono (h : w.Prefix z) : w.used ⊆ z.used := by
  rintro _ ⟨i, hi, rfl⟩
  exact ⟨i, (show i < w.len from hi).trans_le h.1, (h.2 i hi).symm⟩

/-- Restrict to positions strictly below the given length. -/
def trim (w : Word B X) (b : B) : Word B X := ⟨b, w.read⟩

omit [LinearOrder B] in
@[simp]
theorem len_trim (w : Word B X) (b : B) : (w.trim b).len = b := rfl

theorem prefix_trim {b : B} (h : w.Prefix z) (hb : w.len ≤ b) : w.Prefix (z.trim b) :=
  ⟨hb, h.2⟩

theorem trim_prefix {b : B} (hb : b ≤ w.len) : (w.trim b).Prefix w :=
  ⟨hb, fun _ _ ↦ rfl⟩

theorem trim_mono {a b : B} (h : a ≤ b) : (w.trim a).used ⊆ (w.trim b).used :=
  image_mono (Iio_subset_Iio h)

theorem trim_used (h : w.Prefix z) : (z.trim w.len).used = w.used := by
  have H : (z.trim w.len).Prefix w := ⟨le_rfl, fun i hi ↦ (h.2 i hi).symm⟩
  exact Subset.antisymm H.used_mono (prefix_trim h le_rfl).used_mono

theorem used_root [OrderBot B] (h : w.len = ⊥) : w.used = ∅ := by simp [used, h]

end Word

end TopologyByExample.CofinalitySpectrum
