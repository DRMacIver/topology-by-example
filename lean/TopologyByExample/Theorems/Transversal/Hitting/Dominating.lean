/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.TraceBound
import all TopologyByExample.Axioms.SetTheoryFoundation
import Mathlib.Tactic.TypeStar

/-!
# Small families of tests and the obstruction to universal realisation

Every positive restriction admits a family of at most 𝔡 infinite tests,
one of which is avoided modulo finite by each member of the ideal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal.Separation

namespace RowGraphs

open TopologyByExample.Alpha.Matrix Triple

open Filter

variable {F : Set (ℕ → ℕ)} {I : Set ℕ}

/-- A family of tests of size at most the dominating number in ZFC. -/
theorem dominating_tests (hi : I ∉ bounded F) :
    ∃ J : Set (Set ℕ), #J ≤ dominatingNumber ∧ (∀ Z ∈ J, Z ⊆ I ∧ Z.Infinite) ∧
      ∀ E ∈ bounded F, ∃ Z ∈ J, (Z ∩ E).Finite := by
  obtain ⟨D, hd, hc⟩ := exists_dominating_cardinal_eq
  have hbad (d : D) : ∃ f ∈ F, {n ∈ I | d.val n < f n}.Infinite := by
    by_contra! h
    exact hi ⟨d.val, h⟩
  choose f hf hz using hbad
  let Z := fun d : D ↦ {n ∈ I | d.val n < f d n}
  refine ⟨range Z, mk_range_le.trans_eq hc, ?_, ?_⟩
  · rintro _ ⟨d, rfl⟩
    exact ⟨sep_subset _ _, hz d⟩
  rintro E ⟨g, hg⟩
  obtain ⟨d, hm, hi⟩ := hd g
  obtain ⟨N, hN⟩ := eventually_atTop.mp hi
  let i := (⟨d, hm⟩ : D)
  refine ⟨Z i, mem_range_self _, ((finite_Iio N).union (hg _ (hf i))).subset ?_⟩
  intro n hn
  rcases lt_or_ge n N with h | h
  · exact .inl h
  exact .inr ⟨hn.2, lt_of_le_of_lt (hN _ h) hn.1.2⟩

/-- A bound on the size of test families on an arbitrary array. -/
theorem dominating_tests_on_rows {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → Set X}
    (hs : Rows x s) (hi : I ∉ rowIdeal .cofinite x s) :
    ∃ J : Set (Set ℕ), #J ≤ dominatingNumber ∧ (∀ Z ∈ J, Z ⊆ I ∧ Z.Infinite) ∧
      ∀ E ∈ rowIdeal .cofinite x s, ∃ Z ∈ J, (Z ∩ E).Finite := by
  obtain ⟨F, he⟩ := of_rows hs
  rw [he] at hi ⊢
  exact dominating_tests hi

/-- To decide universal realisation of triples on individual arrays, it
suffices to settle the first coordinate alone. -/
theorem universal_iff :
    (∀ B H T : Set (Set ℕ), Nested B H T →
      ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Displays x B H T) ↔
    (∀ B : Set (Set ℕ), WeakLaw B → ∃ F, B = bounded F) := by
  constructor
  · intro h B hb
    obtain ⟨_, _, _, s, hs, -, rfl, -⟩ := h B B B ⟨hb, hb, hb, Subset.rfl, Subset.rfl⟩
    exact of_rows hs
  intro h B H T hn
  obtain ⟨X, t, x, -, hd⟩ := display_of_restrictions hn (h B hn.cofinite) (h H hn.infinite)
  exact ⟨X, t, x, hd⟩

end RowGraphs

end TopologyByExample.Alpha
