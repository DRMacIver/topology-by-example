/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Sliced.Capture
public import TopologyByExample.Theorems.Transversal.Sliced.Grid
public import TopologyByExample.Theorems.Transversal.Sliced.Small
public import TopologyByExample.Theorems.Transversal.Apex
public import TopologyByExample.Theorems.FrechetAlpha
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Cofinite capture on every row together with the fourth gap

A suitable maximal almost disjoint family gives a countably infinite
Hausdorff example with a single nonisolated point. The only set-theoretic
input for the general implication is the thinning property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Sliced

open Orthogonal
open scoped Cardinal

/-- The two slices give the fourth gap. The thinning property supplies the stronger
selection conclusion for arbitrary arrays with full hits on every thinning. -/
theorem of_mad {M : Set (Set ℕ)} (hm : IsMaximalAlmostDisjointFamily M)
    (hi : M.Infinite) (ht : Escapes M) :
    ∃ t : TopologicalSpace ℕ, @T2Space ℕ t ∧ @AlmostDiscreteSpace ℕ t ∧
      @FrechetUrysohnSpace ℕ t ∧ @StronglyFrechetUrysohn ℕ t ∧
      @Space .four ℕ t ∧ ¬@Space .three ℕ t ∧
      (∀ x, @AllRowsAt ℕ t x) ∧ @UnrestrictedFullTransversalDichotomy ℕ t ∧
      @FullTransversalDichotomy ℕ t ∧ ¬@PartialTransversalDichotomy ℕ t := by
  obtain ⟨F, A, B, hf, he, ha, hc, hp⟩ := exists_pair hm hi ht
  let := topology A
  have h₄ : Space .four ℕ := four hp
  have hn : ¬Space .three ℕ := not_three hp
  have hfr : FrechetUrysohnSpace ℕ := Apex.frechet 0 (Avoids A)
  have hall (x : ℕ) : AllRowsAt x := by
    by_cases hx : x = 0
    · subst x
      exact allRowsAt hf he ha hc
    have ho : IsOpen ({x} : Set ℕ) := Apex.isolated 0 (Avoids A) x hx
    intro s hs
    exact ((hs 0).2.1 (((hs 0).2.2 _ (ho.mem_nhds rfl)).of_sdiff (finite_singleton x))).elim
  have hu : UnrestrictedFullTransversalDichotomy ℕ := ⟨fun x ↦ (hall x).unrestricted⟩
  obtain ⟨b, hb⟩ := hp.many.nonempty
  exact ⟨topology A, Apex.hausdorff 0 (Avoids A),
    Apex.almost 0 (Avoids A) (hp.orthogonal _ hb) (hp.infinite _ hb),
    hfr, StronglyFrechetUrysohn.of_alphaFour, h₄, hn, hall, hu, hu.full,
    fun h ↦ hn (three_of_four_partial h₄ h)⟩

/-- If the bounding number is the continuum, a countable strongly Fréchet–Urysohn
space can have cofinite capture on every row while failing even α₃. -/
theorem exists_space (h : CardinalCharacteristics.boundingNumber = 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ Infinite X ∧
      T2Space X ∧ AlmostDiscreteSpace X ∧ FrechetUrysohnSpace X ∧
      StronglyFrechetUrysohn X ∧ Space .four X ∧ ¬Space .three X ∧
      (∀ x : X, AllRowsAt x) ∧ UnrestrictedFullTransversalDichotomy X ∧
      FullTransversalDichotomy X ∧ ¬PartialTransversalDichotomy X := by
  obtain ⟨M, hm, hi, ht⟩ := of_bounding h
  obtain ⟨t, hs⟩ := of_mad hm hi ht
  exact ⟨ℕ, t, inferInstance, inferInstance, hs⟩

/-- A maximal almost disjoint family of size below the dominating number
gives the same example without the bounding number hypothesis. -/
theorem exists_space_of_almostDisjoint_lt
    (h : CardinalCharacteristics.almostDisjointNumber < CardinalCharacteristics.dominatingNumber) :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ Infinite X ∧
      T2Space X ∧ AlmostDiscreteSpace X ∧ FrechetUrysohnSpace X ∧
      StronglyFrechetUrysohn X ∧ Space .four X ∧ ¬Space .three X ∧
      (∀ x : X, AllRowsAt x) ∧ UnrestrictedFullTransversalDichotomy X ∧
      FullTransversalDichotomy X ∧ ¬PartialTransversalDichotomy X := by
  obtain ⟨M, hm, hi, ht⟩ := of_almostDisjoint_lt h
  obtain ⟨t, hs⟩ := of_mad hm hi ht
  exact ⟨ℕ, t, inferInstance, inferInstance, hs⟩

end TopologyByExample.Alpha.Transversal.Sliced
