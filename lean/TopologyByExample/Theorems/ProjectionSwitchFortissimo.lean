/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Tactic.FinCases
import TopologyByExample.Spaces.UltraconnectedSupports
import TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.OrderMore
import TopologyByExample.Theorems.OrdinalCardinalityRemainder
import TopologyByExample.Theorems.OrdinalExamples
import TopologyByExample.Theorems.RadialMore
import TopologyByExample.Theorems.SeparationPairs
import TopologyByExample.Theorems.SparseTwin013
import TopologyByExample.Theorems.TinyBundle009
public import TopologyByExample.Theorems.ProjectionSwitch

/-!
# Changing compact coherence alone

In the Fortissimo space glued to Sierpiński space, a single isolated
point belongs to every neighbourhood of the nonisolated point. This gives
a local π-base there. Compact subsets are finite, so compact coherence
would imply that arbitrary intersections of open sets were open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.IndependentProjection

/-- An anticompact space cannot contain a copy of the unit interval. -/
theorem avoids_of_anticompact (X : Type) [TopologicalSpace X] [h : AnticompactSpace X] :
    MarkerAvoids unitInterval X := by
  rintro S _ ⟨e⟩
  have hs : IsCompact S := isCompact_iff_compactSpace.mpr (e.surjective.compactSpace e.continuous)
  have : Finite S := h.finite_of_isCompact S hs
  have : Infinite unitInterval := infinite_coe_iff.mpr (Icc_infinite zero_lt_one)
  have : Finite unitInterval := Finite.of_injective e e.injective
  exact _root_.not_finite unitInterval

open FortissimoSierpinski

private theorem piCharacter : CountablePiCharacter FortissimoSierpinski := by
  constructor
  intro x
  obtain ⟨y, hy, h⟩ : ∃ y : FortissimoSierpinski, IsOpen {y} ∧
      ∀ U : Set FortissimoSierpinski, IsOpen U → x ∈ U → y ∈ U := by
    by_cases hx : x = p
    · subst x
      exact ⟨q, isOpen_singleton_of_ne q_ne_p, fun _ ho hp ↦ q_mem_of_mem_nhds (ho.mem_nhds hp)⟩
    exact ⟨x, isOpen_singleton_of_ne hx, fun _ _ hx ↦ hx⟩
  refine ⟨{{y}}, ⟨?_, fun U ho hx ↦ ⟨_, rfl, singleton_subset_iff.mpr (h U ho hx)⟩⟩,
    countable_singleton _⟩
  rintro _ rfl
  exact ⟨hy, singleton_nonempty _⟩

private theorem ultranormal : UltranormalSpace FortissimoSierpinski := by
  constructor
  intro A B ha hb hd
  by_cases hp : p ∈ A
  · have ho := isOpen_of_p_notMem (show p ∉ B from disjoint_left.mp hd hp)
    exact ⟨Bᶜ, (show IsClopen B from ⟨hb, ho⟩).compl,
      subset_compl_iff_disjoint_right.mpr hd, (compl_compl B).symm.subset⟩
  exact ⟨A, ⟨ha, isOpen_of_p_notMem hp⟩, subset_rfl, subset_compl_iff_disjoint_right.mpr hd.symm⟩

private theorem countableDimension : CountableDimensionalSpace FortissimoSierpinski := by
  let D : ℕ → Set FortissimoSierpinski
    | 0 => {p}
    | _ + 1 => {p}ᶜ
  refine ⟨D, eq_univ_of_forall fun x ↦ ?_, fun n ↦ ?_⟩
  · by_cases hx : x = p
    · exact mem_iUnion.mpr ⟨0, hx⟩
    exact mem_iUnion.mpr ⟨1, hx⟩
  have hd : IsDiscrete (D n) := by
    cases n with
    | zero => exact subsingleton_singleton.isDiscrete
    | succ n =>
      exact isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
        ⟨{x}, isOpen_singleton_of_ne hx, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
  have := hd.to_subtype
  infer_instance

/-- The Fortissimo–Sierpiński space changes only the k₁ coordinate among the sixteen. -/
theorem switch_29 : Switch 29 := by
  have := anticompactSpace
  have := almostDiscreteSpace
  have := paracompactSpace
  have := lindelofSpace
  have := RadialMore.fortS
  have := p_space
  have := ultranormal
  have := dimAtMostOne_of_ultranormal (X := FortissimoSierpinski)
  have := pSpace_basicallyDisconnected (X := FortissimoSierpinski)
  refine ⟨FortissimoSierpinski, inferInstance, avoids_of_anticompact _, ?_⟩
  intro i hi
  fin_cases i <;> simp +decide only [↓reduceIte, iff_true, iff_false] at hi ⊢
  · exact PolishSpaces.dimAtMostOne_finiteDimensional
  · exact meta_of_metacompact
  · exact RadialMore.radial
  · exact AlmostDiscreteSpace.abelian
  · exact shrinking_of_normal_paracompact
  · exact Alpha.two_three (Alpha.half_two (Alpha.one_half PSpace.alphaOne))
  · exact OrdinalCardinalityRemainder.fortissimoSierpinski.le.trans_lt
      (aleph_one_le_continuum.trans_lt (cantor _))
  · exact fun h ↦ not_countableExtent_of_exists_closed_discrete_continuum_le h
      countableExtent_of_lindelofSpace
  · exact baireSpace_of_scatteredSpace
  · exact piCharacter
  · exact AlmostDiscreteSpace.trivialFirst
  · exact basicallyDisconnected_cozeroComplemented
  · exact AlmostDiscreteSpace.torsionFree
  · exact AlmostDiscreteSpace.completelyNormalSpace
  · intro h
    have : CompactlyCoherentSpace FortissimoSierpinski := h
    have := alexandrov_of_anticompact_k1 (X := FortissimoSierpinski)
    exact not_locallyConnectedSpace inferInstance
  · exact countableDimension

end TopologyByExample.IndependentProjection
