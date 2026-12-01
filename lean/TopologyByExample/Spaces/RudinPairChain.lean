/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinMixedLimit

/-!
# Recursion of paired witnesses below an ambient endpoint

If every strict coordinate cone below an endpoint contains a pair of witnesses,
construct such pairs through a regular ordinal. At low-cofinality coordinates
follow the prescribed recurrent parameters; on the other coordinates exceed
both members of every preceding pair.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- A pair of points with a common coordinate upper bound and finite cofinality bound. -/
structure BoundedPair (n : ℕ) (t : Ambient) (P : Space → Space → Prop) where
  /-- The two points. -/
  point : Bool → Space
  /-- The property required of the pair. -/
  property : P (point false) (point true)
  /-- Both points lie below the ambient endpoint. -/
  bound : ∀ c k, (point c).coord k ≤ t k
  /-- Every coordinate has cofinality at most the specified finite aleph. -/
  cofinality : ∀ c k, (ordinal ((point c).coord k)).cof ≤ Cardinal.aleph (n + 1)

/-- In a high-cofinality coordinate, a bounded-cofinality point lies strictly below
the ambient endpoint. -/
theorem BoundedPair.coordinate_lt {n : ℕ} {t : Ambient} {P : Space → Space → Prop}
    (p : BoundedPair n t P) (c : Bool) (k : ℕ) (hk : ¬LowCofinality n t k) :
    ordinal ((p.point c).coord k) < ordinal (t k) := by
  apply lt_of_le_of_ne (ordinal_le_ordinal.2 (p.bound c k))
  intro he
  exact hk (by simpa only [LowCofinality, he] using p.cofinality c k)

/-- Construct the paired witnesses with strict increase on high-cofinality
coordinates and specified cofinal bounds on low-cofinality coordinates. -/
theorem exists_bounded_pair_chain (n : ℕ) (t : Ambient)
    (ht : ∀ k, ℵ₀ < (ordinal (t k)).cof) (P : Space → Space → Prop)
    (r : Index n → CofinalityTuple n)
    (hpair : ∀ f : Ambient, (∀ k, f k < t k) →
      ∃ p : BoundedPair n t P, ∀ c k, f k < (p.point c).coord k) :
    ∃ q : Index n → BoundedPair n t P,
      (∀ a b, a < b → ∀ c d k, ¬LowCofinality n t k →
        ((q a).point c).coord k < ((q b).point d).coord k) ∧
      (∀ a c k (hk : LowCofinality n t k),
        coordinateSequence t k (cofinalityClass n t ht k hk).val
          (r a (cofinalityClass n t ht k hk)) < ordinal (((q a).point c).coord k)) := by
  classical
  have stage (a : Index n) (prev : ∀ b, b < a → BoundedPair n t P) :
      ∃ p : BoundedPair n t P,
        (∀ c k (hk : LowCofinality n t k),
          coordinateSequence t k (cofinalityClass n t ht k hk).val
            (r a (cofinalityClass n t ht k hk)) < ordinal ((p.point c).coord k)) ∧
        (∀ b (hb : b < a) c d k, ¬LowCofinality n t k →
          ((prev b hb).point c).coord k < (p.point d).coord k) := by
    let bounds : ℕ → Ordinal.{0} := fun k ↦ if hk : LowCofinality n t k then
      coordinateSequence t k (cofinalityClass n t ht k hk).val
        (r a (cofinalityClass n t ht k hk))
      else ⨆ b : Iio a, max (ordinal (((prev b.val b.property).point false).coord k))
        (ordinal (((prev b.val b.property).point true).coord k))
    have hb (k : ℕ) : bounds k < ordinal (t k) := by
      by_cases hk : LowCofinality n t k
      · simp only [bounds, dite_eq_left hk]
        exact coordinateSequence_lt t k _ (cofinalityClass_spec n t ht k hk) _
      · simp only [bounds, dite_eq_right hk]
        apply Ordinal.iSup_lt_of_lt_cof
        · exact (cardinal_initial_lt a).trans (lt_of_not_ge hk)
        · intro b
          exact max_lt ((prev b.val b.property).coordinate_lt false k hk)
            ((prev b.val b.property).coordinate_lt true k hk)
    let f : Ambient := fun k ↦ coordinate k (bounds k) ((hb k).le.trans (ordinal_le _))
    have hft : ∀ k, f k < t k := fun k ↦
      ordinal_lt_ordinal.1 (by simpa only [f, ordinal_coordinate] using hb k)
    obtain ⟨p, hp⟩ := hpair f hft
    refine ⟨p, ?_, ?_⟩
    · intro c k hk
      have h := ordinal_lt_ordinal.2 (hp c k)
      simpa only [f, ordinal_coordinate, bounds, dite_eq_left hk] using h
    · intro b hb c d k hk
      apply ordinal_lt_ordinal.1
      have h := ordinal_lt_ordinal.2 (hp d k)
      simp only [f, ordinal_coordinate, bounds, dite_eq_right hk] at h
      apply lt_of_le_of_lt _ h
      have hle := Ordinal.le_iSup (fun b : Iio a ↦
        max (ordinal (((prev b.val b.property).point false).coord k))
          (ordinal (((prev b.val b.property).point true).coord k))) ⟨b, hb⟩
      cases c with
      | false => exact (le_max_left _ _).trans hle
      | true => exact (le_max_right _ _).trans hle
  let q : Index n → BoundedPair n t P :=
    wellFounded_lt.fix fun a prev ↦ (stage a prev).choose
  have hq (a : Index n) :
      (∀ c k (hk : LowCofinality n t k),
        coordinateSequence t k (cofinalityClass n t ht k hk).val
          (r a (cofinalityClass n t ht k hk)) < ordinal (((q a).point c).coord k)) ∧
      (∀ b, b < a → ∀ c d k, ¬LowCofinality n t k →
        ((q b).point c).coord k < ((q a).point d).coord k) := by
    have he : q a = (stage a (fun b _ ↦ q b)).choose := by
      dsimp only [q]
      rw [WellFounded.fix_eq]
    rw [he]
    exact (stage a (fun b _ ↦ q b)).choose_spec
  exact ⟨q, fun a b hab ↦ (hq b).2 a hab, fun a ↦ (hq a).1⟩

end TopologyByExample.RudinDowker
