/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsTemplates

/-!
# Countable matrices and truncation of patterns

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Matrix

theorem label_ne : Nonempty Label :=
  mk_ne_zero_iff.mp (by rw [label_size]; exact (lt_of_le_of_lt zero_le (Order.lt_succ _)).ne')

/-- The first row introduced. -/
def anchor : Label := Classical.choice label_ne

/-- A countable rectangle with positively marked cells and a partial collapse map. -/
structure Condition (T : Template) where
  /-- Labels named by this condition. -/
  rows : Set Label
  /-- Heights named by this condition. -/
  cols : Set Height
  /-- Entries marked positive in the rectangle. -/
  bits : Set (Label × Height)
  /-- Graph of the partial function for collapsing the ground-model continuum. -/
  collapse : Set (OmegaOne × ℝ)
  hr : rows.Countable
  hc : cols.Countable
  hu : collapse.Countable
  ha : anchor ∈ rows
  good : ∀ {d i}, (d, i) ∈ bits → d ∈ rows ∧ i ∈ cols ∧ i ∈ T.row d
  unique : ∀ {j r s}, (j, r) ∈ collapse → (j, s) ∈ collapse → r = s

namespace Condition

variable {T : Template}

/-- On a smaller matrix a new row looks like an initial part of an old one. -/
def Matches (q p : Condition T) (d : Label) :=
  ∃ e ∈ p.rows, ∃ a : Height, ∀ i ∈ p.cols,
    (d, i) ∈ q.bits ↔ (e, i) ∈ p.bits ∧ i < a

theorem same {q p : Condition T} {d : Label} (hd : d ∈ p.rows)
    (h : ∀ i ∈ p.cols, (d, i) ∈ q.bits ↔ (d, i) ∈ p.bits) : q.Matches p d := by
  obtain ⟨a, ha⟩ := height_bound p.hc
  exact ⟨d, hd, a, fun i hi ↦ by rw [h i hi, and_iff_left (ha i hi)]⟩

theorem blank {q p : Condition T} {d : Label}
    (h : ∀ i ∈ p.cols, (d, i) ∉ q.bits) : q.Matches p d := by
  obtain ⟨a, _, ha⟩ := wellFounded_lt.has_min (univ : Set Height)
    ⟨(height_bound countable_empty).choose, trivial⟩
  exact ⟨anchor, p.ha, a, fun i hi ↦ by simp [h i hi, ha i trivial]⟩

/-- Extension preserves old cells, with truncation control on new rows. -/
structure Extends (q p : Condition T) : Prop where
  rows : p.rows ⊆ q.rows
  cols : p.cols ⊆ q.cols
  graph : p.collapse ⊆ q.collapse
  keep : ∀ d ∈ p.rows, ∀ i ∈ p.cols, (d, i) ∈ q.bits ↔ (d, i) ∈ p.bits
  approx : ∀ d ∈ q.rows, q.Matches p d

instance : Preorder (Condition T) where
  le := Extends
  le_refl p := ⟨Subset.rfl, Subset.rfl, Subset.rfl, fun _ _ _ _ ↦ Iff.rfl,
    fun _ hd ↦ same hd fun _ _ ↦ Iff.rfl⟩
  le_trans r q p hr hq := by
    refine ⟨hq.rows.trans hr.rows, hq.cols.trans hr.cols, hq.graph.trans hr.graph,
      fun d hd i hi ↦ (hr.keep d (hq.rows hd) i (hq.cols hi)).trans (hq.keep d hd i hi), ?_⟩
    intro d hd
    obtain ⟨e, he, a, ha⟩ := hr.approx d hd
    obtain ⟨f, hf, b, hb⟩ := hq.approx e he
    exact ⟨f, hf, min b a, fun i hi ↦ by
      rw [ha i (hq.cols hi), hb i hi, lt_min_iff, and_assoc]⟩

instance : OrderTop (Condition T) where
  top := ⟨{anchor}, ∅, ∅, ∅, countable_singleton _, countable_empty, countable_empty, rfl,
    fun h ↦ h.elim, fun h ↦ h.elim⟩
  le_top p := ⟨singleton_subset_iff.mpr p.ha, empty_subset _, empty_subset _,
    fun _ _ _ hi ↦ hi.elim, fun _ _ ↦ blank fun _ hi ↦ hi.elim⟩

theorem monotone_bits {q p : Condition T} (h : q ≤ p) : p.bits ⊆ q.bits := by
  rintro ⟨d, i⟩ he
  exact (h.keep d (p.good he).1 i (p.good he).2.1).mpr he

end Condition

end Matrix

end TopologyByExample.TaggedRows
