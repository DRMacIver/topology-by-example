/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TsabanDSpace

/-!
# Simultaneous finite patterns on a family of disjoint tuples

Fullness will be maintained at every earlier test when a new block
of rows is added. Requiring infinitely many matches lets us discard
any finite collection of forbidden tuples.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.DiamondRows

open Tsaban

/-- A test consists of disjoint, nonempty tuples of fixed finite length. -/
structure Test where
  /-- Tuple size. -/
  m : ℕ
  /-- Every tuple has an entry. -/
  pos : 0 < m
  /-- Tuples available for the test. -/
  family : Set (Fin m → Ω)
  /-- Each tuple uses distinct coordinates. -/
  inj : ∀ t ∈ family, Function.Injective t
  /-- Different tuples have no common coordinates. -/
  disj : PairwiseDisjointTuples family
  /-- There are infinitely many tuples. -/
  inf : family.Infinite

namespace Test

variable (T : Test)

/-- All columns used by the test precede a given stage. -/
def Below (a : Ω) : Prop := ∀ s ∈ T.family, TupleBelow a s

/-- The tuples giving the prescribed bits on a set of rows. -/
def hits (A : Set Cantor) (u : Cantor → Fin T.m → Bool) : Set (Fin T.m → Ω) :=
  {s ∈ T.family | ∀ x ∈ A, x ∈ cyl (u x) s}

/-- Every finite set of distinct rows admits all simultaneous patterns infinitely often. -/
def Full (Y : Set Cantor) : Prop :=
  ∀ A ⊆ Y, A.Finite → ∀ u, (T.hits A u).Infinite

/-- All finite restrictions on rows from a specified set. -/
def restrictions (Y : Set Cantor) : Set (Set (Fin T.m → Ω)) :=
  {F | ∃ A ⊆ Y, A.Finite ∧ ∃ u, F = T.hits A u}

variable {T} {Y Z : Set Cantor}

/-- Fullness passes to subsets. -/
theorem Full.mono (h : T.Full Y) (hsub : Z ⊆ Y) : T.Full Z :=
  fun A ha hf ↦ h A (ha.trans hsub) hf

/-- With no rows to prescribe, every tuple matches. -/
theorem full_empty (T : Test) : T.Full ∅ := by
  intro A ha _ u
  rw [subset_empty_iff.mp ha]
  simpa [hits] using T.inf

/-- To adjoin one row, it suffices to realize every additional pattern on each
family remaining after prescribing finitely many old rows. -/
theorem Full.insert (h : T.Full Y) {x : Cantor}
    (hx : ∀ F ∈ T.restrictions Y, ∀ b, {s ∈ F | x ∈ cyl b s}.Infinite) :
    T.Full (insert x Y) := by
  intro A ha hf u
  by_cases hm : x ∈ A
  · have hs : A \ {x} ⊆ Y := by
      intro z hz
      exact (ha hz.1).resolve_left hz.2
    refine (hx _ ⟨_, hs, hf.sdiff, u, rfl⟩ (u x)).mono ?_
    rintro s ⟨⟨hs, hv⟩, hx⟩
    refine ⟨hs, fun z hz ↦ ?_⟩
    by_cases he : z = x
    · rwa [he]
    exact hv z ⟨hz, he⟩
  exact h A (fun z hz ↦ (ha hz).resolve_left fun he ↦ hm (he ▸ hz)) hf u

/-- A map of rows preserving the tested entries preserves fullness.
In particular the map may identify rows. -/
theorem Full.image (h : T.Full Y) {f : Cantor → Cantor}
    (hf : ∀ y ∈ Y, ∀ s ∈ T.family, ∀ i, f y (s i) = y (s i)) :
    T.Full (f '' Y) := by
  intro A ha hfin u
  obtain ⟨B, hb, hB, he⟩ := hfin.exists_subset_finite_image_eq ha
  refine (h B hb hB (u ∘ f)).mono ?_
  rintro s ⟨hs, hm⟩
  refine ⟨hs, ?_⟩
  rw [← he]
  rintro _ ⟨y, hy, rfl⟩ i
  rw [hf y (hb hy) s hs i]
  exact hm y hy i

end Test

end TopologyByExample.DiamondRows
