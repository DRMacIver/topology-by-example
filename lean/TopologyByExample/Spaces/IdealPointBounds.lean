/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointCovers
public import TopologyByExample.Theorems.WeightExamples

/-!
# Cardinality and neighbourhoods in ideal spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IdealPoint

open Cardinal hiding univ

namespace System

variable {D : Type} (I : System D)

instance : Nonempty I.Domain := ⟨I.star⟩

theorem cardinality [Infinite D] : #I.Domain = #D := by
  change #(Option D) = #D
  rw [mk_option]
  exact add_le_of_le (aleph0_le_mk D) le_rfl (one_le_aleph0.trans (aleph0_le_mk D))
    |>.antisymm le_self_add

theorem weight (h : #D ≤ 𝔠) : WeightAtMostContinuum I.Domain := by
  apply weightAtMostContinuum_of_isolated_or_cocountable
  · change #(Option D) ≤ 𝔠
    rw [mk_option]
    exact add_le_of_le aleph0_le_continuum h (one_le_aleph0.trans aleph0_le_continuum)
  intro x U hx hu
  cases x with
  | none => exact Or.inr (I.exceptions _ hu hx)
  | some d => exact Or.inl (I.isOpen_point d)

theorem not_gdelta [Uncountable D] : ¬∀ x : I.Domain, IsGδ ({x} : Set I.Domain) := by
  intro h
  obtain ⟨U, ho, he⟩ := isGδ_iff_eq_iInter_nat.mp (h I.star)
  have hs (i) : I.star ∈ U i := mem_iInter.mp (he ▸ mem_singleton I.star) i
  apply not_countable_univ (α := D)
  apply (countable_iUnion fun i ↦ I.countable (I.isOpen_iff.mp (ho i) (hs i))).mono
  intro d _
  by_contra hn
  have hm : I.point d ∈ ⋂ i, U i := mem_iInter.mpr fun i ↦
    by_contra fun hh ↦ hn (mem_iUnion.mpr ⟨i, hh⟩)
  exact I.point_ne d (he.symm ▸ hm : I.point d ∈ ({I.star} : Set I.Domain))

end System

end TopologyByExample.IdealPoint
