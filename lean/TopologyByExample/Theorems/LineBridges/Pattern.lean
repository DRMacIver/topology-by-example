/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Rigid
public import TopologyByExample.Theorems.LineBridges.Remainder
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# Translated rows of bridges on a line

A subset of the real line prescribes a family of translates of
one dense sequence. Each row produces a ray in the graph of
inseparable pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

/-- Translates of an injective dense sequence, with disjoint sets of marks. -/
structure Pattern (I : Type) where
  /-- The displacement of each row. -/
  offset : I → ℝ
  /-- The sequence whose translates are the rows. -/
  seq : ℕ → ℝ
  /-- The sequence is dense in the line. -/
  dense : DenseRange seq
  /-- All marks in all rows are distinct. -/
  inj : Injective fun p : I × ℕ ↦ offset p.1 + seq p.2

namespace Pattern

variable {I : Type} (P : Pattern I)

/-- The rows of marks, each with the translation of the line centred at the mark as chart. -/
def rows : Rows ℝ I where
  chart b x := P.offset b.1 + P.seq b.2 + x
  opened b := (Homeomorph.addLeft (P.offset b.1 + P.seq b.2)).isOpenEmbedding
  distinct := by
    simpa only [add_zero] using P.inj

/-- The line with one bridge between consecutive marks of every translated row. -/
abbrev Space := P.rows.Space

theorem chart (b : I × ℕ) (t : ℝ) :
    P.rows.chart b t = P.offset b.1 + P.seq b.2 + t := rfl

theorem mark (b : I × ℕ) : P.rows.mark b = P.offset b.1 + P.seq b.2 := by
  rw [Rows.mark, P.chart, add_zero]

theorem injective : Injective P.offset := by
  intro i j h
  have he : (i, 0) = (j, 0) := P.inj (congrArg (fun s ↦ s + P.seq 0) h)
  exact congrArg Prod.fst he

theorem dense_row (i : I) : P.rows.DenseRow i := by
  unfold Rows.DenseRow
  simp only [P.mark]
  exact (Homeomorph.addLeft (P.offset i)).surjective.denseRange.comp
    P.dense (Homeomorph.addLeft _).continuous

theorem strongly_connected [Nonempty I] : StronglyConnectedSpace P.Space :=
  P.rows.strongly_connected (P.dense_row (Classical.arbitrary I))

theorem line : LocalModels.Charts P.Space ℝ := by
  have : LocalModels.Charts ℝ ℝ := ⟨LocalModels.self⟩
  exact P.rows.line

end Pattern

end TopologyByExample.LineBridges
