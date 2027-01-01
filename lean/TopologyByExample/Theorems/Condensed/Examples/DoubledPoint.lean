/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactTests.DoubledPointExamples
public import TopologyByExample.Theorems.Condensed.ChartSubobjects
public import TopologyByExample.Theorems.Condensed.SubobjectColimit
import TopologyByExample.Theorems.Condensed.FilteredSubobjects
import TopologyByExample.Theorems.Condensed.DoubledPoint

/-!
# Quasicompact condensed sets with unfiltered qcqs subobject posets

Splitting either the limit of a convergent sequence or a free ultrafilter gives
a quasicompact condensed set covered by two qcqs subobjects with no common upper bound.
Both examples fail categorical compactness but remain ordinary colimits of their qcqs pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open CategoryTheory
open scoped Topology OnePoint

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

/-- The two charts suffice to recover the whole object as an ordinary colimit. -/
noncomputable def isColimitWithOrigins {K : Type u} [TopologicalSpace K]
    [CompactSpace K] [T2Space K] (p : K) :
    Limits.IsColimit (qcqsCocone (obj (WithOrigins K p Bool))) :=
  isColimitOfQcqsCover (fun i : ULift.{u + 1} Bool ↦ chartSubobject p i.down)
    (jointlyEpi_chartSubobjects p)

/-- Splitting a nonisolated point gives a quasicompact condensed set whose qcqs
subobject poset fails filteredness despite a jointly epimorphic pair of qcqs charts. -/
theorem quasicompact_not_filtered_withOrigins {K : Type u} [TopologicalSpace K]
    [CompactSpace K] [T2Space K] (p : K) [(𝓝[≠] p).NeBot] :
    Quasicompact (obj (WithOrigins K p Bool)) ∧
      ¬Quasiseparated (obj (WithOrigins K p Bool)) ∧
      ¬IsFiltered (QcqsSubobject (obj (WithOrigins K p Bool))) ∧
      JointlyEpi (Y := fun i : ULift.{u + 1} Bool ↦ (chartSubobject p i.down).val)
        (fun i ↦ (chartSubobject p i.down).val.arrow) ∧
      ¬IsFinitelyPresentable.{u + 1} (obj (WithOrigins K p Bool)) :=
  ⟨quasicompact_withOrigins p, fun h ↦ not_isFiltered_qcqsSubobject p h.isFiltered_qcqsSubobject,
    not_isFiltered_qcqsSubobject p, jointlyEpi_chartSubobjects p,
    not_isFinitelyPresentable_withOrigins p⟩

/-- The countable example obtained by splitting the limit of a convergent sequence. -/
theorem quasicompact_not_filtered_doubledLimit :
    Quasicompact (obj (WithOrigins (OnePoint ℕ) ∞ Bool)) ∧
      ¬Quasiseparated (obj (WithOrigins (OnePoint ℕ) ∞ Bool)) ∧
      ¬IsFiltered (QcqsSubobject (obj (WithOrigins (OnePoint ℕ) ∞ Bool))) ∧
      JointlyEpi (Y := fun i : ULift.{1} Bool ↦ (chartSubobject (∞ : OnePoint ℕ) i.down).val)
        (fun i ↦ (chartSubobject ∞ i.down).val.arrow) ∧
      ¬IsFinitelyPresentable.{1} (obj (WithOrigins (OnePoint ℕ) ∞ Bool)) :=
  quasicompact_not_filtered_withOrigins (∞ : OnePoint ℕ)

/-- The example obtained by splitting a free ultrafilter on the natural numbers. -/
theorem quasicompact_not_filtered_doubleUltrafilter :
    Quasicompact (obj DoubleUltrafilter.Space) ∧
      ¬Quasiseparated (obj DoubleUltrafilter.Space) ∧
      ¬IsFiltered (QcqsSubobject (obj DoubleUltrafilter.Space)) ∧
      JointlyEpi (Y := fun i : ULift.{1} Bool ↦ (chartSubobject DoubleUltrafilter.point i.down).val)
        (fun i ↦ (chartSubobject DoubleUltrafilter.point i.down).val.arrow) ∧
      ¬IsFinitelyPresentable.{1} (obj DoubleUltrafilter.Space) := by
  have : (𝓝[≠] DoubleUltrafilter.point).NeBot := by
    rw [Filter.neBot_iff, Ne, ← isOpen_singleton_iff_punctured_nhds]
    intro h
    apply Charts.not_isClosed_doubleUltrafilter
    rw [show {x | Charts.sheet DoubleUltrafilter.point false x =
      Charts.sheet DoubleUltrafilter.point true x} = {DoubleUltrafilter.point}ᶜ from
        Charts.chart_equalizer Bool.false_ne_true]
    exact h.isClosed_compl
  exact quasicompact_not_filtered_withOrigins DoubleUltrafilter.point

end TopologyByExample.CondensedTopology.Ordinary
