/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Edges.Action
import Mathlib.Tactic.FinCases

/-!
# Three loops detecting the parity of a trace

Two commuting pairs of loops give two classes. Their pairings against
three integral crossed homomorphisms are constrained on every group
endomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

/-- A pair of commuting pairs and integral lifts whose values are suited to
detecting the trace in degree two. -/
structure Criterion (H : Type*) [Group H] where
  /-- The loops. -/
  p : Fin 3 → H
  /-- The first pair commutes. -/
  first : Commute (p 0) (p 1)
  /-- The second pair commutes. -/
  second : Commute (p 0) (p 2)
  /-- The common sign bit. -/
  s : H → F
  /-- The sign bit is a character. -/
  hs : Character s
  /-- Integral crossed homomorphisms. -/
  t : Fin 3 → Crossed s
  /-- The loops map to the kernel. -/
  zero : ∀ (f : H →* H) i, s (f (p i)) = 0
  /-- Values on the loops after applying a group endomorphism. -/
  values : ∀ f : H →* H, ∃ m : Fin 3 → Fin 3 → ℤ,
    (∀ i j, (t i).val (f (p j)) = 2 * m i j) ∧
    minors (fun j ↦ (m 0 j : F)) (fun j ↦ (m 1 j : F)) (fun j ↦ (m 2 j : F)) = 0 ∧
    (f = MonoidHom.id H → ∀ i j, (m i j : F) = if i = j then 1 else 0)

namespace Action

variable {H : Type*} [Group H] (D : Action H)

/-- The three parity rows. -/
def tests (g : H) : Fin 3 → F :=
  ![D.read g 0, D.read g 5 + D.read g 10, D.read g 10]

theorem lifts (i : Fin 3) : Lifts D.chi (fun g ↦ D.tests g i) := by
  fin_cases i
  · exact D.pair 0 2 (by decide) (by decide)
  · exact D.double
  · exact D.last

/-- The corresponding pulled-back rows. -/
def pull (f : H →* H) (i : Fin 3) : Row := D.row (fun g ↦ D.tests (f g) i)

private def seed (i : Fin 3) : Row :=
  fun k ↦ ![word (direction k) 0,
    word (direction k) 5 + word (direction k) 10, word (direction k) 10] i

private def total : Row := fun k ↦ common (word (direction k))

private theorem pairings :
    ∀ i j, circuit (seed i) (seed i + total) j = if i = j then 1 else 0 := by
  decide +kernel

theorem initial (i j : Fin 3) :
    circuit (D.pull (MonoidHom.id H) i)
      (D.pull (MonoidHom.id H) i + D.sum (MonoidHom.id H)) j =
        if i = j then 1 else 0 := by
  have h : D.pull (MonoidHom.id H) i = seed i := by
    funext k
    simp only [pull, Edges.row, tests, MonoidHom.id_apply, D.edge, seed]
  have g : D.sum (MonoidHom.id H) = total := by
    funext k
    simp only [sum, Edges.row, chi, Function.comp_apply, MonoidHom.id_apply, D.edge, total]
  rw [h, g]
  exact pairings i j

theorem values (f : H →* H) (t : Fin 3 → Crossed D.chi)
    (ht : ∀ i, (t i).parity = fun g ↦ D.tests g i) (i : Fin 3) :
    ∃ u : Fin 3 → ℤ, (∀ j, (t i).val (f (D.circuits j)) = 2 * u j) ∧
      (fun j ↦ (u j : F)) = circuit (D.pull f i) (D.pull f i + D.sum f) := by
  obtain ⟨u, h, e⟩ := D.circuit_values (D.character.comp f) ((t i).comp f)
  rw [Crossed.comp_parity, ht, add_comm] at e
  exact ⟨u, h, e⟩

include D in
/-- The edge and sign data suffice for the trace criterion. -/
theorem criterion : Nonempty (Criterion H) := by
  choose t ht using D.lifts
  refine ⟨⟨D.circuits, D.commute_one, D.commute_two, D.chi, D.character, t,
    fun f ↦ D.circuits_zero (D.character.comp f), ?_⟩⟩
  intro f
  choose m hm he using D.values f t ht
  refine ⟨m, hm, ?_, ?_⟩
  · rw [he 0, he 1, he 2]
    exact (D.compatible f).even (D.equations f)
  · rintro rfl i j
    exact (congrFun (he i) j).trans (D.initial i j)

end Action

end TopologyByExample.PolygonCover
