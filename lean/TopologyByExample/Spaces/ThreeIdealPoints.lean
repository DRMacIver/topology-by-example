/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteEndsAlpha
public import TopologyByExample.Spaces.FiniteEndsPair
public import TopologyByExample.Spaces.FiniteEndsBlocks
public import TopologyByExample.Theorems.ClosedSequenceTests
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Three ideal points

Two complementary pieces of a labelled family give a compact pair of
ends with α₄ and without α₃. A third ideal sees both pieces as small.
Its only convergent traces are finite, but it distinguishes finite
choices from singleton choices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteEnds.Three

open MADSlicing Alpha.Orthogonal Labels


/-- Use the zero and nonzero pieces and a third ideal containing the family. -/
def ideals (d : LabelledFamily) (J : IdealPoint.System ℕ) :
    Option Bool → IdealPoint.System ℕ
  | some b => ideal d b
  | none => expand J d.family

variable (d : LabelledFamily) (J : IdealPoint.System ℕ)

theorem compact : CompactSpace (Space (ideals d J)) := by
  apply FiniteEnds.compact
  intro A ha
  have hp := polar_opposite d false (ha (some true))
  exact (hp A (ha (some false))).subset (fun _ h ↦ ⟨h, h⟩)

theorem fan (h : Diagonal J) : FanTightness .fin (Space (ideals d J)) := by
  apply FiniteEnds.fan
  rintro (_ | b)
  · exact h.expand d.maximal.toIsAlmostDisjointFamily
  exact diagonal_fin.expand (almost d b)

private theorem included (b) {A : Set ℕ} (ha : (ideal d b).Small A) :
    (expand J d.family).Small A := by
  obtain ⟨F, hf, hs, he⟩ := ha
  refine ⟨F, hf, hs.trans (Labels.subset d b), ?_⟩
  simpa using (finite_union (show (A \ ⋃₀ F).Finite from he) J.empty)

theorem closed : FanTightness.ClosedSequences (Space (ideals d J)) := by
  apply closed_sequences
  rintro (_ | b) j hn A ha
  · simpa using finite_union (polar_finite d.maximal ha) ((ideals d J j).empty)
  have hp := opposite d b ha
  cases j with
  | none => exact included d J _ hp
  | some c =>
    have he : c = !b := by cases b <;> cases c <;> simp_all [ideals]
    subst c
    exact hp

theorem weak (h : Diagonal J) : WeakHausdorffSpace (Space (ideals d J)) := by
  let := fan d J h
  apply FanTightness.ClosedSequences.weak (closed d J)
  intro x
  simpa only [compl_compl] using ({x} : Set (Space (ideals d J)))ᶜ.to_countable.isGδ_compl

theorem alpha_four : Alpha.Space .four (Space (ideals d J)) := by
  apply alpha
  rintro (_ | b) s hs
  · exact ((hs 0).1 (polar_finite d.maximal (hs 0).2)).elim
  obtain ⟨T, hT, _, hi, ht, hc⟩ := (four (cross d b)).out 0 s
    (fun n ↦ ⟨to_countable _, (hs n).1, (converges_iff _ _).mpr
      (polar_fin.mp (hs n).2)⟩) (by simp)
  exact ⟨T, hT, hi, polar_fin.mpr ((converges_iff _ _).mp ht), hc⟩

theorem not_three : ¬Alpha.Space .three (Space (ideals d J)) := by
  let I := ideals d J
  let h := cross d true
  let e := h.many.natEmbedding _
  let s (n : ℕ) := (e n).val
  have hi : Injective s := fun _ _ he ↦ e.injective (Subtype.ext he)
  intro ht
  obtain ⟨Y, _, _, _, hy, hc⟩ := ht.out (tip I (some true)) (fun n ↦ point I '' s n)
    (fun n ↦ ⟨to_countable _, (h.infinite _ (e n).property).image (point_injective I).injOn,
      image_converges I (polar_fin.mpr (h.orthogonal _ (e n).property))⟩) (by simp)
  have hh := h.right _ (polar_fin.mp (polar_of_converges I hy))
  apply hc
  apply (hh.preimage hi.injOn).subset
  intro n hn
  refine ⟨(e n).property, Set.Infinite.of_image (point I) ?_⟩
  rwa [image_inter_preimage]

/-- Fix quadratic blocks for the chosen labelled family. -/
def chosen : Blocks labelledFamily.family :=
  (blocks labelledFamily.maximal.toIsAlmostDisjointFamily labelledFamily.infinite).some

/-- The three-point extension built from these blocks. -/
abbrev Example := Space (ideals labelledFamily chosen.linear)

theorem not_strong : ¬FanTightness .one Example :=
  chosen.not_strong_of_blocks _ none labelledFamily.maximal.toIsAlmostDisjointFamily rfl

end TopologyByExample.FiniteEnds.Three
