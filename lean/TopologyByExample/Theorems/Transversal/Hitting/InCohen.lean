/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.MatchBlocks
public import TopologyByExample.Theorems.Transversal.Hitting.Remainder
public import TopologyByExample.Theorems.CohenAlpha.Model
import all TopologyByExample.Axioms.SetTheoryFoundation
import Mathlib.Tactic.TypeStar

/-!
# Selectors and splitting under the Cohen trace hypothesis

Each positive restriction has a positive selector for every partition
into finite blocks. It also admits a partition into countably many
positive sets. These statements require only the three trace hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal.Separation

namespace RowGraphs

open TopologyByExample.Alpha.Matrix Triple

open SetTheory.CohenRowTraces Timing.Ultra Filter

variable {F : Set (ℕ → ℕ)} {I : Set ℕ}

/-- On each positive set one can select at most one point per finite
block and keep the set positive. -/
theorem positive_selector (h : Hypothesis) (hi : I ∉ bounded F)
    (d : ℕ → ℕ) (hd : ∀ i, {n ∈ I | d n = i}.Finite) :
    ∃ A ⊆ I, InjOn d A ∧ A ∉ bounded F := by
  obtain ⟨J, hc, hs, he⟩ := small_tests h.1 h.2.1 hi
  obtain ⟨A, ha, hinj, hm⟩ := match_blocks d hd J (hc.trans_lt h.2.2)
  refine ⟨A, ha, hinj, fun hn ↦ ?_⟩
  obtain ⟨Z, hz, hf⟩ := he A hn
  exact hm Z hz (hs Z hz).1 (hs Z hz).2 hf

/-- Every positive set splits into countably many positive parts. -/
theorem positive_colours (h : Hypothesis) (hi : I ∉ bounded F) :
    ∃ c : ℕ → ℕ, ∀ i, {n ∈ I | c n = i} ∉ bounded F := by
  obtain ⟨J, hc, hs, he⟩ := small_tests h.1 h.2.1 hi
  obtain ⟨c, hm⟩ := Cohen.colours J (hc.trans_lt h.2.2)
  refine ⟨c, fun i hn ↦ ?_⟩
  obtain ⟨Z, hz, hf⟩ := he _ hn
  exact hm Z hz (hs Z hz).2 i (hf.subset fun _ h ↦ ⟨h.1, (hs Z hz).1 h.1, h.2⟩)

/-- In particular no maximal ideal has the representation. -/
theorem no_ultrafilter (h : Hypothesis) (p : Ultrafilter ℕ) (F : Set (ℕ → ℕ)) :
    dual p ≠ bounded F := by
  intro he
  have hn : Set.univ ∉ dual p := fun h ↦ h univ_mem
  rw [he] at hn
  obtain ⟨c, hc⟩ := positive_colours h hn
  rw [← he] at hc
  have hm (i : ℕ) : {n ∈ Set.univ | c n = i} ∈ p := Classical.byContradiction (hc i)
  obtain ⟨n, hn, hm⟩ := Filter.nonempty_of_mem (inter_mem (hm 0) (hm 1))
  exact Nat.zero_ne_one (hn.2.symm.trans hm.2)

/-- Both consequences hold on the sets of labels failing cofinite capture
in any fixed array of converging sets. -/
theorem positive_on_rows (h : Hypothesis) {X : Type*} [TopologicalSpace X]
    {x : X} {s : ℕ → Set X} (hs : Rows x s) (hi : I ∉ rowIdeal .cofinite x s) :
    (∃ c : ℕ → ℕ, ∀ i, {n ∈ I | c n = i} ∉ rowIdeal .cofinite x s) ∧
    ∀ d : ℕ → ℕ, (∀ i, {n ∈ I | d n = i}.Finite) →
      ∃ A ⊆ I, InjOn d A ∧ A ∉ rowIdeal .cofinite x s := by
  obtain ⟨F, he⟩ := of_rows hs
  rw [he] at hi ⊢
  exact ⟨positive_colours h hi, positive_selector h hi⟩

/-- Closure below 𝔟 holds for every ideal under these hypotheses. -/
theorem cohen_closed (h : Hypothesis) (B : Set (Set ℕ)) (hb : WeakLaw B) :
    ClosedBelowBounding B :=
  RowPseudo.all_iff.mpr (le_antisymm pseudoIntersectionNumber_le_boundingNumber
    (h.bounding.trans_le aleph_one_le_pseudoIntersectionNumber)) B hb

/-- The equality 𝔭 = 𝔟 is insufficient for universal display, even on
ideals dual to free ultrafilters. -/
theorem cohen_obstruction (h : Hypothesis) :
    pseudoIntersectionNumber = boundingNumber ∧ boundingNumber < 𝔠 ∧
      ¬ ∀ B H T : Set (Set ℕ), Nested B H T →
        ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Displays x B H T := by
  refine ⟨RowPseudo.all_iff.mp (cohen_closed h), h.gap.trans_le dominatingNumber_le_continuum, ?_⟩
  intro hu
  obtain ⟨p, hp, -⟩ := extend Timing.law_fin
  obtain ⟨F, he⟩ := universal_iff.mp hu _ (weak hp)
  exact no_ultrafilter h p F he

end RowGraphs

end TopologyByExample.Alpha
