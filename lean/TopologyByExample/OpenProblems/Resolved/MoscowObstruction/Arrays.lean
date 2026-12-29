/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Tactic

/-!
# An array of row and column tests

The allowed dependencies of a row and a column overlap in one bit. Flipping the
row and column bits separately can therefore double their difference.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.MoscowObstruction

/-- Rows are directed by inclusion. -/
abbrev Row := Finset ℝ
/-- Vertices of the complete bipartite graph. -/
abbrev Vertex := Row ⊕ ℝ
/-- One input bit per vertex. -/
abbrev Bits := Vertex → Bool
/-- An array of ternary responses. -/
abbrev Board := Vertex × Bits → Fin 3

/-- A row sees its own bit and the columns it contains. A column sees its own bit and
the rows omitting it. -/
def Sees : Vertex → Vertex → Prop
  | .inl i, .inl k => i = k
  | .inl i, .inr j => j ∈ i
  | .inr j, .inl i => j ∉ i
  | .inr j, .inr k => j = k

/-- Complement a single bit. -/
def flipBit (u : Vertex) (w : Bits) : Bits :=
  fun v ↦ if v = u then !(w v) else w v

theorem flip_comm (u v : Vertex) (w : Bits) :
    flipBit u (flipBit v w) = flipBit v (flipBit u w) := by
  ext x
  simp only [flipBit]
  split_ifs <;> rfl

/-- Interpret the three outputs as zero and the two signs. -/
def score (a : Fin 3) : ℝ := if a = 1 then 1 else if a = 2 then -1 else 0

theorem score_continuous : Continuous score := continuous_of_discreteTopology

/-- Allowed dependencies and agreement of simultaneous nonzero signs. -/
def lawful : Set Board := {p |
  (∀ (v u : Vertex) (w : Bits), ¬Sees v u → p (v, flipBit u w) = p (v, w)) ∧
  ∀ (i : Row) (j : ℝ) (w : Bits),
    |score (p (.inr j, w)) - score (p (.inl i, w))| ≤ 1}

private theorem closed_all {X I : Type} [TopologicalSpace X] {p : X → I → Prop}
    (h : ∀ i, IsClosed {x | p x i}) : IsClosed {x | ∀ i, p x i} := by
  simpa only [ofPred_forall] using isClosed_iInter h

theorem closed_lawful : IsClosed lawful := by
  unfold lawful
  rw [ofPred_and]
  refine IsClosed.inter ?_ ?_
  · refine closed_all fun v ↦ closed_all fun u ↦ closed_all fun w ↦ ?_
    by_cases h : Sees v u
    · simp [h]
    simp only [h, not_false_eq_true, true_implies]
    exact isClosed_eq (continuous_apply _) (continuous_apply _)
  · refine closed_all fun i ↦ closed_all fun j ↦ closed_all fun w ↦ ?_
    have h (v : Vertex) : Continuous fun x : Board ↦ score (x (v, w)) :=
      score_continuous.comp (show Continuous fun x : Board ↦ x (v, w) from continuous_apply _)
    exact isClosed_le ((h (.inr j)).sub (h (.inl i))).abs continuous_const

/-- Compact space of admissible arrays. -/
abbrev Panel := ↥lawful

instance : CompactSpace Panel := isCompact_iff_compactSpace.mp closed_lawful.isCompact

/-- Shift an array by flipping one bit of the input. -/
def shift (u : Vertex) (p : Panel) : Panel := by
  refine ⟨fun vw ↦ p.val (vw.1, flipBit u vw.2), ?_, ?_⟩
  · intro v d w h
    dsimp only
    rw [flip_comm]
    exact p.property.1 v d _ h
  · exact fun i j w ↦ p.property.2 i j _

/-- The involution shifting the inputs at one vertex. -/
def turn (u : Vertex) : Panel ≃ₜ Panel where
  toFun := shift u
  invFun := shift u
  left_inv p := by
    apply Subtype.ext
    funext ⟨v, w⟩
    change p.val (v, flipBit u (flipBit u w)) = _
    have : flipBit u (flipBit u w) = w := by
      ext x
      by_cases hx : x = u <;> simp [flipBit, hx]
    rw [this]
  right_inv p := by
    apply Subtype.ext
    funext ⟨v, w⟩
    change p.val (v, flipBit u (flipBit u w)) = _
    have : flipBit u (flipBit u w) = w := by
      ext x
      by_cases hx : x = u <;> simp [flipBit, hx]
    rw [this]
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact continuous_pi fun vw ↦ (continuous_apply _).comp continuous_subtypeVal
  continuous_invFun := by
    apply Continuous.subtype_mk
    exact continuous_pi fun vw ↦ (continuous_apply _).comp continuous_subtypeVal

end TopologyByExample.OpenProblems.Resolved.MoscowObstruction
