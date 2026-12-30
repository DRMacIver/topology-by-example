/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Growth

/-!
# Ordering all the charts

When a construction starts at a single patch and ends at the whole
space, include the initial patch as the least member of the cover.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

namespace Growth

variable {Y I : Type} [TopologicalSpace Y] [LinearOrder I] (root : Patch Y)
    (G : Growth root.set I root.set univ)

/-- Include the initial patch in the indexing. -/
def chart : WithBot I → Patch Y
  | ⊥ => root
  | (i : I) => (G.step i).body

/-- Label the two sides by a Boolean. -/
def side (i : I) : Bool → Patch Y
  | false => (G.step i).left
  | true => (G.step i).right

theorem earlier (i : I) (y : Y) :
    y ∈ ⋃ j < (i : WithBot I), (G.chart root j).set ↔
      y ∈ root.set ∨ ∃ j < i, y ∈ (G.step j).body.set := by
  constructor
  · intro h
    obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp h
    induction j using WithBot.recBotCoe with
    | bot => exact Or.inl hm
    | coe j => exact Or.inr ⟨j, WithBot.coe_lt_coe.mp hj, hm⟩
  rintro (h | ⟨j, hj, hm⟩)
  · exact mem_iUnion₂.mpr ⟨⊥, WithBot.bot_lt_coe _, h⟩
  exact mem_iUnion₂.mpr ⟨j, WithBot.coe_lt_coe.mpr hj, hm⟩

/-- The resulting cover. -/
def cover : ChartLoops.Cover Y I where
  U j := (G.chart root j).set
  isOpen j := (G.chart root j).opened
  covers y := by
    rcases (G.done y).mp (mem_univ y) with h | ⟨i, h⟩
    · exact ⟨⊥, h⟩
    exact ⟨i, h⟩
  contractible j := (G.chart root j).contractible
  side i b := (G.side root i b).set
  open_side i b := (G.side root i b).opened
  contractible_side i b := (G.side root i b).contractible
  disjoint i := (G.step i).disjoint
  overlap i := by
    ext y
    rw [mem_inter_iff, G.earlier root]
    constructor
    · rintro ⟨hy, hp⟩
      exact (G.overlap i y hy).mp hp
    intro h
    have hy : y ∈ (G.step i).body.set := by
      exact (G.step i).includes h
    exact ⟨hy, (G.overlap i y hy).mpr h⟩
  meets i b := by
    cases b
    · exact (G.step i).meets_left
    exact (G.step i).meets_right

end Growth

end Bands

end TopologyByExample.HalfLineBridges
