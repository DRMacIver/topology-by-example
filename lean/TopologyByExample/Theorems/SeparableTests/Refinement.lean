/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeparableTests.Intersections
public import TopologyByExample.Theorems.SeparableTests.Colours
public import TopologyByExample.Theorems.MetaLindelofPoints
import TopologyByExample.Theorems.TinyBundle028

/-!
# Countable metacompactness from countably compact point closures

In finite dimension, countable tests against an increasing cover give
a contradiction via disjoint closed sets escaping that cover. This
yields a point closure criterion without any separation axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.SeparableTests

open Set Topology

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Turn a countable cover by bounded closures into a closed shrinking. -/
theorem shrink {G : ℕ → Set X}
    (hg : Monotone G) (hn : ¬ Large (fun A ↦ ∃ n, A ⊆ G n) univ) :
    ∃ C : ℕ → Set X, (∀ n, IsClosed (C n)) ∧ (∀ n, C n ⊆ G n) ∧ ⋃ n, C n = univ := by
  classical
  unfold Large at hn
  push Not at hn
  obtain ⟨F, hf, hcov⟩ := hn
  obtain ⟨A, ha⟩ := (hf.insert (∅ : Set X)).exists_eq_range (insert_nonempty _ _)
  let C (n : ℕ) := if closure (A n.unpair.1) ⊆ G n then closure (A n.unpair.1) else ∅
  refine ⟨C, fun n ↦ ?_, fun n ↦ ?_, eq_univ_of_forall fun x ↦ ?_⟩
  · unfold C
    split
    · exact isClosed_closure
    exact isClosed_empty
  · unfold C
    split
    · assumption
    exact empty_subset _
  obtain ⟨B, hb, ⟨m, hbm⟩, hx⟩ := hcov x (mem_univ x)
  obtain ⟨i, rfl⟩ := mem_range.mp (ha ▸ mem_insert_of_mem _ hb)
  exact mem_iUnion.mpr ⟨Nat.pair i m, by
    simpa [C, hbm.trans (hg (Nat.right_le_pair i m))] using
      (show x ∈ closure (A i) from subset_closure hx)⟩

variable [HereditarilySeparableSpace X] [FiniteDimensionalSpace X]

/-- In finite-dimensional hereditarily separable spaces under PFA the
singleton closure obstruction to countable metacompactness is exact. -/
theorem criterion (hp : SetTheory.PFAFor.{u}) :
    CountablyMetacompactSpace X ↔ ∀ x : X, IsCountablyCompact (closure {x}) := by
  refine ⟨fun _ ↦ isCountablyCompact_closure_singleton_of_countablyMetacompact, fun hc ↦ ?_⟩
  apply countablyMetacompactSpace_of_exists_closed_shrinking
  intro G hg ho he
  apply shrink hg
  intro ht
  have hone (x : X) : ∃ n, closure {x} ⊆ G n :=
    (hc x).elim_directed_cover G ho (he ▸ subset_univ _) hg.directed_le
  obtain ⟨d, hd⟩ := FiniteDimensionalSpace.out (X := X)
  have hm : Antitone (fun A : Set X ↦ ∃ n, A ⊆ G n) := by
    rintro A B h ⟨n, hn⟩
    exact ⟨n, h.trans hn⟩
  obtain ⟨F, hf, hj, T, ht', hh⟩ := tests hp hone hm ht (d + 2)
  obtain ⟨x, hx, -⟩ := ht' ∅ countable_empty
  rcases F.eq_empty_or_nonempty with rfl | hne
  · have h := hh (fun _ ↦ ∅) (fun _ ↦ isOpen_empty) (fun _ h ↦ h.elim) hx
    obtain ⟨y, -, hy⟩ := mem_closure_iff.mp h _ isOpen_univ (mem_univ x)
    exact mem_iInter.mp hy 0
  obtain ⟨A, rfl⟩ := hf.exists_eq_range hne
  obtain ⟨V, hv, hv', hdis⟩ := colours hg ho hone hd A
    (fun n k hk ↦ hj _ (mem_range_self n) ⟨k, hk⟩)
  have h : x ∈ closure (⋂ i, V i) := hh V hv (by
    rintro _ ⟨n, rfl⟩ i ⟨k, hk⟩
    exact hv' n i k hk) hx
  obtain ⟨y, -, hy⟩ := mem_closure_iff.mp h _ isOpen_univ (mem_univ x)
  exact hdis y (mem_iInter.mp hy)

end TopologyByExample.SeparableTests
