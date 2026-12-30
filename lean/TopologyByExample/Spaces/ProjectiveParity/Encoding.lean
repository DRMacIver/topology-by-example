/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveFree.BinaryCodes

/-!
# Three projections of an integer-labelled tree

The projections are pairwise independent. Every triple has
even parity. The first property controls two-fold products
and the second gives an obstruction for the three-fold product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveParity

open SuslinLine

open ProjectiveFree

/-- The four even triples, selected by the letter of the integer tree. -/
def bit (i : Fin 3) (k : ℤ) : Bool :=
  let a := decide (k = 1 ∨ k = 3)
  let b := decide (k = 2 ∨ k = 3)
  match i.val with
  | 0 => a
  | 1 => b
  | _ => a ^^ b

/-- Any two specified bits on different projections can be attained together. -/
theorem independent (i j : Fin 3) (h : i ≠ j) (a b : Bool) :
    ∃ k, bit i k = a ∧ bit j k = b := by
  have H : ∀ i j : Fin 3, i ≠ j → ∀ a b : Bool,
      ∃ k : Fin 4, bit i k.val = a ∧ bit j k.val = b := by decide
  obtain ⟨k,hk⟩ := H i j h a b
  exact ⟨_,hk⟩

/-- Each projection takes both bit values. -/
def encoding (i : Fin 3) : Encoding where
  bit := bit i
  onto := by
    intro b
    obtain ⟨j,hj⟩ := exists_ne i
    obtain ⟨k,hk,-⟩ := independent i j hj.symm b b
    exact ⟨k,hk⟩

/-- The third bit always equals the exclusive disjunction of the other two. -/
theorem parity (k : ℤ) : bit 2 k = (bit 0 k ^^ bit 1 k) := rfl

end TopologyByExample.ProjectiveParity
