/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Theorems.SeamedSheets

/-!
# Two copies of the compact Franklin–Rajagopalan space, glued along the indices

Take the one-point compactification of the Franklin–Rajagopalan space, remove the indices from the
neighbourhoods of the point at infinity, and glue two copies of the result along the indices. The
two points at infinity do not have disjoint closed neighbourhoods, so the space is not Urysohn. It
is still separable, sequentially compact, totally disconnected and scattered.

## Main definitions

* `TopologyByExample.DoubledTowerPoint`: the space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace DoubledTowerPoint

open FranklinRajagopalan

/-- The indices, as points of the one-point compactification. -/
def indices : Set (OnePoint FranklinRajagopalan) := range fun i : Index ↦ (index i : OnePoint _)

/-- The natural numbers, as points of the one-point compactification. -/
def naturals : Set (OnePoint FranklinRajagopalan) := range fun n : ℕ ↦ (nat n : OnePoint _)

end DoubledTowerPoint

open DoubledTowerPoint FranklinRajagopalan

/-- Two copies of the one-point compactification of the Franklin–Rajagopalan space, glued along the
indices, with the indices removed from the neighbourhoods of the two points at infinity. -/
abbrev DoubledTowerPoint : Type := SeamedSheets indices Bool

namespace DoubledTowerPoint

theorem infty_notMem : OnePoint.infty ∉ indices := by
  rintro ⟨i, hi⟩
  exact OnePoint.coe_ne_infty _ hi

theorem insert_eq : insert OnePoint.infty indices = naturalsᶜ := by
  ext x
  induction x using OnePoint.rec with
  | infty => simp [naturals]
  | coe x =>
    cases x with
    | nat n => simp [indices, naturals]
    | index i => simp [indices, naturals]

theorem isOpen_naturals : IsOpen naturals := by
  have : naturals = ((↑) : FranklinRajagopalan → OnePoint _) '' range nat := by
    rw [← range_comp]
    rfl
  rw [this]
  exact OnePoint.isOpenEmbedding_coe.isOpenMap _ isOpen_range_nat

theorem isClosed_insert : IsClosed (insert OnePoint.infty indices) := by
  rw [insert_eq]
  exact isOpen_naturals.isClosed_compl

instance : NoncompactSpace FranklinRajagopalan := not_compactSpace_iff.1 not_compactSpace

theorem dense_naturals : Dense naturals :=
  OnePoint.denseRange_coe.comp dense_range_nat OnePoint.continuous_coe

theorem dense_compl_insert : Dense (insert OnePoint.infty indices)ᶜ := by
  rw [insert_eq, compl_compl]
  exact dense_naturals

theorem dense_compl : Dense indicesᶜ :=
  dense_compl_insert.mono (compl_subset_compl.2 (subset_insert _ _))

theorem infty_mem_closure : OnePoint.infty ∈ closure indices := by
  by_contra h
  -- Otherwise the indices are a closed set in the compactification.
  have hcl : IsClosed indices := by
    refine isClosed_of_closure_subset fun x hx ↦ ?_
    rcases closure_minimal (subset_insert _ _) isClosed_insert hx with rfl | hx'
    · exact absurd hx h
    · exact hx'
  refine not_isCompact_range_index (OnePoint.isOpenEmbedding_coe.isInducing.isCompact_iff.2 ?_)
  rw [← range_comp]
  exact hcl.isCompact

theorem isSeqCompact_indices : IsSeqCompact indices := by
  intro u hu
  choose w hw using hu
  obtain ⟨i, φ, hφ, h⟩ := exists_tendsto_index w
  exact ⟨_, ⟨i, rfl⟩, φ, hφ,
    ((OnePoint.continuous_coe.tendsto _).comp h).congr fun k ↦ hw (φ k)⟩

instance : SeqCompactSpace DoubledTowerPoint := SeamedSheets.seqCompactSpace isSeqCompact_indices

instance : SeparableSpace DoubledTowerPoint :=
  SeamedSheets.separableSpace (countable_range _) dense_naturals
    (by
      rintro _ ⟨n, rfl⟩ ⟨i, hi⟩
      exact index_ne_nat n i (OnePoint.coe_injective hi))

instance : SemiregularSpace DoubledTowerPoint := SeamedSheets.semiregularSpace dense_compl

theorem not_t25Space : ¬ T25Space DoubledTowerPoint :=
  SeamedSheets.not_t25Space dense_compl infty_mem_closure infty_notMem

instance : Nonempty DoubledTowerPoint :=
  ⟨SeamedSheets.ofBase indices true (OnePoint.infty : OnePoint FranklinRajagopalan)⟩

instance : TotallyDisconnectedSpace DoubledTowerPoint := SeamedSheets.totallyDisconnectedSpace

instance : ScatteredSpace DoubledTowerPoint :=
  have : ScatteredSpace (OnePoint FranklinRajagopalan) :=
    scatteredSpace_onePoint_iff.2 inferInstance
  SeamedSheets.scatteredSpace

theorem not_isMeagre_univ : ¬ IsMeagre (univ : Set DoubledTowerPoint) :=
  SeamedSheets.not_isMeagre_univ isOpen_naturals (range_nonempty _) (disjoint_left.2 (by
    rintro _ ⟨n, rfl⟩ ⟨i, hi⟩
    exact index_ne_nat n i (OnePoint.coe_injective hi)))

theorem not_regularSpace : ¬ RegularSpace DoubledTowerPoint :=
  SeamedSheets.not_regularSpace dense_compl infty_mem_closure infty_notMem

end DoubledTowerPoint

end TopologyByExample
