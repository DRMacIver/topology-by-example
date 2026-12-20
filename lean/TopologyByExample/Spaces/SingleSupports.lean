/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColouredSupports

/-!
# Coloured supports with single choices

Every set meeting the supports of one fixed colour only finitely is covered
by finitely many supports up to finitely many points. This condition lets us
restrict the selection principle to omissions with such a bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.Coloured.Single

/-- Coloured supports with a simultaneous single selection principle. -/
structure System where
  /-- Supports indexed by countable ordinals. -/
  A : I → Set I
  /-- The colour assigned to each support. -/
  t : I → ℕ
  /-- Each support is countable. -/
  small : ∀ i, (A i).Countable
  /-- Different supports have finite intersection. -/
  almost : ∀ i j, i ≠ j → (A i ∩ A j).Finite
  /-- Every uncountable set meets some support of each colour infinitely. -/
  large : ∀ B : Set I, ¬B.Countable → ∀ n, ∃ i, t i = n ∧ (B ∩ A i).Infinite
  /-- It suffices to avoid a single colour modulo finite sets to have a finite bound. -/
  bounded : ∀ B : Set I, B.Countable → ∀ n : ℕ,
    (∀ i, t i = n → (B ∩ A i).Finite) → ∃ F : Finset I, (B \ ⋃ i ∈ F, A i).Finite
  /-- Choose a single omission per inning so that every finite family of supports
  and every finite set of points are simultaneously avoided arbitrarily late. -/
  choose : ∀ U : ℕ → Set (Set I),
    (∀ m, ∀ s ∈ U m, ∃ F : Finset I, (s \ ⋃ i ∈ F, A i).Finite) →
    (∀ m (F B : Finset I), ∃ s ∈ U m, Disjoint ((⋃ i ∈ F, A i) ∪ ↑B) s) →
    ∃ S : ℕ → Set I, (∀ m, S m ∈ U m) ∧
      ∀ (F B : Finset I) (N : ℕ), ∃ m ≥ N, Disjoint ((⋃ i ∈ F, A i) ∪ ↑B) (S m)

/-- All omissions have finite bounds, and each point is omitted only finitely often. -/
structure Admissible (S : ℕ → Set I) (H : Set (Set I)) : Prop where
  /-- Each omission is covered modulo finite by finitely many supports. -/
  small : ∀ m, ∃ F : Finset (Set I), (↑F : Set (Set I)) ⊆ H ∧
    (S m \ ⋃₀ (↑F : Set (Set I))).Finite
  /-- Each point belongs to only finitely many omissions. -/
  eventually : ∀ x, ∀ᶠ m in atTop, x ∉ S m

/-- Enlarging the family of supports preserves admissibility. -/
theorem Admissible.mono {S : ℕ → Set I} {H K : Set (Set I)} (h : Admissible S H)
    (hs : H ⊆ K) : Admissible S K := by
  refine ⟨fun m ↦ ?_, h.eventually⟩
  obtain ⟨F, hf, hfin⟩ := h.small m
  exact ⟨F, hf.trans hs, hfin⟩

/-- Every finite union of supports is avoided arbitrarily late. -/
def Good (S : ℕ → Set I) (H : Set (Set I)) : Prop :=
  ∀ F : Finset (Set I), (↑F : Set (Set I)) ⊆ H → ∀ N : ℕ,
    ∃ m ≥ N, Disjoint (⋃₀ (↑F : Set (Set I))) (S m)

/-- Point-finiteness lets us add finitely many prescribed points to an avoidance request. -/
theorem Good.avoid {S : ℕ → Set I} {H : Set (Set I)} (h : Good S H) (ha : Admissible S H)
    (F : Finset (Set I)) (hf : (↑F : Set (Set I)) ⊆ H) (B : Finset I) (N : ℕ) :
    ∃ m ≥ N, Disjoint (⋃₀ (↑F : Set (Set I)) ∪ ↑B) (S m) := by
  obtain ⟨k, hk⟩ := eventually_atTop.mp ((eventually_all_finite B.finite_toSet).mpr
    fun x _ ↦ ha.eventually x)
  obtain ⟨m, hm, hd⟩ := h F hf (max N k)
  exact ⟨m, (le_max_left _ _).trans hm, disjoint_union_left.mpr
    ⟨hd, disjoint_left.mpr fun x ↦ hk m ((le_max_right _ _).trans hm) x⟩⟩

end TopologyByExample.Coloured.Single
