/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.SubspaceSteps
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# A Baire lemma for closed predicates on subspace indicators

A countable closed cover of the infinite subspace indicators contains
one member covering an entire cylinder of finite and infinite subspaces.
We apply the Baire theorem to the compact space of all admissible
indicators, adding the countably many finite exceptions as singletons.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

variable {W : Flat} {D : Set V}

/-- Uniformize one of countably many closed tests. The resulting test holds
on a finite space and every one of its extensions obeying the new obstacle. -/
theorem cell_baire (hw : (W : Set V).Infinite) (hf : D.Finite) (h₀ : 0 ∉ D)
    (P : ℕ → Set Full) (hc : ∀ n, IsClosed (P n))
    (hh : ∀ L : Flat, L ≤ W → Disjoint (L : Set V) D → (L : Set V).Infinite →
      ∃ n, fullCode L ∈ P n) :
    ∃ (T : Window) (B : Set V) (n : ℕ), T.val ≤ W ∧ D ⊆ B ∧ B.Finite ∧
      Disjoint (T.val : Set V) B ∧
      ∀ L : Flat, T.val ≤ L → L ≤ W → Disjoint (L : Set V) B → fullCode L ∈ P n := by
  have : Nonempty (cell W D) := (cell_nonempty W h₀).to_subtype
  have : CompactSpace (cell W D) := isCompact_iff_compactSpace.mp (cell_closed W D).isCompact
  let A : ℕ ⊕ Window → Set (cell W D) := Sum.elim
    (fun n ↦ Subtype.val ⁻¹' P n)
    (fun Q ↦ Subtype.val ⁻¹' {fullCode Q.val})
  have ha : ∀ i, IsClosed (A i) := by
    rintro (n | Q)
    · exact (hc n).preimage continuous_subtypeVal
    · exact isClosed_singleton.preimage continuous_subtypeVal
  have he : ⋃ i, A i = univ := by
    refine eq_univ_of_forall ?_
    rintro ⟨_, hx⟩
    obtain ⟨L, rfl⟩ := hx.1
    by_cases hL : (L : Set V).Finite
    · exact mem_iUnion.mpr ⟨.inr ⟨L, hL⟩, rfl⟩
    obtain ⟨h₁, h₂⟩ := code_cell.mp hx
    obtain ⟨n, hn⟩ := hh L h₁ h₂ hL
    exact mem_iUnion.mpr ⟨.inl n, hn⟩
  obtain ⟨n | Q, hn⟩ := nonempty_interior_of_iUnion_of_closed ha he
  · obtain ⟨T, B, ht, hd, hb, htb, hm⟩ := cell_basis hf isOpen_interior hn
    refine ⟨T, B, n, ht, hd, hb, htb, fun L hl hw' hb' ↦ ?_⟩
    obtain ⟨g, hg, heq⟩ := hm L hl hw' hb'
    rw [← heq]
    exact show g ∈ A (.inl n) from interior_subset hg
  obtain ⟨_, ⟨f, h₁, rfl⟩, _, ⟨g, h₂, rfl⟩, hfg⟩ := cell_pair hw hf isOpen_interior hn
  have hfQ : f.val = fullCode Q.val := interior_subset h₁
  have hgQ : g.val = fullCode Q.val := interior_subset h₂
  exact (hfg (hfQ.trans hgQ.symm)).elim

/-- An infinite subspace avoiding any finite list of nonzero vectors. -/
theorem infinite_avoiding (hw : (W : Set V).Infinite) (hf : D.Finite) (h₀ : 0 ∉ D) :
    ∃ L : Flat, L ≤ W ∧ Disjoint (L : Set V) D ∧ (L : Set V).Infinite := by
  by_contra h
  obtain ⟨T, _, _, ht, _, _, hd, hm⟩ :=
    cell_baire hw hf h₀ (fun _ ↦ ∅) (fun _ ↦ isClosed_empty)
      fun L hl hd hi ↦ (h ⟨L, hl, hd, hi⟩).elim
  exact hm T.val le_rfl ht hd

end TopologyByExample.ConnectedCuts.Boolean
