/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.SmallChange.Charts
public import TopologyByExample.Forcing.Cichon.SmallChange.Positive
public import TopologyByExample.Forcing.Cichon.SmallChange.Windows

/-!
# Ground tables for every later transitive extension

In sufficiently closed grounds the change of codes for each ideal
continues to work in every larger transitive model, including those
with new reals. Finite and arithmetic tests supply both translations
of null codes. All the tables for category are already countable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open Filter

/-- Every outer transitive model has both presentations of the ideals. -/
def HasCodeTables (M : Set ZFSet.{u}) : Prop :=
  ∀ N [TransitiveModel N], M ⊆ N → CodeCharts N

variable {M N : Set ZFSet.{u}}

theorem HasCodeTables.mono (h : HasCodeTables M) (hs : M ⊆ N) : HasCodeTables N :=
  fun _ _ hN => h _ (hs.trans hN)

theorem HasCodeTables.charts [TransitiveModel M] (h : HasCodeTables M) : CodeCharts M :=
  h _ (Set.Subset.refl _)

open NullTrees in
private theorem null_eq [TransitiveModel N] (ht : chart ∈ N)
    (hf : ∀ x, Inside N x → Inside N (forward x))
    (hb : ∀ x, Inside N x → Inside N (backward x)) : NullIn N = TreeNullIn N := by
  funext A
  apply propext
  constructor
  · rintro ⟨hs, z, hz, he⟩
    obtain ⟨c, hc, hr⟩ := read_sequence ht (hf z hz)
    have hp := forward_supports hc hr
    exact ⟨hs, c, (Family.iff.mp hc).1, valid hc hp,
      fun a ha => miss hp (mem_cantorRealsIn.mp (hs ha)).2 (he a ha)⟩
  · rintro ⟨hs, c, _, hc, he⟩
    obtain ⟨z, hz, hr⟩ := read_real ht hc.1
    refine ⟨hs, _, hb z hz, fun a ha => ?_⟩
    exact (hr.valid hc).visits (hr.uncovered (mem_cantorRealsIn.mp (hs ha)).2 (he a ha))

/-- No restriction on the intervening forcings or on their number is needed. -/
theorem eventually_codeTables : ∀ᶠ s in hulls.{u}, HasCodeTables s.model.carrier := by
  filter_upwards [(Cantor.chart_fixed id Cantor.encode).in_ground,
    (Cantor.chart_fixed Cantor.encode id).in_ground, Cantor.holeChart_fixed.in_ground,
    Cantor.stageChart_fixed.in_ground, NullTrees.chart_fixed.in_ground,
    NullTrees.test_forward.real, NullTrees.test_backward.real]
    with s h₁ h₂ h₃ h₄ ht hf hb N _ hs
  exact ⟨⟨hs h₁, hs h₂, hs h₃, hs h₄⟩, hs ht, null_eq (hs ht) (hf N hs) (hb N hs)⟩

end TopologyByExample.Forcing.Reflection
