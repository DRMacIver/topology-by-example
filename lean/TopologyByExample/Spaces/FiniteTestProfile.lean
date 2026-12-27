/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestTailCover
public import TopologyByExample.Spaces.FiniteTestTailDiagonal
public import TopologyByExample.Spaces.FiniteTestTipBound
public import TopologyByExample.Spaces.FiniteTestCountable
public import TopologyByExample.Spaces.FiniteTestGeneral

/-!
# Separating tips and countable cuts

These criteria collect the separation consequences of small columns
and of stabilisation along an ordinal sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Cardinal

variable (D : Data)

open Space

/-- There is a sequence of length ω₁ of different tips along
which every test eventually becomes constant. -/
def HasTail : Prop := ∃ e, D.Stabilises e

/-- A single test suffices for every countable cut. -/
def CountableCuts : Prop := ∀ A : Set D.Y, A.Countable → ∃ i, D.Reads A i

/-- Only the finite and cofinite cuts can be separated. -/
def FiniteCuts : Prop := ∀ A : Set D.Y, D.LocalCut A → A.Finite ∨ Aᶜ.Finite

theorem pseudo_of_countableCuts (h : D.CountableCuts) : PseudonormalSpace D.Space :=
  D.pseudo_iff.mpr fun A ha ↦ D.local_of_reads (h A ha).choose_spec

theorem no_pseudo (hc : Uncountable D.Y) (h : D.FiniteCuts) :
    ¬ PseudonormalSpace D.Space := by
  let e := Infinite.natEmbedding D.Y
  intro hp
  rcases h (range e) (D.pseudo_iff.mp hp _ (countable_range e)) with hs | hs
  · exact infinite_range_of_injective e.injective hs
  exact not_countable_univ (α := D.Y) (((countable_range e).union hs.countable).mono
    fun x _ ↦ em (x ∈ range e))

theorem no_cwh (hc : D.SmallColumns) (hy : Uncountable D.Y) :
    ¬ CollectionwiseHausdorffSpace D.Space :=
  fun h ↦ not_countable ((D.separates_iff_small hc).mp (D.separates_of_cwh h))

theorem no_regular_large (hc : D.SmallColumns) (hy : 𝔠 < #D.Y) :
    ¬ RegularGDeltaDiagonal D.Space :=
  fun h ↦ hy.not_ge (hc.tip_bound (hc.separator h))

theorem no_normal (h : D.HasTail) : ¬ NormalSpace D.Space :=
  h.choose_spec.no_normal

theorem no_countablyParacompact (h : D.HasTail) : ¬ CountablyParacompactSpace D.Space :=
  h.choose_spec.no_countablyParacompact

theorem no_regular_diagonal (h : D.HasTail) : ¬ RegularGDeltaDiagonal D.Space :=
  h.choose_spec.no_regular_diagonal

theorem universal_submetric (hu : D.Universal) (hc : D.SmallColumns)
    (hy : #D.Y ≤ 𝔠) : SubmetrizableSpace D.Space :=
  (hc.submetric_iff_size (D.normal_of_universal hu)).mpr hy

end TopologyByExample.FiniteTests.Data
