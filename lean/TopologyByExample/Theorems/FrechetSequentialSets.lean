/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Spaces.PairAlphaSlice
public import Mathlib.Topology.Sequences
import all TopologyByExample.Theorems.PairAlternativeAlpha

/-!
# Fréchet–Urysohn selection with one possible nonisolated point

A sequential space with a single nonisolated point is Fréchet–Urysohn.
One way to construct examples is to specify a family of sets and require
each neighbourhood of the distinguished point to cover each set up to
finitely many exceptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Sequentiality suffices when there is exactly one nonisolated point. -/
theorem AlmostDiscreteSpace.frechet [AlmostDiscreteSpace X] [SequentialSpace X] :
    FrechetUrysohnSpace X := by
  obtain ⟨o, _, ho⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  constructor
  intro A x hx
  by_cases hs : x ∈ A
  · exact subset_seqClosure hs
  have he : x = o := by
    by_contra hn
    obtain ⟨_, (rfl : _ = x), ha⟩ := mem_closure_iff.mp hx _ (ho x hn) rfl
    exact hs ha
  subst x
  by_contra h
  have hc : IsSeqClosed A := by
    intro u y hu ht
    by_cases hy : y = o
    · subst y
      exact False.elim (h ⟨u, hu, ht⟩)
    obtain ⟨n, hn⟩ := (ht.eventually ((ho y hy).eventually_mem (mem_singleton y))).exists
    exact (mem_singleton_iff.mp hn) ▸ hu n
  exact hs ((isSeqClosed_iff_isClosed.mp hc).closure_eq ▸ hx)

/-- Specifying the open neighbourhoods by convergence of a family of sets
gives a Fréchet–Urysohn space if the other points are isolated. -/
theorem frechet_of_converging_sets (o : X) (P : Set X → Prop)
    (h : ∀ U, IsOpen U ↔ (o ∈ U → ∀ S, P S → (S \ U).Finite)) :
    FrechetUrysohnSpace X := by
  constructor
  intro A x hx
  by_cases hs : x ∈ A
  · exact subset_seqClosure hs
  have he : x = o := by
    by_contra hn
    have ho : IsOpen {x} := (h _).mpr fun hm ↦ False.elim (hn (mem_singleton_iff.mp hm).symm)
    obtain ⟨_, (rfl : _ = x), ha⟩ := mem_closure_iff.mp hx _ ho rfl
    exact hs ha
  subst x
  have hex : ∃ S, P S ∧ (S ∩ A).Infinite := by
    by_contra! hn
    have ho : IsOpen Aᶜ := (h _).mpr fun _ S hS ↦ by
      simpa only [Set.sdiff_eq, compl_compl] using hn S hS
    obtain ⟨y, hy, hm⟩ := mem_closure_iff.mp hx _ ho hs
    exact hy hm
  obtain ⟨S, hS, hi⟩ := hex
  let e := hi.natEmbedding (S ∩ A)
  let f (n : ℕ) := (e n).val
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  refine ⟨f, fun n ↦ (e n).property.2, tendsto_nhds.mpr fun U hu hx ↦ ?_⟩
  have ht := hf.tendsto_cofinite.mono_left atTop_le_cofinite
  have hm : ∀ᶠ n in atTop, f n ∉ S \ U := ht (((h _).mp hu hx _ hS).compl_mem_cofinite)
  exact hm.mono fun n hn ↦ by_contra fun hn' ↦ hn ⟨(e n).property.1, hn'⟩

/-- The labelled almost-disjoint example is Fréchet–Urysohn. -/
theorem Alpha.Slice.frechet : FrechetUrysohnSpace Alpha.Slice.Point :=
  @frechet_of_converging_sets ℕ (Alpha.Orthogonal.topology (Alpha.Slice.part 0)) 0
    (Alpha.Orthogonal.Avoids (Alpha.Slice.part 0)) (fun _ ↦ Iff.rfl)

end TopologyByExample
