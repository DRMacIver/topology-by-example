/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Towers.Compactum
import all TopologyByExample.Theorems.Transversal.Towers.Compactum
import TopologyByExample.Theorems.Transversal.Embedding
import TopologyByExample.Crosswalk.AssertDecl
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# A single obstruction throughout the deletion of finite labels

Every selected word ends in a one, so a branch with finite support
can add only finitely many hits. Every thinning therefore has the
same converging transversal before and after any such deletion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function OnePoint

namespace TopologyByExample.Alpha.Branch

open CardinalCharacteristics Ellentuck Orthogonal PsiPartitions ScaleSets

/-- Words ending in their (n+1)st one, encoded by initial segments of ranges. -/
noncomputable def endWords (n : ℕ) : Set ℕ :=
  {p | ∃ g : ℕ → ℕ, StrictMono g ∧ prefixCode (rangeCode g) (g n + 1) = p}

variable {Y T : Set Bits}

/-- Subsets of the array see no extra obstruction from finite supports. -/
theorem avoids_finite_labels {A : Set ℕ} (ha : A ⊆ ⋃ n, endWords n)
    (hu : T ⊆ ScaleSets.finiteSupport ∪ Y)
    (hb : Avoids (range (branches Y).trace) A) : Avoids (range (branches T).trace) A := by
  rintro _ ⟨⟨z, hz⟩, rfl⟩
  rcases hu hz with h | h
  · change (support z).Finite at h
    refine (h.image fun k ↦ prefixCode z (k + 1)).subset ?_
    rintro p ⟨hp, k, hk⟩
    obtain ⟨n, g, -, he⟩ := mem_iUnion.mp (ha hp)
    have heq := he.trans hk.symm
    have hmem : g n ∈ support (rangeCode g) := by
      rw [support_rangeCode]
      exact mem_range_self _
    refine ⟨g n, (prefixCode_agree heq (Nat.lt_succ_self _)).symm.trans hmem, ?_⟩
    exact (congrArg (prefixCode z) (prefixCode_length heq)).trans hk
  · exact hb _ (mem_range_self (⟨z, h⟩ : Y))

variable {X : Set (ℕ → ℕ)}

/-- All three requirements on the same array, uniformly for every choice of
the additional finite labels. -/
theorem common_array (h : GeneralizedTower X) (hl : rangeCode '' X ⊆ T)
    (hu : T ⊆ ScaleSets.finiteSupport ∪ rangeCode '' X) :
    Pairwise (Disjoint on endWords) ∧
      (∀ n, (endWords n).Infinite ∧ Avoids (range (branches T).trace) (endWords n)) ∧
      (∀ B, Avoids (range (branches T).trace) B → {n | (endWords n \ B).Finite}.Finite) ∧
      ∀ t : ℕ → Set ℕ, (∀ n, t n ⊆ endWords n) → (∀ n, (t n).Infinite) →
        ∃ a : ℕ → ℕ, (∀ n, a n ∈ t n) ∧ Avoids (range (branches T).trace) (range a) := by
  rw [image_eq_range] at hl hu
  have hf (i : X) := h.2.1 _ i.property
  refine ⟨rows_disjoint, fun n ↦ ⟨row_infinite n, ?_⟩, ?_, ?_⟩
  · exact avoids_finite_labels (subset_iUnion endWords n) hu (avoids_row hf n)
  · intro B hb
    by_contra hi
    apply h.2.2.unbounded hf h.1
    refine bounded_of_rows hf ?_ hi
    rintro _ ⟨⟨z, hz⟩, rfl⟩
    exact hb _ (mem_range_self (⟨z, hl hz⟩ : T))
  · intro t ht hi
    obtain ⟨a, ha, hb⟩ := choose_words hf h.2.2.differentSelections ht hi
    refine ⟨a, ha, avoids_finite_labels ?_ hu hb⟩
    rintro _ ⟨n, rfl⟩
    exact mem_iUnion.mpr ⟨n, ht n (ha n)⟩

/-- Full transversal dichotomy fails after adding any family of finite labels. -/
theorem not_fullAt_between (h : GeneralizedTower X) (hl : rangeCode '' X ⊆ T)
    (hu : T ⊆ ScaleSets.finiteSupport ∪ rangeCode '' X) :
    ¬FullAt (∞ : (branches T).compactum) := by
  let A := branches T
  let _ := topology (range A.trace)
  intro hfull
  have hh : FullAt (0 : ℕ) := by
    apply hfull.restrict (Psi.injective (range A.trace))
    intro B
    rw [Psi.converges A.almostDisjoint, preimage_image_eq _ (Psi.injective _), converges_iff]
  obtain ⟨hd, hr, hn, hs⟩ := common_array h hl hu
  have rows : Rows 0 endWords := fun n ↦ ⟨to_countable _, (hr n).1,
    (converges_iff _ _).mpr (hr n).2⟩
  have hits : ∀ t : ℕ → Set ℕ, (∀ n, t n ⊆ endWords n) → (∀ n, (t n).Infinite) →
      univ ∈ rowIdeal .hit 0 t := by
    intro t ht hi
    obtain ⟨a, ha, he⟩ := hs t ht hi
    exact ⟨range a, (converges_iff _ _).mpr he, fun n _ ↦ ⟨_, ha n, mem_range_self n⟩⟩
  obtain ⟨B, hb, hm⟩ := hh endWords rows hd hits
  exact hm (hn B ((converges_iff _ _).mp hb))

assert_standard_axioms common_array
assert_standard_axioms not_fullAt_between

end TopologyByExample.Alpha.Branch
