/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaChoice.Offers
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Choosing tails instead of points

In the cofinite version of the choice game, the first player offers an
injective sequence tending to x and the second player answers with a
tail. Require disjoint ranges of the offered sequences and convergence
of the union of the chosen tails. The two simplest rules for the set
of answered innings give α₁ and α₁.₅.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Choice

variable {X : Type*} [TopologicalSpace X] {x : X} {P : Set ℕ → Prop}

/-- A row with a fixed injective enumeration. -/
abbrev Stream (x : X) := {u : ℕ → X // Injective u ∧ Tendsto u atTop (𝓝 x)}

/-- The corresponding row. -/
def Stream.points (a : Stream x) := range a.val

/-- The part of the row retained when replying with k. -/
def Stream.tail (a : Stream x) (k : ℕ) := a.val '' Ici k

/-- The discarded part of a row is finite. -/
theorem Stream.finite (a : Stream x) (k : ℕ) :
    (a.points \ a.tail k).Finite := by
  refine ((finite_Iio k).image a.val).subset ?_
  rintro _ ⟨⟨i, rfl⟩, hi⟩
  exact ⟨i, mem_Iio.mpr (lt_of_not_ge fun h ↦ hi ⟨i, h, rfl⟩), rfl⟩

/-- A set contains a tail exactly when it contains the row modulo finite. -/
theorem Stream.cofinite (a : Stream x) {A : Set X} :
    (a.points \ A).Finite ↔ ∃ k, a.tail k ⊆ A := by
  constructor
  · intro hf
    obtain ⟨k, hk⟩ := (hf.preimage (f := a.val) a.property.1.injOn).bddAbove
    refine ⟨k + 1, image_subset_iff.mpr fun j hj ↦ ?_⟩
    exact by_contra fun hn ↦ (Nat.not_succ_le_self _) (le_trans hj
      (hk (show j ∈ a.val ⁻¹' (a.points \ A) from ⟨mem_range_self j, hn⟩)))
  rintro ⟨k, hk⟩
  exact (a.finite k).subset (sdiff_subset_sdiff_right hk)

/-- Every row admits such an enumeration. -/
theorem stream_of_row {A : Set X} (hc : A.Countable) (hi : A.Infinite) (ha : Converges x A) :
    ∃ a : Stream x, a.points = A := by
  have := hc.to_subtype
  have := hi.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ A) := nonempty_equiv_of_countable
  let u : ℕ → X := Subtype.val ∘ e
  have hu : Injective u := Subtype.val_injective.comp e.injective
  have ht : Tendsto u atTop (𝓝 x) := by
    rw [← Nat.cofinite_eq_atTop]
    exact fun U hU ↦ mem_cofinite.mpr (((ha U hU).preimage hu.injOn).subset
      fun n hn ↦ ⟨(e n).property, hn⟩)
  refine ⟨⟨u, hu, ht⟩, ?_⟩
  change range u = A
  rw [show u = Subtype.val ∘ e from rfl, range_comp, e.surjective.range_eq, image_univ]
  exact Subtype.range_val

/-- The ranges form an array in the sense of the α-properties. -/
theorem stream_rows (a : ℕ → Stream x) : Rows x (Stream.points ∘ a) :=
  fun i ↦ ⟨countable_range _, infinite_range_of_injective (a i).property.1,
    converges_range_of_tendsto (a i).property.2⟩

/-- The first player cannot prevent a successful choice of tails
by a fixed disjoint array. -/
def StaticTails (x : X) (P : Set ℕ → Prop) : Prop :=
  ∀ a : ℕ → Stream x, Pairwise (Disjoint on (Stream.points ∘ a)) →
    ∃ I, P I ∧ ∃ d : ℕ → ℕ, Converges x (⋃ i ∈ I, (a i).tail (d i))

/-- Choosing tails tests the cofinite-capture ideal. -/
theorem staticTails_iff :
    StaticTails x P ↔ ∀ s : ℕ → Set X, Rows x s → Pairwise (Disjoint on s) →
      ∃ I ∈ rowIdeal .cofinite x s, P I := by
  constructor
  · intro h s hs hd
    choose a he using fun i ↦ stream_of_row (hs i).1 (hs i).2.1 (hs i).2.2
    have he' : Stream.points ∘ a = s := funext he
    obtain ⟨I, hi, d, hc⟩ := h a (he'.symm ▸ hd)
    refine ⟨I, ⟨_, hc, fun i hm ↦ ?_⟩, hi⟩
    rw [← he i]
    exact (a i).cofinite.mpr ⟨d i, fun _ hy ↦ mem_iUnion₂.mpr ⟨i, hm, hy⟩⟩
  intro h a hd
  obtain ⟨I, ⟨A, ha, hm⟩, hi⟩ := h _ (stream_rows a) hd
  choose! d he using fun i h ↦ (a i).cofinite.mp (hm i h)
  exact ⟨I, hi, d, ha.subset (iUnion₂_subset he)⟩

/-- A tail from every row gives α₁. -/
theorem staticTails_all : StaticTails x (· = univ) ↔ Selects .one x := by
  simp only [staticTails_iff, one_iff_full, rowIdeal.full_iff, exists_eq_right]

/-- Allowing passes gives α₁.₅. -/
theorem staticTails_infinite : StaticTails x Set.Infinite ↔ Selects .half x := by
  rw [staticTails_iff, selects_iff_disjoint]
  refine forall_congr' fun s ↦ forall_congr' fun _ ↦ forall_congr' fun _ ↦ ?_
  constructor
  · rintro ⟨I, ⟨A, ha, ht⟩, hi⟩
    exact ⟨A, ha, hi.mono fun i hm ↦ ht i hm⟩
  rintro ⟨A, ha, hi⟩
  exact ⟨_, ⟨A, ha, fun _ h ↦ h⟩, hi⟩

end TopologyByExample.Alpha.Choice
