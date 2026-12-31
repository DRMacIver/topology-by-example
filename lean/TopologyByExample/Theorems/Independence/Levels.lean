/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.Copies
public import TopologyByExample.Theorems.Independence.InseparableSequence
import TopologyByExample.Theorems.Independence.FreeSequence

/-!
# An inseparable sequence in a punctured Corson compactum

Take one closed set of singleton supports per tag. The finite restrictions
near those points give forbidden lists on the original vertex set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

open CorsonCcc

namespace Punctured

variable {E : Type} [DecidableEq E] {C : Set (Finset E)} (h : IsCccComplex C)

/-- The singletons with a specified tag. -/
def level (h : IsCccComplex C) (n : ℕ) : Set (Space (copies C)) :=
  {x | ∃ i : E, x = vertex (copies_complex h) (i, n)}

theorem independent_levels [Uncountable E] : InseparableSequence (level h) where
  apart m n hmn := by
    refine disjoint_left.mpr ?_
    rintro x ⟨i, rfl⟩ ⟨j, he⟩
    exact hmn (congrArg Prod.snd (injective_vertex (copies_complex h) he))
  closed I := by
    refine closed_vertices (copies_complex h) ?_
    intro x hx
    obtain ⟨n, _, i, rfl⟩ := mem_iUnion₂.mp hx
    exact mem_range_self _
  meet U hu hs := by
    choose F hf using fun n i ↦ cylinder (hu n) (hs n
      (show vertex (copies_complex h) (i, n) ∈ level h n from ⟨i, rfl⟩))
    obtain ⟨e, _, havoid, he⟩ := avoiding_sequence h fun n i ↦ (F n i).image Prod.fst
    let S := range (fun n ↦ (e n, n))
    have hsub : Prod.fst '' S ⊆ range e := by
      rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
      exact mem_range_self _
    obtain ⟨x, hx⟩ := realize (C := C) (show S.Nonempty from range_nonempty _)
      (fun p hp ↦ he p (hp.trans hsub))
    refine ⟨x, mem_iInter.mpr fun n ↦ hf n (e n) x ?_⟩
    intro i hi
    have hiff : bits x i = true ↔ bits (vertex (copies_complex h) (e n, n)) i = true := by
      rw [hx, bits_vertex]
      constructor
      · rintro ⟨m, rfl⟩
        have hm : m = n := by
          by_contra hne
          exact havoid m n hne (Finset.mem_image_of_mem Prod.fst hi)
        rw [hm]
      · rintro rfl
        exact mem_range_self _
    exact Bool.eq_iff_iff.mpr hiff

/-- The tagged singletons rule out countable metacompactness and finite covering dimension. -/
theorem tagged_obstruction [Uncountable E] :
    InseparableSequence (level h) ∧ ¬ CountablyMetacompactSpace (Space (copies C)) ∧
      ¬ FiniteDimensionalSpace (Space (copies C)) :=
  ⟨independent_levels h, (independent_levels h).not_countablyMetacompact,
    (independent_levels h).not_finiteDimensional⟩

end Punctured

end TopologyByExample.Independence
