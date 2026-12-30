/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Pieces
public import TopologyByExample.Theorems.HalfLineBridges.Ordered

/-!
# Ordering the bridge neighbourhoods

Start with the old open part and order the bridge neighbourhoods
arbitrarily. Each adds its own bridge, meeting the earlier union
in exactly two contractible sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] [T2Space Y] (D : Rows Y I)

open HalfLineBridges.Bands

variable [LinearOrder (I × ℕ)]

/-- Adding one chart per bridge in any order. -/
def growth : Growth (range D.base) (I × ℕ) (range D.base) univ := by
  choose A hb hold hs using D.pieces
  refine ⟨A, ?_, ?_⟩
  · rintro (y | b)
    · exact iff_of_true trivial (Or.inl ⟨y, rfl⟩)
    exact iff_of_true trivial (Or.inr ⟨b, hb b⟩)
  intro b y hy
  rw [← hs b y hy]
  refine ⟨?_, Or.inl⟩
  rintro (h | ⟨c, hc, h⟩)
  · exact h
  rcases hold c y h with h | h
  · exact h
  rcases hold b y hy with h' | h'
  · exact h'
  exact (hc.ne (D.joint_injective (h.symm.trans h'))).elim

/-- A contractible old part gives the initial chart of the cover. -/
def ordered [ContractibleSpace Y] : ChartLoops.Cover D.Space (I × ℕ) :=
  D.growth.cover ⟨range D.base, D.open_base.isOpen_range,
    D.open_base.isEmbedding.toHomeomorph.contractibleSpace_iff.mp inferInstance⟩

end Rows

end TopologyByExample.LineBridges
