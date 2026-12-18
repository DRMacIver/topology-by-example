/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DyadicCompact
public import TopologyByExample.Theorems.GridProperties

/-!
# Sequences on the dyadic tree

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DyadicTree

open DyadicTree.Tree

/-- Every sequence converging to a node has a finite tail, although the node is not isolated. -/
theorem not_sequential {G : Ultrafilter ℕ} [Fact (G.toFilter ≤ cofinite)] :
    ¬ SequentialSpace (Tree G.toFilter) := by
  intro h
  let S : Set (Tree G.toFilter) := {node [] 0}ᶜ
  have hsc : IsSeqClosed S := by
    intro u x hu ht
    by_contra hn
    have he : x = node [] 0 := by simpa [S] using hn
    subst x
    obtain ⟨N, hN⟩ := eventually_atTop.mp (ht.eventually
      (isClosed_singleton.isOpen_compl.eventually_mem
        (show node [] 0 ∈ ({tip} : Set (Tree G.toFilter))ᶜ by simp)))
    let v := fun n : ℕ ↦ u (n + N)
    have hv : Tendsto v atTop (𝓝 (node [] 0)) := ht.comp (tendsto_add_atTop_nat N)
    have hf := finite_of_compact hv.isCompact_insert_range (by
      rintro (h' | ⟨n, hn'⟩)
      · cases h'
      exact hN (n + N) (Nat.le_add_left _ _) hn')
    have hf' : (range v).Finite := hf.subset (subset_insert _ _)
    obtain ⟨n, ha⟩ := hf'.isClosed.mem_of_tendsto hv (Eventually.of_forall fun n ↦ mem_range_self n)
    exact hu (n + N) ha
  have ho : IsOpen ({node [] 0} : Set (Tree G.toFilter)) := by
    simpa [S] using hsc.isClosed.isOpen_compl
  obtain ⟨i, hi⟩ := (ho.2 [] 0 rfl).exists
  have he : node [i] 0 = node [] 0 := hi 0 (by omega) (by omega)
  cases he

/-- Along the root line the negative integers converge to the tip. -/
theorem not_sequentiallyDiscrete {F : Filter ℕ} : ¬ SequentiallyDiscreteSpace (Tree F) := by
  intro h
  have ht : Tendsto (fun n : ℕ ↦ node [] (-(n : ℤ))) atTop (𝓝 (tip : Tree F)) := by
    apply tendsto_nhds.mpr
    intro U hu hx
    obtain ⟨N, hN⟩ := hu.1 hx
    exact (eventually_ge_atTop N).mono fun n hn ↦ hN (node_mem_tailSet.mpr (by simp [cut, hn]))
  obtain ⟨_, he⟩ := (h.eventually_eq_of_tendsto _ _ ht).exists
  cases he

variable {F : Filter ℕ}

/-- The positive integers along the root line have no accumulation point. -/
theorem not_limitPointCompact : ¬∀ S : Set (Tree F), S.Infinite → ∃ x, AccPt x (𝓟 S) := by
  intro h
  let f := fun n : ℕ ↦ node (F := F) [] ((n : ℤ) + 1)
  have hi : Function.Injective f := by
    intro a b hab
    simpa [f] using hab
  obtain ⟨x, hx⟩ := h (range f) (infinite_range_of_injective hi)
  by_cases he : x = tip
  · subst x
    obtain ⟨_, ⟨hy, ⟨n, rfl⟩⟩, _⟩ := accPt_iff_nhds.mp hx _
      ((open_tailSet 0).mem_nhds (tip_mem_tailSet 0))
    have hh := node_mem_tailSet.mp hy
    simp only [cut] at hh
    omega
  let U := {y : Tree F | y ≠ tip ∧ (y ∉ range f ∨ y = x)}
  have ho : IsOpen U := by
    refine ⟨fun ht ↦ (ht.1 rfl).elim, fun _ _ _ ↦ Eventually.of_forall fun i m _ _ ↦ ?_⟩
    exact ⟨by simp, Or.inl (by simp [f])⟩
  obtain ⟨y, ⟨hy, hym⟩, hne⟩ := accPt_iff_nhds.mp hx _ (ho.mem_nhds ⟨he, Or.inr rfl⟩)
  exact hne (hy.2.resolve_left (not_not.mpr hym))

end TopologyByExample.DyadicTree
