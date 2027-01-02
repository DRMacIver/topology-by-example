/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Grid.Tests
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Two kinds of tests for the partial transversal obstruction

Use rows indexed by pairs `(n,k)`. The first tests constrain the rows
over any fixed `n`. The others keep a row only up to a scale bound on
`k`, then test entries beyond the next value of that scale member.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Transversal.Grid

open CardinalCharacteristics

variable {I : Type} {f : I → ℕ → ℕ}

/-- The tests on a scale. For the second kind both scale indices may
be chosen independently. -/
def bands (f : I → ℕ → ℕ) : (ℕ × I) ⊕ (I × I) → Set ((ℕ × ℕ) × ℕ)
  | .inl (n, i) => {p | p.1.1 = n ∧ p.2 ≤ f i p.1.2}
  | .inr (i, j) => {p | p.1.2 ≤ f i p.1.1 ∧ f i (p.1.1 + 1) < p.2 ∧ p.2 ≤ f j p.1.1}

/-- Both kinds of tests have finite vertical sections. -/
theorem bands_finite : RowFinite (bands f) := by
  rintro (⟨n, i⟩ | ⟨i, j⟩) r
  · exact (finite_Iic (f i r.2)).subset fun _ h ↦ h.2
  exact (finite_Iic (f j r.1)).subset fun _ h ↦ h.2.2

/-- A set passing all tests can have infinite sections at only finitely
many rows with the given first coordinate. -/
theorem finite_over (hm : ∀ i, StrictMono (f i)) (hu : IsUnbounded (range f))
    {A : Set ((ℕ × ℕ) × ℕ)} (ha : Passes (bands f) A) (n : ℕ) :
    {k | (sectionAt A (n, k)).Infinite}.Finite := by
  classical
  let S := {k | (sectionAt A (n, k)).Infinite}
  choose! g hg using fun k (hk : k ∈ S) ↦ (show (sectionAt A (n, k)).Infinite from hk).nonempty
  by_contra hi
  obtain ⟨i, hh⟩ := often hm hu (S := S) hi g
  apply hh
  exact ((ha (.inl (n, i))).image fun p ↦ p.1.2).subset fun k hk ↦
    ⟨((n, k), g k), ⟨hg k hk.1, rfl, hk.2⟩, rfl⟩

/-- Two applications of unboundedness confine the first coordinates
of the rows with infinite sections to a finite set. -/
theorem finite_first (hm : ∀ i, StrictMono (f i)) (hu : IsUnbounded (range f))
    {A : Set ((ℕ × ℕ) × ℕ)} (ha : Passes (bands f) A) :
    {n | ∃ k, (sectionAt A (n, k)).Infinite}.Finite := by
  classical
  let S := {n | ∃ k, (sectionAt A (n, k)).Infinite}
  choose! k hk using show ∀ n ∈ S, ∃ k, (sectionAt A (n, k)).Infinite from fun _ h ↦ h
  by_contra hi
  obtain ⟨i, hh⟩ := often hm hu (S := S) hi k
  choose! m hm' ht using fun n hn ↦ (hk n hn).exists_gt (f i (n + 1))
  obtain ⟨j, hj⟩ := often hm hu hh m
  apply hj
  exact ((ha (.inr (i, j))).image fun p ↦ p.1.1).subset fun n hn ↦
    ⟨((n, k n), m n), ⟨hm' n hn.1.1, hn.1.2, ht n hn.1.1, hn.2⟩, rfl⟩

/-- The tests rule out infinite capture on infinitely many rows. -/
theorem finite_sections (hm : ∀ i, StrictMono (f i)) (hu : IsUnbounded (range f))
    {A : Set ((ℕ × ℕ) × ℕ)} (ha : Passes (bands f) A) :
    {r | (sectionAt A r).Infinite}.Finite := by
  have h := (finite_first hm hu ha).biUnion
    (t := fun n ↦ Prod.mk n '' {k | (sectionAt A (n, k)).Infinite})
    fun n _ ↦ (finite_over hm hu ha n).image _
  exact h.subset fun r hr ↦ mem_iUnion₂.mpr ⟨r.1, ⟨r.2, hr⟩, r.2, hr, rfl⟩

variable [LinearOrder I]

/-- A single scale member gives a successful infinite partial graph
inside any prescribed full graph. -/
theorem partial_graph (ho : ∀ i j, i < j → ∀ᶠ n in atTop, f i n < f j n)
    (hu : IsUnbounded (range f)) (g : ℕ × ℕ → ℕ) :
    ∃ J : Set (ℕ × ℕ), J.Infinite ∧ Passes (bands f) (graph g J) := by
  obtain ⟨i, hi⟩ := jumps hu g
  let p (n) := (n, f i n)
  have hp : Injective p := fun _ _ h ↦ congrArg Prod.fst h
  refine ⟨p '' {n | g (p n) ≤ f i (n + 1)}, hi.image hp.injOn, ?_⟩
  rintro (⟨n, a⟩ | ⟨a, b⟩)
  · refine (finite_singleton (p n, g (p n))).subset ?_
    rintro _ ⟨⟨_, ⟨k, -, rfl⟩, rfl⟩, he⟩
    rw [show k = n from he.1]
    exact rfl
  have ev : ∀ᶠ n in atTop, f i n ≤ f a n → f i (n + 1) ≤ f a (n + 1) := by
    rcases lt_trichotomy i a with h | rfl | h
    · obtain ⟨N, hN⟩ := eventually_atTop.mp (ho i a h)
      exact eventually_atTop.mpr ⟨N, fun n hn _ ↦ (hN _ (hn.trans n.le_succ)).le⟩
    · exact Eventually.of_forall fun _ _ ↦ le_rfl
    exact (ho a i h).mono fun _ hn he ↦ (hn.not_ge he).elim
  obtain ⟨N, hN⟩ := eventually_atTop.mp ev
  refine ((finite_Iio N).image fun n ↦ (p n, g (p n))).subset ?_
  rintro _ ⟨⟨_, ⟨n, hn, rfl⟩, rfl⟩, he⟩
  exact ⟨n, lt_of_not_ge fun h ↦ he.2.1.not_ge (hn.trans (hN n h he.1)), rfl⟩

/-- At most 𝔟 tests admit a successful infinite restriction of every
selector but no successful set with infinitely many infinite sections. -/
theorem partial_tests :
    ∃ (K : Type) (E : K → Set ((ℕ × ℕ) × ℕ)), #K ≤ boundingNumber ∧ RowFinite E ∧
      (∀ g, ∃ J, J.Infinite ∧ Passes E (graph g J)) ∧
      ∀ A, Passes E A → {r | (sectionAt A r).Infinite}.Finite := by
  obtain ⟨u, hm, ho, hu⟩ := exists_bounding_scale
  refine ⟨_, bands u, ?_, bands_finite, partial_graph ho hu, fun _ ↦ finite_sections hm hu⟩
  have hb := aleph0_lt_boundingNumber.le
  simp only [mk_sum, mk_prod, mk_nat, lift_id, cardinal_boundingIndex,
    mul_eq_self hb, mul_eq_right hb hb aleph0_ne_zero, add_eq_self hb, le_refl]

end TopologyByExample.Alpha.Transversal.Grid
