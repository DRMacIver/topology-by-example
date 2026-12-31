/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Homology.Table
public import TopologyByExample.Spaces.PolygonCover.Signs
import TopologyByExample.Spaces.SmallCover.CharacterSupports

/-!
# Determining the characters on the quotient

Use the eight nonpivot sign changes to detect all characters outside
the sixteen listed supports. The exceptional character restricts to
the trivial character on the deck group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

private def words : List (Finset V) :=
  [{2, 0, 1}, {3, 0, 5}, {4, 1, 6}, {7, 5}, {8, 0, 6}, {9, 0, 1, 5},
    {10, 0, 6}, {11, 0, 5, 6}]

private theorem word_member : ∀ w ∈ words,
    colour (bits (fun i ↦ if i ∈ w then -1 else 1)) = 0 := by
  have h : words.all (fun w ↦ decide (colour (fun i ↦ if i ∈ w then 1 else 0) = 0)) = true :=
    by decide +kernel
  intro w hw
  rw [← of_decide_eq_true (List.all_eq_true.mp h w hw)]
  apply congrArg colour
  funext i
  by_cases hi : i ∈ w <;> simp [bits, hi]

theorem detect (s : Finset V) (e : s ≠ support) :
    (∃ g ∈ group, ∏ i ∈ s, g i = -1) ∨ s ∈ table.map Prod.fst := by
  have h := CubeManifold.detect_or_mem pivots words (support :: table.map Prod.fst)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) s
  rcases h with ⟨w, hw, hp⟩ | hs
  · exact Or.inl ⟨fun i ↦ if i ∈ w then -1 else 1, word_member w hw, hp⟩
  · exact Or.inr ((List.mem_cons.mp hs).resolve_left e)

private theorem prod_signs (g : Signs) (s : Finset V) :
    ((∏ i ∈ s, g i : ℤˣ) : ℤ) = sign (∑ i ∈ s, bits g i) := by
  induction s using Finset.induction_on with
  | empty => simp [sign_zero]
  | @insert i s hi ih =>
    rw [Finset.prod_insert hi, Finset.sum_insert hi, sign_add, sign_bits, Units.val_mul, ih]

theorem support_trivial (g : Signs) (h : g ∈ group) : ∏ i ∈ support, g i = 1 := by
  have e : ∑ i ∈ support, bits g i = 0 := by
    have k := (colour_solve (r := bits g) h).2.1
    unfold common at k
    simp [support]
    grind
  apply Units.ext
  rw [prod_signs, e, sign_zero]
  rfl

end TopologyByExample.PolygonCover
