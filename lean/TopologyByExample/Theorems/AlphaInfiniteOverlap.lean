/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlapProfile

/-!
# Detecting overlap modulo finite sets

Whenever a restriction on the nerve of the rows passes to smaller
nerves, imposing that restriction only on the infinite intersections
gives the same cofinite selection principle.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {x : X} {g : ℕ → ℕ}

/-- Replace nonempty intersections by infinite ones in any hereditary
condition on the nerve. -/
theorem halfFor_iff_infinite_intersections {P : (ℕ → Set X) → Prop}
    {Q : (Finset ℕ → Prop) → Prop} (hd : Antitone Q)
    (he : ∀ s, P s ↔ Q fun J ↦ (commonRows s J).Nonempty) :
    HalfFor x P ↔ HalfFor x (fun s ↦ Q fun J ↦ (commonRows s J).Infinite) := by
  constructor
  · intro h
    apply HalfFor.infinite_intersections
    exact h.mono fun s ↦ (he s).mpr
  intro h
  exact h.mono fun s hp ↦ hd (fun J hi ↦ Set.Infinite.nonempty hi) ((he s).mp hp)

omit [TopologicalSpace X] in
/-- A bound on multiplicity is a bound on the sizes of the faces of
the nerve containing each given vertex. -/
theorem rowBound_iff_common {s : ℕ → Set X} :
    RowBound g s ↔ ∀ J, (commonRows s J).Nonempty → ∀ n ∈ J, J.card ≤ g n := by
  constructor
  · rintro h J ⟨z, hz⟩ n hn
    exact h n z (hz n hn) J hz
  intro h n z hz I hi
  have hc := h (insert n I) ⟨z, fun i hm ↦ by
    rcases Finset.mem_insert.mp hm with rfl | hm
    · exact hz
    exact hi i hm⟩ n (Finset.mem_insert_self _ _)
  exact (Finset.card_le_card (Finset.subset_insert _ _)).trans hc

/-- To limit multiplicity in a given row one need only test finite
subfamilies with infinite intersection. -/
theorem rowBound_iff_infinite_intersections :
    HalfFor x (RowBound g) ↔ HalfFor x (fun s ↦
      ∀ J, (commonRows s J).Infinite → ∀ n ∈ J, J.card ≤ g n) :=
  halfFor_iff_infinite_intersections
    (Q := fun R ↦ ∀ J, R J → ∀ n ∈ J, J.card ≤ g n)
    (fun _ _ he h J hj ↦ h J (he J hj)) (fun _ ↦ rowBound_iff_common)

/-- The same criterion with an existentially quantified bound. -/
theorem rowBounded_iff_infinite_intersections :
    HalfFor x RowBounded ↔ HalfFor x (fun s ↦
      ∃ g : ℕ → ℕ, ∀ J, (commonRows s J).Infinite → ∀ n ∈ J, J.card ≤ g n) := by
  apply halfFor_iff_infinite_intersections
    (Q := fun R ↦ ∃ g : ℕ → ℕ, ∀ J, R J → ∀ n ∈ J, J.card ≤ g n)
  · rintro _ _ he ⟨g, h⟩
    exact ⟨g, fun J hj ↦ h J (he J hj)⟩
  exact fun _ ↦ exists_congr fun _ ↦ rowBound_iff_common

/-- For compact incidence, it suffices to exclude infinite subfamilies
in which every finite intersection is infinite. -/
theorem compactIncidence_iff_infinite_intersections :
    HalfFor x CompactIncidence ↔ HalfFor x (fun s ↦ ∀ I : Set ℕ,
      (∀ J : Finset ℕ, ↑J ⊆ I → (commonRows s J).Infinite) → I.Finite) :=
  halfFor_iff_infinite_intersections
    (Q := fun R ↦ ∀ I : Set ℕ, (∀ J : Finset ℕ, ↑J ⊆ I → R J) → I.Finite)
    (fun _ _ he h I hi ↦ h I fun J hj ↦ he J (hi J hj))
    (fun _ ↦ compactIncidence_iff_centered)

end TopologyByExample.Alpha
