/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Extension
public import TopologyByExample.Theorems.CoreCube.Character
public import TopologyByExample.Theorems.CoreCube.LocalCompactness
public import TopologyByExample.Theorems.CoreCube.RealTests
public import TopologyByExample.Theorems.CoreCube.Transfers

/-!
# The real-valued, cut point and local coordinates

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

variable {F S T : Type} [TopologicalSpace F] [TopologicalSpace S] [TopologicalSpace T]
  {P C Q N : Bool} (b : CoreBase.Data F P C Q N) (p : Bool)

/-- Mark the rows at countably many distinct heights. -/
abbrev design : Design where
  B := b.B
  top := b.top
  D := b.D
  count := b.countable
  active := b.Active
  uniform := p
  code := by
    have : Countable b.D := b.countable.to_subtype
    exact ⟨(Countable.exists_injective_nat (b.D × ℕ)).choose,
      (Countable.exists_injective_nat (b.D × ℕ)).choose_spec⟩
  p := b.p
  q := b.q

theorem marking
    (hs : ¬∃ y : ℕ → S, ∀ n, y n ⤳ y (n + 1) ∧ y n ≠ y (n + 1))
    (ht : ¬∃ y : ℕ → T, ∀ n, y n ⤳ y (n + 1) ∧ y n ≠ y (n + 1)) :
    Space.Marking (design b p) S T :=
  ⟨⟨b.off, hs, ht⟩, b.not_pq, b.not_qp, b.above_p, b.above_q, b.rigid⟩

theorem cut_iff : HasCutPoint (Space (design b p) S T) ↔ Q = true := by
  constructor
  · intro h
    by_contra hn
    exact Space.no_cut (b.puncture (Bool.eq_false_iff.mpr hn)) h
  · intro h
    exact Space.has_cut (b.cut h)

theorem nowhere_iff :
    NowhereLocallyCompactSpace (Space (design b p) S T) ↔ N = true := by
  constructor
  · intro h
    by_contra hn
    exact Space.compact_of_inactive (b.inactive (Bool.eq_false_iff.mpr hn)) h
  · intro h
    exact Space.nowhere_of_active b.dense (b.active_all h)

theorem pi_iff :
    CountablePiCharacter (Space (design b p) S T) ↔ p = true := by
  constructor
  · intro h
    by_contra hn
    exact Space.no_pi_character (Bool.eq_false_iff.mpr hn) b.active_many h
  · intro h
    have : CountablePiWeight (Space (design b p) S T) := Space.pi_weight h
    exact CountablePiWeight.character

end TopologyByExample.CoreCube
