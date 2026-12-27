/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestCriteria
public import Mathlib.Topology.ClopenBox

/-!
# Compact pieces of a Cantor cube

A partition with countably many classes describes a compact
second countable subcube. Conversely all the coordinate evaluations
on a compact second countable piece give just countably many clopens.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests

open Set Cardinal Topology TopologicalSpace

variable {Y I : Type}

/-- A cover of a binary cube by compact second countable subspaces. -/
def CubeCover (K : I → Set (Y → Bool)) : Prop :=
  (∀ i, IsCompact (K i) ∧ SecondCountableTopology (K i)) ∧ ∀ x, ∃ i, x ∈ K i

/-- A subcube of functions constant on each fibre of a countable-valued map. -/
def piece (f : Y → ℕ) : Set (Y → Bool) :=
  range fun x : range f → Bool ↦ fun y ↦ x (rangeFactorization f y)

theorem piece_topology (f : Y → ℕ) :
    IsCompact (piece f) ∧ SecondCountableTopology (piece f) := by
  let g (x : range f → Bool) (y : Y) := x (rangeFactorization f y)
  have hg : Continuous g := continuous_pi fun y ↦ continuous_apply _
  have hi : Function.Injective g := by
    intro x z he
    funext y
    obtain ⟨_, a, rfl⟩ := y
    exact congrFun he a
  exact ⟨isCompact_range hg,
    (hg.isClosedEmbedding hi).isEmbedding.toHomeomorph.symm.isEmbedding.secondCountableTopology⟩

theorem cover_of_captures {p : I → Y → ℕ} (h : Captures p) :
    CubeCover (fun i ↦ piece (p i)) := by
  classical
  refine ⟨fun i ↦ piece_topology _, fun x ↦ ?_⟩
  obtain ⟨i, hi⟩ := h {y | x y = true}
  let A := p i '' {y | x y = true}
  refine ⟨i, fun a ↦ decide (a.val ∈ A), ?_⟩
  funext y
  change decide (p i y ∈ A) = x y
  rw [Bool.eq_iff_iff, decide_eq_true_eq]
  refine ⟨?_, fun hy ↦ ⟨y, hy, rfl⟩⟩
  rintro ⟨z, hz, he⟩
  exact Classical.byContradiction fun hn ↦ hi z hz y hn he

theorem captures_of_cover {K : I → Set (Y → Bool)} (h : CubeCover K) :
    ∃ p : I → Y → ℕ, Captures p := by
  classical
  have hcode (i : I) : ∃ p : Y → ℕ, ∀ y z, p y = p z → ∀ x ∈ K i, x y = x z := by
    have := isCompact_iff_compactSpace.mp (h.1 i).1
    have : Countable (Clopens (K i)) := Clopens.countable_iff_secondCountable.mpr (h.1 i).2
    let f (y : Y) : Clopens (K i) := ⟨{x | x.val y = true},
      (isClopen_discrete {true}).preimage ((continuous_apply y).comp continuous_subtypeVal)⟩
    obtain ⟨g, hg⟩ := Countable.exists_injective_nat (Clopens (K i))
    refine ⟨fun y ↦ g (f y), fun y z he x hx ↦ ?_⟩
    rw [Bool.eq_iff_iff]
    exact (show (⟨x, hx⟩ : K i) ∈ f y ↔ (⟨x, hx⟩ : K i) ∈ f z by rw [hg he])
  choose p hp using hcode
  refine ⟨p, fun A ↦ ?_⟩
  obtain ⟨i, hi⟩ := h.2 fun y ↦ decide (y ∈ A)
  refine ⟨i, fun y hy z hz he ↦ ?_⟩
  have hv := hp i y z he _ hi
  simp only [decide_eq_true hy, decide_eq_false hz, Bool.true_eq_false] at hv

theorem strong_iff_cover {κ : Cardinal.{0}} : StrongObstruction κ ↔
    ∃ (Y I : Type) (K : I → Set (Y → Bool)), #Y = ℵ₁ ∧ #I < κ ∧ CubeCover K := by
  rw [strong_iff]
  constructor
  · rintro ⟨Y, I, p, hy, hi, h⟩
    exact ⟨Y, I, _, hy, hi, cover_of_captures h⟩
  rintro ⟨Y, I, K, hy, hi, h⟩
  obtain ⟨p, hp⟩ := captures_of_cover h
  exact ⟨Y, I, p, hy, hi, hp⟩

end TopologyByExample.FiniteTests
