/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Degree
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Extremal Euler characteristics of finite walls

For a closed connected wall the bound is two, and with a boundary
edge it is one. Equality is equivalent to having potentials for all
closed edge labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Steps

variable {α : Type*} {s : Steps α} {q : Marks α}

open LinearMap Module

theorem has_vertex (s : Steps α) (q : Marks α) [Nonempty (Chosen q)] :
    Nonempty (Node s q) := by
  let f := Classical.arbitrary (Chosen q)
  exact ⟨s.start q ⟨_, edge_iff.mpr ⟨f, .inl rfl⟩⟩⟩

variable [Finite α] [Nonempty (Chosen q)]

theorem characteristic (hg : s.Genuine q) (hj : s.FaceJoined q) :
    let b := 1 + (finrank Bit (ker (s.d₁ q).dualMap) : ℤ)
    s.euler q ≤ b ∧ (s.euler q = b ↔ s.Simple q) := by
  let := Fintype.ofFinite (Node s q)
  let := Fintype.ofFinite (Seg s q)
  let := Fintype.ofFinite (Chosen q)
  have := has_vertex s q
  have h := Squares.euler_counts _ _ (chain hg)
  have hc := (hj.connected hg).vertices
  have he : s.Simple q ↔ range (s.d₀ q) = ker (s.d₁ q) :=
    simple_iff.trans ⟨fun hl ↦ le_antisymm (chain hg) hl, fun hl ↦ hl.ge⟩
  simp only [euler, Nat.card_eq_fintype_card, he]
  simpa only [hc, Nat.cast_one] using h

theorem closed (hg : s.Genuine q) (hj : s.FaceJoined q) (hp : s.Paired q) :
    s.euler q ≤ 2 ∧ (s.euler q = 2 ↔ s.Simple q) := by
  have ht := (hp.thin.common hg hj).closed (hp.two hg)
  have h := characteristic hg hj
  simpa only [ht, Nat.cast_one, one_add_one_eq_two] using h

theorem with_boundary (hg : s.Genuine q) (hj : s.FaceJoined q)
    (ht : s.Thin q) (hl : s.Lone q) :
    s.euler q ≤ 1 ∧ (s.euler q = 1 ↔ s.Simple q) := by
  obtain ⟨e, a, ha⟩ := hl
  have hb := (ht.common hg hj).with_boundary (hg.column ha)
  have h := characteristic hg hj
  simpa only [hb, Nat.cast_zero, add_zero] using h

assert_standard_axioms closed
assert_standard_axioms with_boundary

end TopologyByExample.FixedPointIndex.Cubical.Steps
