/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTiming.Powers
import Mathlib.Tactic.Choose

/-!
# Positive restrictions of finite Fubini powers

Inside an arbitrary positive part of a finite power one can repeat
the same test. At a successor stage choose infinitely many entries
in each of a positive set of fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TallIdeal

namespace TopologyByExample.Alpha.Timing

/-- Every positive restriction has a reduction back to the original ideal. -/
def Homogeneous (I : Set (Set ℕ)) : Prop :=
  ∀ S ∉ I, ∃ f : ℕ → ℕ, (∀ i, f i ∈ S) ∧ ∀ A ∈ I, f ⁻¹' A ∈ I

variable {I : Set (Set ℕ)}

/-- An infinite set contains an injective sequence. -/
theorem homogeneous_fin : Homogeneous fin := by
  intro S hs
  let e := (show S.Infinite from hs).natEmbedding S
  exact ⟨fun i ↦ e i, fun i ↦ (e i).property, fun _ ht ↦ Set.Finite.preimage
    (Subtype.val_injective.comp e.injective).injOn ht⟩

/-- Appending Fin preserves homogeneity. -/
theorem Homogeneous.fubini_fin (h : Homogeneous I) (hi : Law I) :
    Homogeneous (fubini I) := by
  intro S hs
  rw [mem_fubini] at hs
  obtain ⟨f, hf, ht⟩ := h _ hs
  have hex (n) : ∃ g : ℕ → ℕ, Injective g ∧ ∀ j, Nat.pair (f n) (g j) ∈ S := by
    let R := {j | Nat.pair (f n) j ∈ S}
    let b := (show R.Infinite from hf n).natEmbedding R
    exact ⟨fun j ↦ b j, Subtype.val_injective.comp b.injective, fun j ↦ (b j).property⟩
  choose g hg hm using hex
  let r (k : ℕ) := Nat.pair (f k.unpair.1) (g k.unpair.1 k.unpair.2)
  refine ⟨r, fun k ↦ hm _ _, fun T he ↦ ?_⟩
  rw [mem_fubini] at he ⊢
  refine hi.lower ?_ (ht _ he)
  intro i hh
  change {j | Nat.pair i j ∈ r ⁻¹' T}.Infinite at hh
  change {j | Nat.pair (f i) j ∈ T}.Infinite
  intro hfin
  refine hh ((hfin.preimage (hg i).injOn).subset fun j hj ↦ ?_)
  simpa only [r, mem_ofPred_eq, mem_preimage, Nat.unpair_pair] using hj

/-- Every finite power admits the same test on each positive part. -/
theorem homogeneous_stage (n : ℕ) : Homogeneous (stage n) := by
  induction n with
  | zero => exact homogeneous_fin
  | succ n ih => exact ih.fubini_fin (law_stage n)

end TopologyByExample.Alpha.Timing
