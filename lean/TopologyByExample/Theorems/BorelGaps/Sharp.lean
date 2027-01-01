/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.Classification
public import TopologyByExample.Theorems.BorelGaps.Coanalytic
public import TopologyByExample.Theorems.BorelGaps.Comeagre.Trace
public import TopologyByExample.Theorems.BorelGaps.Local
public import TopologyByExample.Theorems.BorelGaps.Pieces.Obstruction

/-!
# The complexity dichotomy for orthogonals of analytic Fréchet ideals

In the absence of countable separation the compactness criterion
gives a tree of refinements. With countable separation, failure of
generation from the finite-set ideals supplies a closed set with
both colours dense, giving the same tree.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.Transversal.Separation

open MeasureTheory Control

variable {X : Type} [Countable X] {I : Set (Set X)}

/-- In the separated case the tree witness comes from a closed
set with both colours dense. -/
theorem tree_of_mixed {f : (ℕ → ℕ) → Set X} (hf : ∀ x, IsClopen {a | x ∈ f a})
    (hi : Bipolar (range f)) (hs : CountablySeparated (range f) (orth (range f)))
    (hn : ¬ Generated (range f)) :
    TreeWitness (range f) := by
  let J (i : Bool) := if i then orth (range f) else range f
  have ho : ∀ i, orth (J i) = J (!i) := by
    intro i
    cases i
    · rfl
    exact hi
  obtain ⟨p, hd⟩ := hs.exists_colours
  obtain ⟨F, hF, hne, -, hc⟩ := exists_closed_dense_colours_of_not_generated ho
    (colour_exact ho (p := p) hd) (colour_cover ho) hn
  have hf' : ∀ x, IsClosed {a | x ∈ f a} := fun x ↦ (hf x).isClosed
  obtain ⟨P, h₀, hU, hstep⟩ := Mixed.refinement_of_mixed hf' hi hd.symm hF hne
    (hc false) (hc true)
  exact Direct.tree_of_refinement hf' hi P h₀ hU hstep

/-- A tree witness rules out generation. -/
theorem TreeWitness.not_generated (ht : TreeWitness I) : ¬ Generated I := by
  have : PolishSpace (X → Bool) := {}
  intro hg
  have hc : CompleteCoanalytic (incidence (orth I)) :=
    ⟨analytic_compl_orth hg.bounds.1.analytic, ht.hard⟩
  exact hc.not_analytic hg.bounds.2.analytic

/-- An analytic Fréchet ideal lies outside the generated class exactly
when a single labelled tree realises the obstruction. -/
theorem Bipolar.tree_iff (hi : Bipolar I) (ha : AnalyticSet (incidence I)) :
    TreeWitness I ↔ ¬ Generated I := by
  refine ⟨TreeWitness.not_generated, fun hn ↦ ?_⟩
  obtain ⟨f, rfl, hf⟩ := presented_of_analytic ⟨_, hi.finite_mem finite_empty⟩ ha
  by_cases hs : CountablySeparated (range f) (orth (range f))
  · exact tree_of_mixed hf hi hs hn
  exact Direct.tree_of_not_separated hf hi hs

/-- On an analytic bipolar family, the obstruction to generation is
precisely complete coanalytic complexity of its orthogonal. -/
theorem Bipolar.complete_iff (hi : Bipolar I) (ha : AnalyticSet (incidence I)) :
    CompleteCoanalytic (incidence (orth I)) ↔ ¬ Generated I := by
  have : PolishSpace (X → Bool) := {}
  exact ⟨fun h hg ↦ h.not_analytic hg.bounds.2.analytic,
    fun hn ↦ ⟨analytic_compl_orth ha, ((hi.tree_iff ha).mpr hn).hard⟩⟩

/-- Either the pair is generated with both sides Fσδ, or the
orthogonal is complete coanalytic. -/
theorem Bipolar.dichotomy (hi : Bipolar I) (ha : AnalyticSet (incidence I)) :
    (Generated I ∧ FSigmaDelta (incidence I) ∧ FSigmaDelta (incidence (orth I))) ∨
      CompleteCoanalytic (incidence (orth I)) := by
  by_cases hg : Generated I
  · exact .inl ⟨hg, hg.bounds⟩
  exact .inr ((hi.complete_iff ha).mpr hg)

end TopologyByExample.Alpha.Transversal.Separation
