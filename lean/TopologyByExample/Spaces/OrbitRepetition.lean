/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Data.Nat.Pairing

/-!
# Sequences meeting each homeomorphism orbit infinitely often

Take the subspace of the countable power where each homeomorphism orbit
occurs infinitely often. Finite changes preserve this condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

/-- The set of homeomorphism orbits of a space. -/
abbrev Orbit (X : Type*) [TopologicalSpace X] := Quotient (homeoOrbitSetoid X)

variable {X : Type*} [TopologicalSpace X]

/-- The orbit containing a point. -/
def orbit (x : X) : Orbit X := Quotient.mk _ x

/-- Points with the same orbit can be matched by a homeomorphism. -/
theorem orbit_eq_iff {x y : X} : orbit x = orbit y ↔ ∃ e : X ≃ₜ X, e x = y :=
  ⟨Quotient.exact, Quotient.sound (s := homeoOrbitSetoid X) (a := x) (b := y)⟩

/-- Homeomorphisms preserve orbit labels. -/
theorem orbit_apply (e : X ≃ₜ X) (x : X) : orbit (e x) = orbit x :=
  orbit_eq_iff.mpr ⟨e.symm, e.symm_apply_apply _⟩

/-- Every orbit occurs infinitely often. -/
def Repeats (u : ℕ → X) : Prop := ∀ q : Orbit X, {n | orbit (u n) = q}.Infinite

/-- Sequences meeting every orbit infinitely often, in the product topology. -/
abbrev Space (X : Type*) [TopologicalSpace X] := {u : ℕ → X // Repeats u}

/-- The condition survives a finite change of coordinates. -/
theorem Repeats.modify {u v : ℕ → X} (hu : Repeats u) {F : Set ℕ} (hF : F.Finite)
    (h : ∀ i ∉ F, v i = u i) : Repeats v := by
  intro q
  apply ((hu q).sdiff hF).mono
  rintro n ⟨hn, hn'⟩
  change orbit (v n) = q
  rw [h n hn']
  exact hn

/-- The space exists exactly when there are countably many orbits and a point. -/
theorem nonempty_iff : Nonempty (Space X) ↔ Nonempty X ∧ Countable (Orbit X) := by
  constructor
  · rintro ⟨u⟩
    have hs : Function.Surjective (orbit ∘ u.val) := fun q ↦ (u.property q).nonempty
    exact ⟨⟨u.val 0⟩, Function.Surjective.countable hs⟩
  rintro ⟨h, hc⟩
  have : Nonempty (Orbit X) := ⟨orbit h.some⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (Orbit X)
  let v (n : ℕ) := (e (Nat.unpair n).1).out
  refine ⟨v, fun q ↦ ?_⟩
  obtain ⟨k, rfl⟩ := he q
  have hi : Function.Injective (Nat.pair k) := fun _ _ h ↦ (Nat.pair_eq_pair.mp h).2
  apply (infinite_range_of_injective hi).mono
  rintro _ ⟨n, rfl⟩
  change orbit (v (Nat.pair k n)) = e k
  simp [v, orbit, Quotient.out_eq]

instance [Nonempty X] [Countable (Orbit X)] : Nonempty (Space X) :=
  nonempty_iff.mpr ⟨inferInstance, inferInstance⟩

end TopologyByExample.OrbitRepetition
