/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.LindelofExtension
public import TopologyByExample.Theorems.RadialMore

/-!
# Radial closure at the point of a one-point Lindelöf extension

Any uncountable subset has a transfinite sequence converging to the added point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.LindelofExtension

open Set Filter Topology Cardinal

variable {X : Type*} [TopologicalSpace X]

private theorem embedOrdinal (Z : Type*) [Uncountable Z] : Nonempty (OmegaOne ↪ Z) := by
  have h : #OmegaOne = ℵ₁ := by
    unfold OmegaOne
    rw [mk_toType, Ordinal.card_omega]
  rw [← lift_mk_le', h, lift_aleph, Ordinal.lift_one, lift_uzero, aleph_one_le_iff]
  exact aleph0_lt_mk

/-- A radially closed set missing the added point must be countable.
Its old trace is closed by pseudoradiality. -/
theorem pseudo [RadialMore.Pseudo X] : RadialMore.Pseudo (LindelofExtension X) := by
  refine ⟨fun A ha ↦ isOpen_compl_iff.mp ⟨?_, ?_⟩⟩
  · exact (RadialMore.Pseudo.out _ (ha.preimage isOpenEmbedding_point.continuous)).isOpen_compl
  intro ht
  rw [compl_compl]
  by_contra hc
  have : Uncountable A := not_countable_iff.mp hc
  obtain ⟨e⟩ := embedOrdinal A
  apply ht
  apply ha.mem (f := fun i ↦ (e i).val) fun i ↦ (e i).property
  apply tendsto_nhds.mpr
  intro U hu hU
  have he := ((isOpen_iff.mp hu).2 hU).preimage (Subtype.val_injective.comp e.injective)
  obtain ⟨a, h⟩ := OmegaOne.bddAbove_of_countable he
  exact (eventually_gt_atTop a).mono fun i hi ↦ by_contra fun hn ↦ hi.not_ge (h hn)

end TopologyByExample.LindelofExtension
