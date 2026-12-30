/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.GraphDimension
public import TopologyByExample.Spaces.ColourGraph.CoverValues
import Mathlib.Topology.Instances.Irrational

/-!
# Ultraparacompact rational and irrational parts of the interval graph

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open TopologicalSpace

/-- Colours whose underlying real value is rational. -/
def rational : Set unitInterval := Subtype.val ⁻¹' range ((↑) : ℚ → ℝ)

private theorem part {S : Set ℝ} (hd : Dense Sᶜ) :
    ZeroDimensionalSpace ((Subtype.val : unitInterval → ℝ) ⁻¹' S) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h)
    fun x U hx hu ↦ ?_
  let A : Set unitInterval := Subtype.val ⁻¹' S
  let f : A → ℝ := fun y ↦ y.val.val
  have hf : IsInducing f := IsInducing.subtypeVal.comp IsInducing.subtypeVal
  obtain ⟨W,hw,rfl⟩ := hf.isOpen_iff.mp hu
  obtain ⟨r,s,⟨hr,hs⟩,ht⟩ := mem_nhds_iff_exists_Ioo_subset.mp
    (hw.mem_nhds (show f x ∈ W from hx))
  obtain ⟨a,ha,hr',ha'⟩ := hd.exists_between hr
  obtain ⟨b,hb,hb',hs'⟩ := hd.exists_between hs
  have he : f ⁻¹' Ioo a b = f ⁻¹' Icc a b := by
    ext y
    have hy : f y ∈ S := y.property
    exact ⟨fun h ↦ ⟨h.1.le,h.2.le⟩,fun h ↦
      ⟨lt_of_le_of_ne h.1 fun e ↦ ha (e.symm ▸ hy),
       lt_of_le_of_ne h.2 fun e ↦ hb (e ▸ hy)⟩⟩
  exact ⟨_,⟨he.symm ▸ isClosed_Icc.preimage hf.continuous,
    isOpen_Ioo.preimage hf.continuous⟩,⟨ha',hb'⟩,
    fun _ h ↦ ht ⟨hr'.trans h.1,h.2.trans hs'⟩⟩

/-- Rational cuts give the irrational colours a clopen base. -/
theorem irrational_zero : ZeroDimensionalSpace (rationalᶜ : Set unitInterval) := by
  change ZeroDimensionalSpace ((Subtype.val : unitInterval → ℝ) ⁻¹' (range ((↑) : ℚ → ℝ))ᶜ)
  exact part (by rw [compl_compl]; exact Rat.denseRange_cast)

/-- Irrational cuts give the rational colours a clopen base. -/
theorem rational_zero : ZeroDimensionalSpace rational := part dense_irrational

/-- The rational and irrational colour classes are ultraparacompact
subspaces of the graph. -/
theorem two_ultraparacompact_parts :
    UltraparacompactSpace (graph.value ⁻¹' rational) ∧
    UltraparacompactSpace (graph.value ⁻¹' rationalᶜ) := by
  have := rational_zero
  have := irrational_zero
  exact ⟨(graph.over _).ultraparacompact base_clopen binary_code.some,
    (graph.over _).ultraparacompact base_clopen binary_code.some⟩

/-- The covering dimension of the interval graph is at most one. -/
theorem dimension_upper : DimAtMostOneSpace Space := by
  have := rational_zero
  have := irrational_zero
  exact graph.dimension_one base_clopen binary_code.some _ _ (union_compl_self rational)

/-- Its two vertical pieces also give a countable zero-dimensional cover. -/
theorem countable_dimensional : CountableDimensionalSpace Space := by
  have : CountableDimensionalSpace unitInterval := by
    let S : ℕ → Set unitInterval := fun n ↦ if n = 0 then rational else rationalᶜ
    refine ⟨S,eq_univ_of_forall fun x ↦ ?_,fun n ↦ ?_⟩
    · by_cases hx : x ∈ rational
      · exact mem_iUnion.mpr ⟨0,hx⟩
      exact mem_iUnion.mpr ⟨1,hx⟩
    cases n
    · exact rational_zero
    exact irrational_zero
  exact graph.countable_dimensional

end TopologyByExample.ColourGraph
