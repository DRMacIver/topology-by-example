/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionSeparation
public import TopologyByExample.Spaces.OrdinalFunctionWeight
import TopologyByExample.Cardinals.Inequalities
import TopologyByExample.Cardinals.SparseTwin002

/-!
# Extent of an ordinal function group

A closed discrete family has the full size of a base, so extent,
Lindelöf degree and weight agree.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal Cardinals

variable (α : Ordinal.{0}) (G : Type) [TopologicalSpace G] [Zero G]
    [MetrizableSpace G] [SeparableSpace G] [Nontrivial G]

theorem extent_eq : extent (Space α G) = aleph α := by
  obtain ⟨D, hc, hd, hs⟩ := closed_discrete G α
  exact le_antisymm (((extent_le_lindelofDegree _).trans
    (lindelofDegree_le_weight _)).trans (weight_upper _ _)) (hs.symm.trans_le (mk_le_extent hc hd))

theorem lindelofDegree_eq : lindelofDegree (Space α G) = aleph α :=
  le_antisymm ((lindelofDegree_le_weight _).trans (weight_upper _ _))
    ((extent_eq α G).symm.trans_le (extent_le_lindelofDegree _))

theorem continuum_discrete :
    (∃ D : Set (Space α G), IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) ↔ 𝔠 ≤ aleph α := by
  constructor
  · intro h
    exact (continuum_le_extent_of_exists_closed_discrete h).trans_eq (extent_eq _ _)
  intro h
  obtain ⟨D, hc, hd, hs⟩ := closed_discrete G α
  exact ⟨D, hc, hd, h.trans_eq hs.symm⟩

end TopologyByExample.OrdinalFunction
