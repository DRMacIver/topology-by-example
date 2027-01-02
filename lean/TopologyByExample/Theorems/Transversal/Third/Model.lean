/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Third.Full
public import TopologyByExample.Theorems.Transversal.Third.Converse
public import TopologyByExample.Theorems.AlphaTimingTests.Third
public import TopologyByExample.Theorems.Transversal.Embedding
import TopologyByExample.Theorems.FrechetAlpha
import all TopologyByExample.Axioms.SetTheoryFoundation
import all TopologyByExample.Theorems.AlphaInjection

/-!
# The full transversal dichotomy with α₃ and failure of α₂

Under 𝔭 = 𝔠 we can prescribe the dual ideal of any free ultrafilter
for each of the three row ideals. The model has a strongly Fréchet–Urysohn
countable power and satisfies the full dichotomy exactly when the
ultrafilter is a P-point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set
open scoped Cardinal

namespace TopologyByExample.Alpha.Transversal.Third

open SetTheory Triple Timing Timing.Ultra CardinalCharacteristics

/-- For three equal bounds dual to an ultrafilter, the full dichotomy
at the distinguished point holds exactly for a P-point. -/
theorem fullAt_iff {m : PowerMatrices.Data} {p q : Ultrafilter ℕ}
    (h : Built m p (dual q) (dual q) (dual q)) :
    FullAt (corner m) ↔ IsPPointUltrafilter q :=
  ⟨pPoint_of_fullAt h, fun hq ↦ fullAt hq h⟩

/-- Each free ultrafilter gives an optimal model for its three equal
dual ideals, with the full dichotomy governed by the P-point property. -/
theorem of_ultrafilter (h : pseudoIntersectionNumber = 𝔠) {q : Ultrafilter ℕ}
    (hq : IsFreeUltrafilter q) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Model x ∧
      Optimal x (dual q) (dual q) (dual q) ∧ (FullAt x ↔ IsPPointUltrafilter q) ∧
      Selects .three x ∧ ¬Selects .two x := by
  have hw := weak hq
  have hc : Nested (dual q) (dual q) (dual q) := ⟨hw, hw, hw, Subset.rfl, Subset.rfl⟩
  have hn : dual q ≠ univ := fun he ↦ (law hq).proper (he.symm ▸ mem_univ _)
  obtain ⟨m, _, hm⟩ := construct h hc (tall q) hn
  exact ⟨_, _, _, model m, hm.optimal, fullAt_iff hm,
    (hm.optimal.selects_iff .three).mpr ⟨tall q, meets q⟩,
    fun h₂ ↦ hn ((hm.optimal.selects_iff .two).mp h₂)⟩

/-- Under 𝔭 = 𝔠 a single point can satisfy α₃ and the full
transversal dichotomy while failing α₂. -/
theorem exists_point (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Model x ∧
      FullAt x ∧ Selects .three x ∧ ¬Selects .two x := by
  obtain ⟨_, hq⟩ := exists_filter h
  obtain ⟨X, t, x, hm, -, hf, he⟩ := of_ultrafilter h hq.1
  exact ⟨X, t, x, hm, hf.mpr hq, he⟩

/-- The same separation holds globally in a countable Hausdorff
almost discrete space with strongly Fréchet–Urysohn countable power. -/
theorem exists_space (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ T2Space X ∧ AlmostDiscreteSpace X ∧
      StronglyFrechetUrysohn X ∧ StronglyFrechetUrysohn (ℕ → X) ∧
      FullTransversalDichotomy X ∧ Space .three X ∧ ¬Space .two X := by
  obtain ⟨X, t, x, hm, hf, h₃, h₂⟩ := exists_point h
  have ht := (space_iff_at hm.isolated .three).mpr h₃
  have := hm.frechet
  have := three_four ht
  exact ⟨X, t, hm.countable, hm.hausdorff, hm.almostDiscrete, StronglyFrechetUrysohn.of_alphaFour,
    hm.power, (full_iff_at hm.isolated).mpr hf, ht, fun h ↦ h₂ (h.out x)⟩

end TopologyByExample.Alpha.Transversal.Third
