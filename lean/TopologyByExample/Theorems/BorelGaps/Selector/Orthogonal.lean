/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Selector.Sums
public import TopologyByExample.Theorems.BorelGaps.Selector.Support
public import TopologyByExample.Theorems.Transversal.Separation.Ideals

/-!
# Selecting outside the orthogonal of a direct sum

An exceptional section allows the usual one-column selection. If every
section is in the corresponding orthogonal, the only possible failure
is infinite support. The transversal of occupied columns then works.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function MeasureTheory

namespace TopologyByExample.Alpha.Transversal.Separation

variable {ι : Type} [Countable ι] {X : ι → Type} [∀ i, Countable (X i)]
  {I : ∀ i, Set (Set (X i))}

/-- A selector for the orthogonal of a direct sum of bipolar families,
given Borelness and selectors for all component orthogonals. -/
theorem uniformlyFrechet_orth_directSum (hi : ∀ i, Bipolar (I i))
    (hm : ∀ i, MeasurableSet (incidence (orth (I i))))
    (h : ∀ i, UniformlyFrechet (orth (I i))) : UniformlyFrechet (orth (directSum I)) := by
  classical
  let J := directSum fun i ↦ orth (I i)
  let T := incidence J
  have ht : MeasurableSet T := measurableSet_incidence_directSum hm
  have hsub : orth (directSum I) ⊆ J :=
    fun _ ha ↦ ((mem_orth_directSum_iff hi).mp ha).2
  obtain ⟨F, hf, hs⟩ := uniformlyFrechet_directSum hm h
  obtain ⟨G, hg, hp⟩ := exists_measurable_transversal X
  refine ⟨fun u ↦ if u ∈ T then G u else F u, Measurable.ite ht hg hf, fun u hu ↦ ?_⟩
  by_cases ht' : u ∈ T
  · simp only [ite_eq_left ht']
    obtain ⟨ha, hb, he⟩ := hp u
    have hin : (Sigma.fst '' codeSet u).Infinite :=
      fun hfin ↦ hu ((mem_orth_directSum_iff hi).mpr ⟨hfin, ht'⟩)
    refine ⟨ha, .of_image Sigma.fst (by rwa [he]), subset_bipolar _ ?_⟩
    exact fun i ↦ (hi i).finite_mem (hb i).finite
  simp only [ite_eq_right ht']
  obtain ⟨ha, hin, ho⟩ := hs u ht'
  exact ⟨ha, hin, orth_antitone hsub ho⟩

end TopologyByExample.Alpha.Transversal.Separation
