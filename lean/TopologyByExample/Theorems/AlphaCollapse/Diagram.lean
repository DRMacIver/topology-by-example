/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCollapse.Minimum
public import TopologyByExample.Theorems.AlphaRowSpectrum.Profiles

/-!
# Assigning arbitrary profiles to disjoint subsequences

The terms are indexed by pairs of natural numbers. Collapse any
collection of whole columns and retain the common part of their
assigned profiles. This gives a single countable sequential space
in which a sequence of five successive collapses loses exactly one
property at each step.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Along

open RowSpectrum CardinalCharacteristics

/-- Take all terms in the designated columns. -/
def terms (A : Set ℕ) := (fun i : ℕ ↦ i.unpair.1) ⁻¹' A

theorem terms_univ : terms univ = univ := rfl

theorem column {A : Set ℕ} (i j : ℕ) : Nat.pair i j ∈ terms A ↔ i ∈ A := by
  change (Nat.pair i j).unpair.1 ∈ A ↔ _
  rw [Nat.unpair_pair]

theorem product_iff {W : ℕ → Kind → Set (Set ℕ)} (h : ∀ i, Laws (W i))
    (A : Set ℕ) (k : Kind) : terms A ∈ product W k ↔ ∀ i ∈ A, univ ∈ W i k := by
  constructor
  · intro hs i hi
    exact ((h i).ideal k).lower (fun j _ ↦ (column i j).mpr hi) (hs i)
  intro hs i
  by_cases hi : i ∈ A
  · exact ((h i).ideal k).lower (subset_univ _) (hs i hi)
  apply ((h i).ideal k).finite
  exact finite_empty.subset fun j hj ↦ (hi ((column i j).mp hj)).elim

/-- Every countable list of profiles can be prescribed on pairwise
disjoint subsequences. Any union of the subsequences gives the
intersection of the corresponding profiles. -/
theorem diagram (h : pseudoIntersectionNumber = 𝔠) (P : ℕ → Kind → Prop)
    (hp : ∀ i, FinalSegment (P i)) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X) (z : ℕ → X) (V : ℕ → Set X),
      Countable X ∧ T2Space X ∧ SequentialSpace X ∧ Model x z V ∧
      ((∀ i, P i .four) → StronglyFrechetUrysohn (ℕ → X)) ∧
      ∀ (A : Set ℕ) (k : Kind), Space k (Collapse (fibre x z (terms A))) ↔ ∀ i ∈ A, P i k := by
  choose W hw he using fun i ↦ exists_laws (hp i)
  obtain ⟨X, t, x, z, V, hc, ht, hs, hm, hg, hr⟩ := (spectrum h _).mp (Laws.product hw)
  refine ⟨X, t, x, z, V, hc, ht, hs, hm, fun h ↦ hg ?_, fun A k ↦ ?_⟩
  · exact (product_iff hw univ .four).mpr fun i _ ↦ (he i _).mpr (h i)
  rw [hm.space_iff, hr, product_iff hw]
  exact forall_congr' fun i ↦ forall_congr' fun _ ↦ he i k

end TopologyByExample.Alpha.Along
