/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestTopology
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.SmallClasses

/-!
# Countable sets and uncountably many tests

One test can be chosen outside all the domains appearing in a
countable set of rows.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Topology TopologicalSpace

variable (D : Data)

open Space

theorem row_skip {C : Set D.Space} (hc : C.Countable) (h : Uncountable D.I) :
    ∃ i, ∀ r : D.Row, row r ∈ C → ∀ k, (i, k) ∉ r.graph := by
  let R : Set D.Row := row ⁻¹' C
  have hr : R.Countable := hc.preimage (fun _ _ ↦ row.inj)
  let M : Set (D.I × D.K) := ⋃ r ∈ R, (r.graph : Set _)
  have hm : M.Countable := hr.biUnion fun r _ ↦ r.graph.finite_toSet.countable
  obtain ⟨i, hi⟩ : ∃ i, i ∉ Prod.fst '' M := by
    by_contra! he
    exact not_countable_univ_iff.mpr h ((hm.image _).mono fun i _ ↦ he i)
  exact ⟨i, fun r hx k hk ↦ hi ⟨(i, k), mem_iUnion₂.mpr ⟨r, hx, hk⟩, rfl⟩⟩

theorem countableClosed (h : Uncountable D.I) : CountableSetsClosed D.Space := by
  refine ⟨fun C hc ↦ ?_⟩
  obtain ⟨i, hi⟩ := D.row_skip hc h
  refine isOpen_compl_iff.mp (D.open_iff.mpr fun y hy ↦ ⟨{i}, 0, ?_⟩)
  rintro (z | r) hx hf
  · exact hy ((show z = y from hx) ▸ hf)
  exact hi r hf _ (hx.2 _ (Finset.mem_singleton_self i))

theorem anticompact (h : Uncountable D.I) : AnticompactSpace D.Space := by
  have := D.countableClosed h
  exact ⟨fun _ hk ↦ CountableSetsClosed.finite hk.isCountablyCompact⟩

theorem no_tight (h : Uncountable D.I) [Nonempty D.Y] : ¬ CountablyTightSpace D.Space := by
  intro ht
  obtain ⟨y⟩ := ‹Nonempty D.Y›
  obtain ⟨C, hc, ht, he⟩ := ht.out _ (tip y) (D.dense (tip y))
  rw [((D.countableClosed h).out _ ht).closure_eq] at he
  obtain ⟨_, h⟩ := hc he
  cases h

end TopologyByExample.FiniteTests.Data
