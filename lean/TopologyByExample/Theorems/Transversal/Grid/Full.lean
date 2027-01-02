/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Scale
public import TopologyByExample.Theorems.Transversal.Grid.Tests
import all TopologyByExample.Theorems.SparseTwin009

/-!
# An obstruction to full transversals using 𝔟 tests

One test per member of an unbounded family suffices. The tests are
the graphs themselves.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Transversal.Grid

open CardinalCharacteristics

variable {I : Type} {f : I → ℕ → ℕ}

/-- The test for index `i` consists of the graph of `f i`. -/
def graphs (f : I → ℕ → ℕ) (i : I) : Set (ℕ × ℕ) := {p | p.2 = f i p.1}

/-- Each test meets every row once. -/
theorem graphs_finite : RowFinite (graphs f) :=
  fun i n ↦ (finite_singleton _).subset (show sectionAt (graphs f i) n ⊆ {f i n} from
    fun _ h ↦ h)

/-- An eventually different choice passes all tests. -/
theorem passes_graphs {m : ℕ → ℕ} (h : ∀ i, ∀ᶠ n in atTop, m n ≠ f i n) :
    Passes (graphs f) (graph m univ) := by
  intro i
  obtain ⟨N, hn⟩ := eventually_atTop.mp (h i)
  refine ((finite_Iio N).image fun n ↦ (n, m n)).subset ?_
  rintro _ ⟨⟨n, -, rfl⟩, he⟩
  exact ⟨n, lt_of_not_ge fun hl ↦ hn n hl he, rfl⟩

/-- A set meeting all graphs finitely can contain tails of only finitely many rows. -/
theorem finite_tails (hm : ∀ i, StrictMono (f i)) (hu : IsUnbounded (range f))
    {A : Set (ℕ × ℕ)} (ha : Passes (graphs f) A) :
    {n | (sectionAt A n)ᶜ.Finite}.Finite := by
  classical
  by_contra hi
  let S := {n | (sectionAt A n)ᶜ.Finite}
  choose! b hb using fun n (hn : n ∈ S) ↦ (show (sectionAt A n)ᶜ.Finite from hn).bddAbove
  obtain ⟨i, hh⟩ := often hm hu (S := S) hi (fun n ↦ b n + 1)
  apply hh
  refine ((ha i).image Prod.fst).subset fun n hn ↦ ⟨(n, f i n), ⟨?_, rfl⟩, rfl⟩
  exact of_not_not fun h ↦ (show b n < f i n from hn.2).not_ge (hb n hn.1 h)

/-- There are at most 𝔟 row-finite tests admitting full selections from
every thinning but ruling out cofinite capture on infinitely many rows. -/
theorem full_tests :
    ∃ (I : Type) (E : I → Set (ℕ × ℕ)), #I ≤ boundingNumber ∧ RowFinite E ∧
      (∀ M : ℕ → Set ℕ, (∀ n, (M n).Infinite) →
        ∃ g, (∀ n, g n ∈ M n) ∧ Passes E (graph g univ)) ∧
      ∀ A, Passes E A → {n | (sectionAt A n)ᶜ.Finite}.Finite := by
  obtain ⟨S, hs, hm, hu, hd⟩ := TransversalScale.exists_small_family
  let f : S → ℕ → ℕ := Subtype.val
  have hh : IsUnbounded (range f) := by
    rintro ⟨g, hg⟩
    obtain ⟨u, h, hn⟩ := hu g
    exact hn (hg _ (mem_range_self (f := f) ⟨u, h⟩))
  refine ⟨S, graphs f, hs, graphs_finite, ?_, fun _ ↦ finite_tails (fun i ↦ hm _ i.property) hh⟩
  intro M hM
  obtain ⟨g, hg, he⟩ := hd M hM
  exact ⟨g, hg, passes_graphs fun i ↦ he _ i.property⟩

end TopologyByExample.Alpha.Transversal.Grid
