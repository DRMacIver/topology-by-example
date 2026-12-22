/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyCompactClassification
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Algebra of actions on compact Cayley graphs

The continuous translations act faithfully and exhaust the group.
A common fixed vertex supplies the fixed point property. Conversely,
a translation without a fixed vertex cannot fix a point inside an edge,
since it moves the source.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval

namespace TopologyByExample.Cayley.Compact

open PuncturedRigidSquareSum (puncture puncture_injective)


namespace Orbit

variable {G B : Type} [Group G] [TopologicalSpace B] (A : Orbit G B)
  [CompactSpace B] [T2Space B]

theorem shift_pow (g : G) (k : ℕ) (x : A.Space) :
    A.shift (g ^ k) x = (A.shift g : A.Space → A.Space)^[k] x := by
  induction k with
  | zero => rw [pow_zero, shift_one, iterate_zero_apply]; rfl
  | succ k ih => rw [pow_succ', A.shift_mul, Homeomorph.trans_apply, ih, iterate_succ_apply']

theorem infinite [Infinite G] : ¬FiniteHomeomorphismGroup A.Space := by
  rintro ⟨h⟩
  exact infinite_range_of_injective A.shift_injective (Set.toFinite _)

theorem uncountable [Uncountable G] : ¬CountableHomeomorphismGroup A.Space := by
  rintro ⟨h⟩
  exact not_countable A.shift_injective.countable

theorem no_fixed (a : G) (ha : ∀ b, A.translate a b ≠ b) :
    ¬HomeomorphismFixedPointProperty A.Space := by
  intro h
  obtain ⟨z, hz⟩ := h.out (A.shift a)
  rcases z with ⟨i, b⟩ | ⟨e, x, hx⟩
  · exact ha b (A.diagram.vertex_injective i hz)
  have he : (A.symmetry a).edges e = e := (Diagram.Point.edge.inj hz).1
  have hh := (A.symmetry a).inc false e
  rw [he] at hh
  exact ha _ hh.symm

theorem nonabelian (hm : ∃ g h : G, g * h ≠ h * g) :
    ¬AbelianHomeomorphismGroup A.Space := by
  intro h
  obtain ⟨a, b, hn⟩ := hm
  apply hn
  apply A.shift_injective
  rw [A.shift_mul, A.shift_mul, h.out]

theorem nontorsion (ht : ∃ g : G, ∀ k : ℕ, 0 < k → g ^ k ≠ 1) :
    ¬TorsionHomeomorphismGroup A.Space := by
  intro h
  obtain ⟨a, ha⟩ := ht
  obtain ⟨k, hk, he⟩ := h.out (A.shift a)
  apply ha k hk
  apply A.shift_injective
  exact Homeomorph.ext fun z ↦ by rw [A.shift_pow, he, A.shift_one]; rfl

variable [TotallyDisconnectedSpace B]

theorem countable [Countable G] : CountableHomeomorphismGroup A.Space :=
  ⟨A.shift_surjective.countable⟩

theorem abelian (hm : ∀ g h : G, g * h = h * g) :
    AbelianHomeomorphismGroup A.Space := by
  constructor
  intro f g
  obtain ⟨a, rfl⟩ := A.shift_surjective f
  obtain ⟨b, rfl⟩ := A.shift_surjective g
  rw [← A.shift_mul, ← A.shift_mul, hm]

theorem torsion (ht : ∀ g : G, ∃ k : ℕ, 0 < k ∧ g ^ k = 1) :
    TorsionHomeomorphismGroup A.Space := by
  constructor
  intro f
  obtain ⟨a, rfl⟩ := A.shift_surjective f
  obtain ⟨k, hk, he⟩ := ht a
  exact ⟨k, hk, funext fun x ↦ by rw [← A.shift_pow, he, A.shift_one]; rfl⟩

theorem fixed (b : B) (hb : ∀ a, A.translate a b = b) :
    HomeomorphismFixedPointProperty A.Space := by
  constructor
  intro h
  obtain ⟨a, rfl⟩ := A.shift_surjective h
  exact ⟨A.diagram.vertex false b, by rw [A.shift_vertex, hb]⟩

end Orbit

end TopologyByExample.Cayley.Compact
