/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondStage
public import TopologyByExample.Spaces.AlphaTwoDiamondJoin
public import TopologyByExample.Spaces.AlphaTwoDiamondInitial

/-!
# Initial segments of the recursion

The states from an initial segment and the starting chart form a
directed family. Their union has exactly the rows and columns due at
the next stage and still has only countably many commitments.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

/-- The starting chart and a specified family of completed stages. -/
def history (z : I → State) (D : Set I) : Set State :=
  insert initial (range (fun i : D ↦ z i.val))

/-- State immediately before processing stage a. -/
def prior (z : I → State) (a : I) := merged (history z (Iio a))

/-- Correctness of a completed stage, including compatibility with all
earlier stages. -/
structure Done (G : Agenda) (z : I → State) (a : I) : Prop where
  before : Before a (prior z a)
  after : After G a (prior z a) (z a)
  prev : ∀ t ∈ history z (Iio a), t ≤ z a

variable {G : Agenda} {z : I → State} {a : I} {D : Set I}

theorem initial_history (z : I → State) (D : Set I) : initial ∈ history z D :=
  mem_insert ..

theorem stage_history (z : I → State) (ha : a ∈ D) : z a ∈ history z D :=
  .inr ⟨⟨a,ha⟩,rfl⟩

theorem history_good (h : ∀ a ∈ D, Done G z a) : ∀ t ∈ history z D, Good t := by
  rintro t (rfl | ⟨a,rfl⟩)
  · exact initial_good
  · exact (h a a.property).after.good

theorem history_directed (h : ∀ a ∈ D, Done G z a) : DirectedOn (· ≤ ·) (history z D) := by
  rintro t (rfl | ⟨a,rfl⟩) u (rfl | ⟨b,rfl⟩)
  · exact ⟨initial,initial_history ..,le_rfl,le_rfl⟩
  · exact ⟨z b,stage_history _ b.property,(h _ b.property).prev _ (initial_history ..),le_rfl⟩
  · exact ⟨z a,stage_history _ a.property,le_rfl,(h _ a.property).prev _ (initial_history ..)⟩
  · rcases lt_trichotomy a.val b.val with hab | hab | hba
    · exact ⟨z b,stage_history _ b.property,(h _ b.property).prev _ (stage_history _ hab),le_rfl⟩
    · exact ⟨z a,stage_history _ a.property,le_rfl,(congrArg z hab.symm).le⟩
    · exact ⟨z a,stage_history _ a.property,le_rfl,(h _ a.property).prev _ (stage_history _ hba)⟩

theorem history_before (h : ∀ b ∈ Iio a, Done G z b) : Before a (prior z a) := by
  refine ⟨merged_good ⟨_,initial_history ..⟩ (history_directed h) (history_good h),?_,?_,?_⟩
  · ext r
    constructor
    · rintro ⟨t,(rfl | ⟨b,rfl⟩),hr⟩
      · exact .inl hr
      · change r ∈ (z b).rows at hr
        rw [(h b b.property).after.rows] at hr
        exact row_before b.property hr
    · rintro (hr | ⟨b,hb,rfl⟩)
      · exact rows_merged (initial_history ..) hr
      · apply rows_merged (stage_history _ hb)
        rw [(h b hb).after.rows]
        exact mem_insert ..
  · ext j
    constructor
    · rintro ⟨t,(rfl | ⟨b,rfl⟩),hj⟩
      · exact .inl hj
      · change j ∈ (z b).cols at hj
        rw [(h b b.property).after.cols] at hj
        exact col_before b.property hj
    · rintro (hj | hj)
      · exact cols_merged (initial_history ..) hj
      · obtain ⟨b,hb,hj⟩ := mem_iUnion₂.mp hj
        apply cols_merged (stage_history _ hb)
        rw [(h b hb).after.cols]
        exact .inr hj
  · have hc : (history z (Iio a)).Countable := (countable_range _).insert _
    have hq : ∀ t ∈ history z (Iio a), t.req.Countable := by
      rintro t (rfl | ⟨b,rfl⟩)
      · exact countable_empty
      · exact (h b b.property).after.req
    refine (hc.biUnion hq).mono ?_
    rintro o ⟨t,ht,ho⟩
    exact mem_iUnion₂.mpr ⟨t,ht,ho⟩

end TopologyByExample.Alpha.DiamondGroup
