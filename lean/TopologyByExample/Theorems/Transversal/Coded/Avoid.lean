/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Coded.Tests

/-!
# Escaping all finite unions that disagree with one code

The small test family can be applied to a whole group of rows.
Membership in the family of shorter prefixes causes no problem
because the rows come from distinct almost disjoint generators.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter

namespace TopologyByExample.Alpha.Transversal.Coded

open CardinalCharacteristics
open Cardinal hiding univ

variable {ι : Type} [LinearOrder ι] {S : ι → Set ℕ} {M : Set (Set ℕ)} {a : ι} {d : ι → Bool}

/-- The test family has eventually finite intersections with any
group of rows whose earlier decisions follow the code. -/
theorem eventually_finite (hm : IsAlmostDisjointFamily M)
    {b Z : ℕ → Set ℕ} (hb : Injective b) (hbM : ∀ n, b n ∈ M)
    (hz : ∀ n, Z n ⊆ b n) (he : ∀ j < a, ∀ᶠ n in atTop, (Z n \ side (S j) (d j)).Finite)
    (T : Set ℕ) (ht : T ∈ tests S M a d) : ∀ᶠ n in atTop, (Z n ∩ T).Finite := by
  rcases ht with ((hp | ⟨j, rfl⟩) | ⟨m, rfl⟩)
  · obtain ⟨N, hn⟩ := ((finite_singleton T).preimage hb.injOn).bddAbove
    filter_upwards [eventually_gt_atTop N] with n h
    have hne : b n ≠ T := fun h' ↦ h.not_ge (hn (show n ∈ b ⁻¹' {T} from h'))
    exact (hm.finite_inter (hbM n) hp.1 hne).subset (inter_subset_inter_left _ (hz n))
  · exact he j j.property
  · exact Eventually.of_forall fun _ ↦ (finite_Iic _).subset inter_subset_right

/-- A protected sequence of sets escapes each finite union of
generators, provided none of them matches this code. -/
theorem misses [WellFoundedLT ι] {t : ℕ → Set ℕ}
    (h : DominatingMad.Protected (tests S M a d) t) {C : Set (Set ℕ)}
    (hc : C.Finite) (hC : C ⊆ M) (hn : ∀ A ∈ C, ¬ Matches S a d A) :
    (DominatingMad.missed t C).Infinite := by
  have hcov : ∃ D ⊆ tests S M a d, D.Finite ∧ ⋃₀ C ⊆ ⋃₀ D := by
    induction C, hc using Set.Finite.induction_on with
    | empty => exact ⟨∅, empty_subset _, finite_empty, Subset.rfl⟩
    | @insert A C _ _ ih =>
      obtain ⟨D, hd, hdf, hsub⟩ := ih ((subset_insert A C).trans hC) fun B hB ↦
        hn B (mem_insert_of_mem _ hB)
      obtain ⟨E, he, hef, ha⟩ := covered (hC (mem_insert A C)) (hn A (mem_insert A C))
      refine ⟨E ∪ D, union_subset he hd, hef.union hdf, ?_⟩
      rw [sUnion_insert, sUnion_union]
      exact union_subset_union ha hsub
  obtain ⟨D, hd, hf, hu⟩ := hcov
  exact (h D hf hd).mono fun _ hn ↦ Disjoint.mono_right hu hn

/-- Thin a single group of rows, losing all finite unions whose
generators disagree with its string. -/
theorem avoid [WellFoundedLT ι] (hm : IsAlmostDisjointFamily M)
    (hd : Different S M) (ha : #(Iio a) < dominatingNumber)
    {b Z : ℕ → Set ℕ} (hb : Injective b) (hbM : ∀ n, b n ∈ M)
    (hz : ∀ n, Z n ⊆ b n ∧ (Z n).Infinite)
    (he : ∀ j < a, ∀ᶠ n in atTop, (Z n \ side (S j) (d j)).Finite) :
    ∃ t : ℕ → Set ℕ, (∀ n, t n ⊆ Z n ∧ (t n).Infinite) ∧
      ∀ C : Set (Set ℕ), C.Finite → C ⊆ M → (∀ A ∈ C, ¬ Matches S a d A) →
        (DominatingMad.missed t C).Infinite := by
  obtain ⟨t, -, ht, hp⟩ := DominatingMad.thin (hd.tests_lt ha d) (fun n ↦ (hz n).2)
    (eventually_finite hm hb hbM (fun n ↦ (hz n).1) he)
  exact ⟨t, ht, fun _ hc hC ↦ misses hp hc hC⟩

end TopologyByExample.Alpha.Transversal.Coded
