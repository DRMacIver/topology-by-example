/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Ratio
public import TopologyByExample.Theorems.LuzinResolution.Space
import Mathlib.Topology.InductiveDimension.Functions
import Mathlib.Tactic.FunProp

/-!
# Zero-dimensional parts of a resolution

Retain only base coordinates and free values in a zero-dimensional subset
of the line. Each individual graph is zero-dimensional. The full subspace
embeds in their product together with the restricted base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace ZeroLayers

/-- Only free values are restricted beyond the base coordinates. -/
def trace (E A : Set ℝ) : Set (Space E) :=
  {p | t p ∈ A ∧ u p ∈ A ∧ v p ∈ A ∧ ∀ x, Over p x → z x p ∈ A}

/-- The trace is zero-dimensional even when uncountably many
coordinates are present. -/
theorem zero_trace (E A : Set ℝ) [ZeroDimensionalSpace A] :
    ZeroDimensionalSpace (trace E A) := by
  let M := A × A × A
  let d (x : E) (b : M) := b.2.2.val + |b.1.val - x.val|
  let f (x : E) (b : M) := b.2.1.val + signal x b.1.val
  have hd (x : E) : Continuous (d x) := by dsimp [d, M]; fun_prop
  have hf (x : E) : Continuous (f x) := by dsimp [f, M]; fun_prop
  let G (x : E) := graph A (d x) (f x)
  have hG (x : E) : ZeroDimensionalSpace (G x) := zero_graph (hd x) (hf x)
  let g (p : trace E A) : M :=
    (⟨t p.val, p.property.1⟩, ⟨u p.val, p.property.2.1⟩, ⟨v p.val, p.property.2.2.1⟩)
  have hg : Continuous g := by unfold g; fun_prop
  let k (p : trace E A) : M × ((x : E) → G x) :=
    (g p, fun x ↦ ⟨(g p, z x p.val), law x p.val, fun h ↦ p.property.2.2.2 x
      (Classical.byContradiction fun hn ↦ (denominator_pos hn).ne' h)⟩)
  have hk : Continuous k := hg.prodMk (continuous_pi fun x ↦
    (hg.prodMk ((continuous_z x).comp continuous_subtypeVal)).subtype_mk _)
  let j (p : M × ((x : E) → G x)) : Box × (E → ℝ) :=
    ((p.1.1.val, p.1.2.1.val, p.1.2.2.val), fun x ↦ (p.2 x).val.2)
  have hj : Continuous j := by dsimp [j, M]; fun_prop
  have he : IsInducing (j ∘ k) := IsInducing.subtypeVal.comp IsInducing.subtypeVal
  exact (IsInducing.of_comp hk hj he).hasSmallInductiveDimensionLT inferInstance

end ZeroLayers

end TopologyByExample.LuzinResolution
