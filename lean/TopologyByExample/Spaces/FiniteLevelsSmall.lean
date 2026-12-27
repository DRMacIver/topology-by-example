/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteLevelsTrim
public import TopologyByExample.Spaces.FiniteLevelsGames
public import TopologyByExample.Spaces.FiniteLevelsCovers
public import TopologyByExample.Spaces.FiniteLevelsSize

/-!
# An order-one refinement theorem up to the first uncountable cardinal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Point

open Cardinal

variable {D : Type} [Infinite D] {k n : ℕ}

theorem subpara (h : k < n) (hd : #D ≤ aleph 1) :
    SubparacompactSpace (Point D k n) := by
  have hz : ZeroDimensionalSpace (Point D k n) := zero
  have hp := (Nat.zero_le k).trans_lt h
  have hn := (isolated (D := D) h.le hp).choose.injective.nontrivial
  constructor
  intro U ho hc
  choose V hv hx using fun x : Point D k n ↦ mem_sUnion.mp (hc.symm ▸ mem_univ x)
  have hs (x : Point D k n) : ∃ W : Set (Point D k n),
      IsClopen W ∧ x ∈ W ∧ W ⊆ V x ∩ star x.val :=
    isTopologicalBasis_isClopen.exists_subset_of_mem_open
      ⟨hx x, Finset.Subset.refl _⟩ ((ho _ (hv x)).inter (clopen _).isOpen)
  choose W hw ht he using hs
  refine trim ((sizes h.le hp).1.trans_le hd) W hw (fun x ↦ ⟨x, ht x⟩) ?_
    (fun x ↦ ⟨_, hv x, (he x).trans inter_subset_left⟩)
  exact fun x ↦ (finite_below x).subset fun i hi ↦ (he i hi).2

end Point

end TopologyByExample.FiniteLevels
