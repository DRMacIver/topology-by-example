/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitControl
import all TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMarkers
import Mathlib.Tactic.TypeStar

/-!
# An abelian action with nontrivial stabilizers

Two pairs of maximal points in a rooted semiregular order may be
interchanged independently. The principal sizes distinguish all other
points and the two pairs from one another.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended

open FastCap

namespace Markers

/-- All singletons of a six-element set, the full set and the four sets
0145, 2345, 014 and 45, ordered by reverse inclusion. -/
def pairs : Code := ⟨[1, 3, 5, 11, 23, 43, 75, 133, 261, 543, 1047], by decide +kernel⟩

/-- The full set, labelled zero, is least in the reverse inclusion order. -/
local instance : OrderBot pairs.Space where
  bot := ⟨0, by decide⟩
  bot_le := by decide +kernel

local instance : Nontrivial pairs.Space :=
  ⟨⟨⟨0, by decide⟩, ⟨1, by decide⟩, by decide⟩⟩

local instance : SemiregularSpace pairs.Space :=
  Code.checkSemiregular_eq_true_iff.mp (by decide +kernel)

private def p : Equiv.Perm pairs.Space := Equiv.swap ⟨5, by decide⟩ ⟨6, by decide⟩
private def q : Equiv.Perm pairs.Space := Equiv.swap ⟨7, by decide⟩ ⟨8, by decide⟩

/-- At least one of the two transpositions fixes any given point. -/
theorem stabilizers_pairs : Stabilizers pairs.Space := by
  have hp : PreservesOrder p := by decide +kernel
  have hq : PreservesOrder q := by decide +kernel
  have h : ∀ x : pairs.Space, p x = x ∨ q x = x := by decide +kernel
  intro x
  rcases h x with hx | hx
  · exact ⟨toHomeomorph p hp, hx, fun he ↦ (by decide : p ⟨5, by decide⟩ ≠ ⟨5, by decide⟩)
      (DFunLike.congr_fun he ⟨5, by decide⟩)⟩
  exact ⟨toHomeomorph q hq, hx, fun he ↦ (by decide : q ⟨7, by decide⟩ ≠ ⟨7, by decide⟩)
    (DFunLike.congr_fun he ⟨7, by decide⟩)⟩

/-- No three distinct points have the same principal sizes. -/
theorem abelian_pairs : AbelianHomeomorphismGroup pairs.Space := by
  have key : ∀ x y z : pairs.Space, sizes y = sizes x → sizes z = sizes x →
      y = x ∨ z = x ∨ y = z := by decide +kernel
  apply abelianHomeomorphismGroup_iff.mpr
  intro f g hf hg x
  have h := sizes_apply hf
  have k := sizes_apply hg
  rcases key x (f x) (g x) (h x) (k x) with hx | hx | hx
  · rw [hx]
    rcases key x (f (g x)) (g x) ((h _).trans (k x)) (k x) with he | he | he
    · rw [f.injective (he.trans hx.symm), hx]
    · rw [he, hx]
    · exact he
  · rw [hx]
    rcases key x (g (f x)) (f x) ((k _).trans (h x)) (h x) with he | he | he
    · rw [g.injective (he.trans hx.symm), hx]
    · rw [he, hx]
    · exact he.symm
  by_cases he : g x = x
  · rw [hx, he]
    exact hx
  have h' : f (g x) = x :=
    (key x (f (g x)) (f x) ((h _).trans (k x)) (h x)).resolve_right
      (fun v ↦ v.elim (fun hv ↦ he (hx.symm.trans hv)) (fun hv ↦ he (f.injective hv)))
  have k' : g (f x) = x :=
    (key x (g (f x)) (g x) ((k _).trans (h x)) (k x)).resolve_right
      (fun v ↦ v.elim he (fun hv ↦ he (hx.symm.trans (g.injective hv))))
  exact h'.trans k'.symm

/-- The product changes the stabilizer sign to true and keeps the
commutativity and fixed-point signs. -/
theorem pairs_product {r : Slices.Row 32} {s : Bool} (hr : Supported r s)
    (hn : r 8 = false) (he : r 11 = false) (hc : r 13 = true) :
    Realises (decoratedRow r false (r 7) (r 10) (r 20)) false true := by
  have hg : ¬ RigidSpace pairs.Space := by
    intro h
    obtain ⟨_, _, hne⟩ := stabilizers_pairs ⊥
    exact hne (h.out _)
  simpa only [Bool.and_false, Bool.and_true, Bool.or_true] using
    hr.prod hn he hc (criterion (c := pairs) (by decide +kernel))
      (iff_of_false hg Bool.false_ne_true) (iff_of_true abelian_pairs rfl)
      (iff_of_true stabilizers_pairs rfl)

end Markers

/-- Force nontrivial stabilizers while preserving commutativity. -/
theorem forceStabilizers {r : Slices.Row 32} (hr : r ∈ realisedRows)
    (hn : r 8 = false) (he : r 11 = false) (hc : r 13 = true) (semi c : Bool) :
    Realises (decoratedRow r false (r 7) semi (r 20)) c true := by
  classical
  obtain ⟨X, _, _, _, h⟩ := hr
  have hr' : Realises r (decide (HasCutPoint X)) (decide (Stabilizers X)) :=
    ⟨X, inferInstance, inferInstance, inferInstance, h,
      decide_eq_true_iff.symm, decide_eq_true_iff.symm⟩
  have hh := Markers.pairs_product (hr'.supported hn he hc false) rfl rfl hc
  rw [decorate_twice] at hh
  exact hh.choose_decorated hc semi c

/-- Packed recipe supplying nontrivial stabilizers, preserving the signs
for commutativity and the homeomorphism fixed point property. -/
theorem forceStabilizersWord {w v : ℕ} {c : Bool} (hr : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ w.testBit 13 = true ∧
      controlWord w false (w.testBit 7) (v.testBit 10) (w.testBit 20) = v) :
    Realises (wordRow32 v) c true := by
  obtain ⟨hn, he, h13, ht⟩ := hc
  have h := forceStabilizers hr hn he h13 (v.testBit 10) c
  change controlWord w false (wordRow32 w 7) (v.testBit 10) (wordRow32 w 20) = v at ht
  rwa [controlWord_eq, ht] at h

end TopologyByExample.FinitePoset.Extended
