/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaSetSpaceOrder
public import TopologyByExample.Theorems.DiscreteCoversComplete
public import TopologyByExample.Theorems.DenseSplitting
import Mathlib.Tactic.TypeStar

/-!
# Category in Δ-spaces

The tails of a disjoint sequence of dense sets expand in a Δ-space to
dense open sets with empty intersection. This detects meagreness in
crowded T₀ Δ-spaces of countable π-character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DeltaSetSpace

variable {X : Type*} [TopologicalSpace X]

/-- An ω-resolvable Δ-space is meagre. -/
theorem meagre (h : DeltaSetSpace X) {D : ℕ → Set X} (hd : ∀ n, Dense (D n))
    (he : Pairwise (fun i j ↦ Disjoint (D i) (D j))) : IsMeagre (univ : Set X) := by
  let H (n : ℕ) := ⋃ m ≥ n, D m
  have hm : Antitone H := by
    intro m n h
    exact iUnion₂_subset fun i hi _ hx ↦ mem_iUnion₂.mpr ⟨i, h.trans hi, hx⟩
  have hn : (⋂ n, H n) = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp (mem_iInter.mp hx 0)
    obtain ⟨j, hj, h'⟩ := mem_iUnion₂.mp (mem_iInter.mp hx (i + 1))
    exact disjoint_left.mp (he (Nat.ne_of_lt hj)) hi h'
  obtain ⟨U, hu, he⟩ := h H hm hn
  have hnd (n : ℕ) : IsNowhereDense (U n)ᶜ := by
    have hde : Dense (U n) :=
      (hd n).mono fun _ hx ↦ (hu n).2 (mem_iUnion₂.mpr ⟨n, le_refl n, hx⟩)
    rw [IsNowhereDense, (hu n).1.isClosed_compl.closure_eq, interior_compl, hde.closure_eq,
      compl_univ]
  have hme := isMeagre_iUnion fun n ↦ (hnd n).isMeagre
  rwa [← compl_iInter, he, compl_empty] at hme

/-- In second category, countable π-character and T₀ force isolation. -/
theorem isolated [T0Space X] [CountablePiCharacter X] (h : DeltaSetSpace X)
    (hn : ¬ IsMeagre (univ : Set X)) : HasIsolatedPoint X := by
  have := h.tD
  by_contra hi
  obtain ⟨D, hd, he⟩ := exists_disjoint_dense_sequence hi
  exact hn (h.meagre hd he)

/-- Complete Baireness in a first countable T₀ Δ-space implies scatteredness. -/
theorem scattered_of_completelyBaire [T0Space X] [FirstCountableTopology X]
    (h : DeltaSetSpace X) (hb : CompletelyBaire X) : ScatteredSpace X := by
  refine scattered_of_isolated_in_closed fun F hc hn ↦ ?_
  have := hb F hc
  have : CountablePiCharacter F := CountablePiCharacter.of_first
  exact (of_injective continuous_subtypeVal Subtype.val_injective h).isolated
    (not_isMeagre_of_isOpen isOpen_univ univ_nonempty)

end TopologyByExample.DeltaSetSpace
