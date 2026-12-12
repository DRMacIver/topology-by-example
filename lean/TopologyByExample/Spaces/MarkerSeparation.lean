/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace
public import TopologyByExample.Spaces.WilanskyUltrafilterSpace
public import TopologyByExample.Theorems.DomainTheoryProperties
import all TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace
import all TopologyByExample.Spaces.WilanskyUltrafilterSpace

/-!
# Separation and compactness for the marker and Wilansky examples

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace

open Point

/-- The first marker and apex suffice to test a cover. -/
theorem compact : CompactSpace Point where
  isCompact_univ := by
    apply isCompact_iff_finite_subcover.mpr
    intro ι A ho h
    obtain ⟨i, hi⟩ := mem_iUnion.mp (h (mem_univ apex))
    obtain ⟨j, hj⟩ := mem_iUnion.mp (h (mem_univ (mark 0)))
    classical
    refine ⟨{i, j}, fun x _ ↦ ?_⟩
    cases x with
    | apex => exact mem_iUnion₂.mpr ⟨i, by simp, hi⟩
    | mark n => exact mem_iUnion₂.mpr ⟨j, by simp, (ho j).1 0 hj (Nat.zero_le n)⟩
    | leaf n t => exact mem_iUnion₂.mpr ⟨j, by simp, (ho j).1 0 hj (Nat.zero_le n)⟩

/-- A higher marker specialises to the first one. -/
theorem not_t1 : ¬ T1Space Point := by
  intro h
  have e : mark 1 = mark 0 :=
    specializes_iff_eq.mp ((specializes_mark _ 0).mpr (show mark 1 ∈ tail 0 from Nat.zero_le 1))
  contradiction

/-- A countable union of finite levels together with the apex. -/
theorem countable : Countable Point := by
  let f : Point → Option (ℕ × Option (Fin 3))
    | apex => none
    | mark n => some (n, none)
    | leaf n t => some (n, some t)
  exact (show Function.Injective f by
    intro a b
    cases a <;> cases b <;> simp [f]).countable

/-- The markers are isolated within their closures. -/
theorem td : TDSpace Point where
  isLocallyClosed_singleton x := by
    cases x with
    | apex =>
      have he : ({apex} : Set Point)ᶜ = tail 0 := by
        ext x
        cases x <;> simp [tail]
      exact (isOpen_compl_iff.mp (he.symm ▸ tail_open 0)).isLocallyClosed
    | leaf n t => exact (leaf_open n t).isLocallyClosed
    | mark m =>
      refine ⟨tail m, closure {mark m}, tail_open m, isClosed_closure, ?_⟩
      ext x
      simp only [mem_inter_iff, mem_singleton_iff, ← specializes_iff_mem_closure]
      cases x with
      | apex => simp [tail]
      | mark j => simp [specializes_mark, tail]; omega
      | leaf n t =>
        have hn : ¬ mark m ⤳ leaf n t := by
          intro h
          have he : mark m = leaf n t := h.mem_open (leaf_open n t) rfl
          contradiction
        simp [hn]

end TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace

namespace TopologyByExample.Spaces.WilanskyUltrafilterSpace

/-- A closed compact subset contains only finitely many natural numbers. -/
theorem not_compact : ¬ CompactSpace Space := by
  intro h
  exact Set.infinite_univ (α := ℕ) (finite_trace isClosed_univ isCompact_univ)

/-- Two distinct tips with the same ultrafilter cannot be separated. -/
theorem not_t2 : ¬ T2Space Space := by
  intro h
  obtain ⟨u, hu⟩ := Ultrafilter.exists_le (cofinite : Filter ℕ)
  let a : Free := ⟨u, hu⟩
  have ht (n : ℕ) : Tendsto nat (u : Filter ℕ) (𝓝 (tip (some (a, n)))) :=
    tendsto_nhds.mpr fun _ ho hx ↦ ho _ hx
  have e := tendsto_nhds_unique (ht 0) (ht 1)
  simp [tip] at e

/-- Each tip is in the closure of the natural numbers. -/
theorem separable : SeparableSpace Space := by
  refine ⟨range nat, countable_range _, ?_⟩
  rintro (n | b)
  · exact subset_closure (mem_range_self n)
  apply mem_closure_iff.mpr
  intro U ho hx
  have ne : NeBot (traceFilter b) := by
    cases b <;> simp only [traceFilter] <;> infer_instance
  obtain ⟨n, hn⟩ := Filter.nonempty_of_mem (ho b hx)
  exact ⟨_, hn, mem_range_self n⟩

end TopologyByExample.Spaces.WilanskyUltrafilterSpace
