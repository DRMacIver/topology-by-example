/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCharacter.Decision

/-!
# Marks ordered by their countable records and future regions

A later mark remembers the earlier mark and has its whole region inside the part reserved
for later choices. An ordinal on each label allows us to order any chain of marks.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PfaCharacter

open Set Topology TopologicalSpace OrdinalCombinatorics CompactHausdorff

variable {X : Type} [TopologicalSpace X]

/-- A label with a countable record and all its decisions. -/
structure Mark (X : Type) [TopologicalSpace X] where
  /-- Geometric and ordinal data. -/
  y : Label X
  /-- Record of earlier parameters. -/
  data : Record X
  /-- The record is countable. -/
  small : data.Countable
  /-- All recorded labels have smaller index. -/
  high : ∀ z ∈ labels data, z.index < y.index
  /-- Recorded tests are closed under taking remainders. -/
  tails : ∀ R ∈ tests data, ∀ z ∈ labels data, after R z ∈ tests data
  /-- The current region answers all the tests. -/
  answers : Answers data y.base

namespace Mark

/-- Two pieces of data determine the mark. -/
def key (m : Mark X) : Item X × Item X := (pt m.y, code m.data)

theorem key_injective : Function.Injective (key (X := X)) := by
  intro m n he
  have hy : m.y = n.y := Sum.inl.inj (congrArg Prod.fst he)
  have ha : m.data = n.data := NoS.tag_inj m.small n.small
    (Sum.inr.inj (Sum.inr.inj (congrArg Prod.snd he)))
  cases m
  cases n
  congr

/-- Data passed along to later marks. -/
def info (m : Mark X) : Record X := insert (pt m.y) (insert (code m.data) m.data)

theorem small_info (m : Mark X) : m.info.Countable := (m.small.insert _).insert _

theorem sub_info (m : Mark X) : m.data ⊆ m.info :=
  (subset_insert _ _).trans (subset_insert _ _)

/-- Strict order of the marks in a condition. -/
def Before (m n : Mark X) : Prop := m.info ⊆ n.data ∧ n.y.base ≤ m.y.future

variable {m n p : Mark X}

theorem Before.lt (h : m.Before n) : m.y.index < n.y.index :=
  n.high _ (h.1 (mem_insert _ _))

theorem Before.trans (h : m.Before n) (k : n.Before p) : m.Before p :=
  ⟨h.1.trans (n.sub_info.trans k.1), k.2.trans (n.y.sub.trans h.2)⟩

theorem Before.later (h : m.Before n) : n.y.x ∈ m.y.future.val :=
  (show n.y.base.val ⊆ m.y.future.val from h.2) n.y.mem

theorem fresh [CompactSpace X] [T2Space X] (hx : NoSingleton X) (A : Record X)
    (ha : A.Countable) (hs : Supports A A) {E} (he : E ∈ regions A)
    (i : OrdinalCombinatorics.OmegaOne) :
    ∃ m : Mark X, m.data = A ∧ m.y.base ≤ E ∧ i < m.y.index := by
  obtain ⟨B, hb, hr⟩ := hs.answers ha he
  obtain ⟨j, hj⟩ := exists_bound_of_countable (((count_labels ha).image Label.index).insert i)
  obtain ⟨y, hy, hji⟩ := hx.label B j
  have hhi (z) (hz : z ∈ labels A) : z.index < y.index :=
    (mem_Iio.1 (hj (mem_insert_of_mem _ (mem_image_of_mem _ hz)))).trans_eq hji.symm
  refine ⟨⟨y, A, ha, hhi, hs.tails, hy.symm ▸ hr⟩, rfl, hy.trans_le hb, ?_⟩
  exact (mem_Iio.1 (hj (mem_insert _ _))).trans_eq hji.symm

end Mark

end TopologyByExample.PfaCharacter
