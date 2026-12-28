/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteSubsetOrder.LeafPairs.Action
public import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Option

/-!
# Nine homeomorphism orbits

Four orbits in the original order, four orbits of leaves, and a single orbit
of selectors account for the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.FiniteSubsetOrder.LeafPairs

open Node Function

variable {I : Type} [LinearOrder I]

private abbrev Kind := Option (Fin 4 ⊕ Fin 4)

private def kind : Node I → Kind
  | core p => some (.inl p.level)
  | leaf p _ => some (.inr p.level)
  | pick _ => none

private def sample : Kind → Node I
  | some (.inl a) => core ⟨∅, a⟩
  | some (.inr a) => leaf ⟨∅, a⟩ false
  | none => pick (fun _ ↦ false)

private def orbit (a : Kind) : Quotient (homeoOrbitSetoid (Node I)) :=
  Quotient.mk _ (sample a)

private theorem orbit_surj : Surjective (orbit (I := I)) := by
  intro q
  obtain ⟨x, rfl⟩ := Quotient.exists_rep q
  refine ⟨kind x, Quotient.sound ?_⟩
  cases x with
  | core p =>
    refine ⟨translate p.set, ?_⟩
    change translate p.set (core ⟨∅, p.level⟩) = _
    rw [translate_core]
    exact congrArg core (Point.ext (symmDiff_bot p.set) rfl)
  | leaf p b =>
    refine ⟨(translate p.set).trans (flip (fun _ ↦ b)), ?_⟩
    change flip _ (translate p.set (leaf ⟨∅, p.level⟩ false)) = _
    rw [translate_leaf, flip_leaf, Bool.false_xor]
    exact congrArg (fun q ↦ leaf q b) (Point.ext (symmDiff_bot p.set) rfl)
  | pick f =>
    refine ⟨flip f, ?_⟩
    change flip f (pick (fun _ ↦ false)) = _
    simp

/-- The translations and the flips already have finitely many orbits. -/
theorem finite_orbits : FinitelyManyOrbitsSpace (Node I) :=
  ⟨Finite.of_surjective _ orbit_surj⟩

variable [Uncountable I]

private theorem kind_invariant (e : Node I ≃o Node I) (x : Node I) : kind (e x) = kind x := by
  cases x with
  | core p => rw [restrict_apply]; simp [kind, Point.level_eq]
  | leaf p b =>
    obtain ⟨c, hc⟩ := map_leaf e p b
    rw [hc]
    simp [kind, Point.level_eq]
  | pick f =>
    cases h : e (pick f) with
    | pick _ => rfl
    | core p =>
      have h' := (e.symm_apply_eq.mpr h.symm).symm
      rw [restrict_apply] at h'
      contradiction
    | leaf p b =>
      obtain ⟨c, hc⟩ := map_leaf e.symm p b
      rw [← h, e.symm_apply_apply] at hc
      contradiction

/-- The cardinality of the homeomorphism orbit space is exactly nine. -/
theorem nine_orbits : Nat.card (Quotient (homeoOrbitSetoid (Node I))) = 9 := by
  have hk (a : Kind) : kind (sample (I := I) a) = a := by
    rcases a with _ | (a | a) <;> rfl
  have hi : Injective (orbit (I := I)) := by
    intro a b h
    obtain ⟨f, hf⟩ := Quotient.exact h
    have hh := kind_invariant (orderIso f) (sample a)
    change kind (f (sample a)) = _ at hh
    rw [hf, hk, hk] at hh
    exact hh.symm
  rw [← Nat.card_congr (Equiv.ofBijective _ ⟨hi, orbit_surj⟩), Nat.card_eq_fintype_card]
  decide

end TopologyByExample.FiniteSubsetOrder.LeafPairs
