/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyProfiniteClassification
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Group properties and fixed points of profinite networks

A single extra vertex on each side gives two common fixed points.
With only ordinary vertices any nonidentity translation acts freely.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval

namespace TopologyByExample.Cayley.Compact.Profinite

variable (G : Type) (n : ℕ) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [CompactSpace G] [T2Space G] [TotallyDisconnectedSpace G] [SecondCountableTopology G]

/-- The entire homeomorphism group is the regular action. -/
def fullAction : G ≃* (Space G n ≃ₜ Space G n) where
  toEquiv := Equiv.ofBijective (shift G n) ⟨shift_injective G n, shift_surjective G n⟩
  map_mul' := shift_mul G n

theorem infinite [Infinite G] : ¬FiniteHomeomorphismGroup (Space G n) := by
  rintro ⟨h⟩
  exact infinite_range_of_injective (shift_injective G n) (Set.toFinite _)

theorem uncountable [Uncountable G] : ¬CountableHomeomorphismGroup (Space G n) := by
  rintro ⟨h⟩
  exact not_countable (shift_injective G n).countable

theorem abelian (hm : ∀ g h : G, g * h = h * g) :
    AbelianHomeomorphismGroup (Space G n) := by
  constructor
  intro f g
  obtain ⟨a, rfl⟩ := shift_surjective G n f
  obtain ⟨b, rfl⟩ := shift_surjective G n g
  rw [← shift_mul, ← shift_mul, hm]

theorem nonabelian (hm : ∃ g h : G, g * h ≠ h * g) :
    ¬AbelianHomeomorphismGroup (Space G n) := by
  intro h
  obtain ⟨a, b, hn⟩ := hm
  apply hn
  apply shift_injective G n
  rw [shift_mul, shift_mul, h.out]

theorem torsion (ht : ∀ g : G, ∃ k : ℕ, 0 < k ∧ g ^ k = 1) :
    TorsionHomeomorphismGroup (Space G n) := by
  constructor
  intro f
  obtain ⟨a, rfl⟩ := shift_surjective G n f
  obtain ⟨k, hk, he⟩ := ht a
  exact ⟨k, hk, funext fun x ↦ by rw [← shift_pow, he, shift_one]; rfl⟩

theorem nontorsion (ht : ∃ g : G, ∀ k : ℕ, 0 < k → g ^ k ≠ 1) :
    ¬TorsionHomeomorphismGroup (Space G n) := by
  intro h
  obtain ⟨a, ha⟩ := ht
  obtain ⟨k, hk, he⟩ := h.out (shift G n a)
  apply ha k hk
  apply shift_injective G n
  exact Homeomorph.ext fun z ↦ by rw [shift_pow, he, shift_one]; rfl

theorem fixed : HomeomorphismFixedPointProperty (Space G 1) :=
  ⟨fun h ↦ ⟨_, extra_fixed G 1 h false 0⟩⟩

theorem free [Nontrivial G] : ¬HomeomorphismFixedPointProperty (Space G 0) := by
  obtain ⟨a, ha⟩ := exists_ne (1 : G)
  have moved (b : Base G 0) : slide G 0 a b ≠ b := by
    rcases b with x | i
    · rw [slide_inl]
      exact fun h ↦ ha (mul_right_cancel ((Sum.inl.inj h).trans (one_mul x).symm))
    exact Fin.elim0 i
  intro h
  obtain ⟨z, hz⟩ := h.out (shift G 0 a)
  rcases z with ⟨i, b⟩ | ⟨e, x, hx⟩
  · exact moved b ((diagram G 0).vertex_injective i hz)
  have he : (symmetry G 0 a).edges e = e := (Diagram.Point.edge.inj hz).1
  exact moved e.1 (congrArg Prod.fst he)

end TopologyByExample.Cayley.Compact.Profinite
