/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.ClopenTransversalSeed
public import TopologyByExample.Theorems.PolishSpacesAtlasBase
import all TopologyByExample.Theorems.PolishSpacesAtlasBase
import all TopologyByExample.Theorems.PolishSpacesCore
import Mathlib.Tactic.TypeStar

/-!
# Subspaces of strips over zero-dimensional spaces

Splitting the height coordinate into rational and irrational levels gives
a two-piece zero-dimensional cover. The argument applies to every subspace
of the strip that is separable and metrizable.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Topology TopologicalSpace Set

namespace TopologyByExample

namespace PolishSpaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Only the real coordinate has to be split to bound the dimension of a strip. -/
theorem dimAtMostOne_of_strip [MetrizableSpace X] [SecondCountableTopology X]
    [ZeroDimensionalSpace Y] {f : X → Y × ℝ} (hf : IsInducing f) : DimAtMostOneSpace X := by
  let _ : MetricSpace X := metrizableSpaceMetric X
  let cut (A : Set ℝ) := {x : X | (f x).2 ∈ A}
  have piece (A : Set ℝ) (hd : Dense Aᶜ) : ZeroDimensionalSpace (cut A) := by
    have : ZeroDimensionalSpace A :=
      zeroDimensional_of_embedding_real_dense_compl IsEmbedding.subtypeVal
        (by simpa using hd)
    let g : cut A → Y × A := fun x ↦ ((f x.val).1, ⟨(f x.val).2, x.property⟩)
    apply zeroDimensionalSpace_of_isInducing (f := g)
    apply (IsInducing.id.prodMap IsInducing.subtypeVal).of_comp_iff.mp
    exact hf.comp IsInducing.subtypeVal
  let Q := range ((↑) : ℚ → ℝ)
  have : ZeroDimensionalSpace (cut Q) := piece Q dense_irrational
  have : ZeroDimensionalSpace (cut Qᶜ) := piece Qᶜ (by
    rw [compl_compl]
    exact Rat.denseRange_cast)
  exact dimAtMostOne_of_union_two_zeroDimensional (cut Q) (cut Qᶜ)
    (eq_univ_of_forall fun x ↦ em ((f x).2 ∈ Q))

/-- Products of zero-dimensional separable metrizable spaces with subspaces of the line. -/
theorem dimAtMostOne_prod_realEmbedding [ZeroDimensionalSpace X] [SecondCountableTopology X]
    [MetrizableSpace X] [h : EmbeddableInRealLine Y] : DimAtMostOneSpace (X × Y) := by
  obtain ⟨f, hf⟩ := h.out
  have : MetrizableSpace Y := hf.metrizableSpace
  have : SecondCountableTopology Y := hf.isInducing.secondCountableTopology
  exact dimAtMostOne_of_strip (IsInducing.id.prodMap hf.isInducing)

/-- The same product bound with the factors reversed. -/
theorem dimAtMostOne_realEmbedding_prod [EmbeddableInRealLine X] [ZeroDimensionalSpace Y]
    [SecondCountableTopology Y] [MetrizableSpace Y] : DimAtMostOneSpace (X × Y) :=
  (Homeomorph.dimAtMostOneSpace_iff (Homeomorph.prodComm X Y)).mpr
    dimAtMostOne_prod_realEmbedding

end PolishSpaces

namespace ClopenTransversalSeed

open Conj5ThinSeed Conj5CantorCenters

/-- The compact-transversal Cantor strip has dimension at most one. -/
theorem dimAtMostOne : DimAtMostOneSpace Space := by
  have : ZeroDimensionalSpace Horizontal :=
    zeroDimensionalSpace_of_isInducing cantorSetHomeomorphNatToBool.isInducing
  exact PolishSpaces.dimAtMostOne_of_strip (Y := Horizontal) IsInducing.subtypeVal

/-- An isolated point would isolate a point of the Cantor transversal. -/
theorem no_isolated : ¬HasIsolatedPoint Space := by
  rintro ⟨x, ho⟩
  obtain ⟨y, hy, c, he⟩ := clopen_meets_transversal ⟨isClosed_singleton, ho⟩
    (singleton_nonempty x)
  have : PerfectSpace Horizontal := cantor_perfectSpace
  apply not_isOpen_singleton c
  have hpre : sectionMap ⁻¹' {x} = {c} := by
    have hcx : sectionMap c = x := he.trans (mem_singleton_iff.mp hy)
    ext d
    rw [mem_preimage, mem_singleton_iff, mem_singleton_iff, ← hcx]
    exact ⟨fun h ↦ congrArg projection h, congrArg sectionMap⟩
  exact hpre ▸ ho.preimage continuous_sectionMap

end ClopenTransversalSeed

end TopologyByExample
