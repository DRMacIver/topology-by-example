/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsSelectionTraces
public import TopologyByExample.Theorems.PseudocompactMeta
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.Compactness

/-!
# Continuous pointwise limits from pseudocompactness

In a pseudocompact space, countably many continuous real functions have
compact joint range. Thus each ultrafilter limit of a sequence of sections
of a separately continuous function agrees on every countable subset
with an actual section.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.Alpha.SemitopologicalGroups

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [PseudocompactSpace X]

/-- Metric images of pseudocompact spaces are compact. -/
theorem compact_range {W : Type*} [TopologicalSpace W] [MetrizableSpace W]
    {e : X → W} (he : Continuous e) : IsCompact (range e) := by
  rw [isCompact_iff_compactSpace]
  have : ParacompactSpace (range e) := paracompactSpace_of_pseudoMetrizableSpace
  have := PseudocompactSpace.of_surjective he.rangeFactorization rangeFactorization_surjective
  exact compactSpace_of_pseudocompact_metacompact

/-- Countably many real coordinates on a pseudocompact space realise their
ultrafilter limits at a single point. -/
theorem realize {I : Type*} [Countable I] (u : Ultrafilter ℕ) (a : ℕ → X)
    (f : I → X → ℝ) (hf : ∀ i, Continuous (f i)) :
    ∃ x, ∀ i, Tendsto (fun n ↦ f i (a n)) (u : Filter ℕ) (𝓝 (f i x)) := by
  let e (x : X) (i : I) := f i x
  have he : Continuous e := continuous_pi hf
  have hk := compact_range he
  obtain ⟨_, ⟨x, rfl⟩, ht⟩ := hk.ultrafilter_le_nhds' (u.map (e ∘ a))
    (mem_map.mpr (Eventually.of_forall fun _ ↦ mem_range_self _))
  exact ⟨x, tendsto_pi_nhds.mp (show Tendsto (e ∘ a) (u : Filter ℕ) (𝓝 (e x)) from ht)⟩

/-- Under the trace hypotheses, an ultrafilter limit of sections is continuous. -/
theorem continuous_limit (h : TraceHypothesis Y) (u : Ultrafilter ℕ) (a : ℕ → X)
    (f : X → Y → ℝ) (hx : ∀ y, Continuous (fun x ↦ f x y))
    (hy : ∀ x, Continuous (f x)) :
    ∃ g : Y → ℝ, Continuous g ∧
      ∀ y, Tendsto (fun n ↦ f (a n) y) (u : Filter ℕ) (𝓝 (g y)) := by
  choose z hz using fun y ↦ realize u a (fun _ : Unit ↦ fun x ↦ f x y) (fun _ ↦ hx y)
  let g (y : Y) := f (z y) y
  have ht (y) : Tendsto (fun n ↦ f (a n) y) (u : Filter ℕ) (𝓝 (g y)) := hz y ()
  refine ⟨g, continuous_of_countable_traces h ?_
    (e := fun y n ↦ f (a n) y) (continuous_pi fun n ↦ hy (a n)) ?_, ht⟩
  · intro D hd
    have := hd.to_subtype
    obtain ⟨x, h⟩ := realize u a (fun y : D ↦ fun x ↦ f x y.val) (fun y ↦ hx y.val)
    exact ⟨f x, hy x, fun y hy ↦ tendsto_nhds_unique (ht y) (h ⟨y, hy⟩)⟩
  intro y z he
  exact tendsto_nhds_unique (ht y)
    ((ht z).congr' (Eventually.of_forall fun n ↦ (congrFun he n).symm))

end TopologyByExample.Alpha.SemitopologicalGroups
