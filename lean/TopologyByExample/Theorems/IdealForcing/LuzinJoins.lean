/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IdealForcing.JoinTests
public import TopologyByExample.Theorems.LuzinSets

/-!
# Failure of bounding and non-splitting from a Luzin set

On Baire space take the Borel hull ideals of sets missing a Luzin set
and sets missing its complement. Each quotient has dense singletons.
The join is nontrivial, but it contains every Borel meagre set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.IdealForcing

open Representation

private abbrev X := ℕ → ℕ

private abbrev avoid (S : Set X) := restricted atPoint S

private abbrev joinAt (L : Set X) := joinIdeal (avoid L) (avoid Lᶜ)

private theorem small {S B : Set X} (hb : MeasurableSet B) :
    B ∈ avoid S ↔ ∀ x ∈ S, x ∉ B := by
  refine ⟨?_, fun h ↦ ⟨B, borel_iff.mpr hb, Subset.rfl, h⟩⟩
  rintro ⟨_, _, h, hx⟩ x hs he
  exact hx x hs (h he)

private theorem notBorel {L : Set X} (hL : IsLuzinSet L) : ¬MeasurableSet L := by
  intro hb
  obtain ⟨f, hf, hfc, hi⟩ := contains_cantor hb hL.not_countable
  have hc := isCompact_range hfc
  have hu (n : ℕ) : ∃ k, ∀ x ∈ range f, x n ≤ k := by
    obtain ⟨k, hk⟩ := (hc.image (continuous_apply n)).finite_of_discrete.bddAbove
    exact ⟨k, fun _ hx ↦ hk (mem_image_of_mem _ hx)⟩
  choose g hg using hu
  have hm := bounded_meagre g (fun x hx n ↦ hg n x hx)
  have hcount := hL.countable_inter _ hm
  rw [inter_eq_right.mpr hf] at hcount
  exact not_countable_cantor_range hi hcount

private theorem nontrivial {L : Set X} (hL : IsLuzinSet L) : univ ∉ joinAt L := by
  rintro ⟨A, ⟨_, _, hA, ha⟩, B, ⟨C, hc, hB, hb⟩, h⟩
  apply notBorel hL
  have he : L = C := by
    ext x
    refine ⟨fun hx ↦ hB ((h (mem_univ x)).resolve_left fun h' ↦ ha x hx (hA h')), ?_⟩
    exact fun hx ↦ by_contra fun h' ↦ hb x h' hx
  rw [he]
  exact borel_iff.mp hc

private theorem large {L E : Set X} (hL : IsLuzinSet L) (he : IsBorelSet E)
    (hp : E ∉ joinAt L) : ¬IsMeagre E := by
  intro hm
  apply hp
  have hc := (hL.countable_inter E hm).measurableSet
  refine ⟨E \ (L ∩ E), (small ((borel_iff.mp he).diff hc)).mpr ?_,
    L ∩ E, (small hc).mpr ?_, ?_⟩
  · exact fun x hx h ↦ h.2 ⟨hx, h.1⟩
  · exact fun x hx h ↦ hx h.1
  · exact fun x hx ↦ (em (x ∈ L ∩ E)).symm.imp_left (And.intro hx)

private theorem compl_nonempty {L : Set X} (hL : IsLuzinSet L) : Lᶜ.Nonempty := by
  by_contra h
  exact notBorel hL ((eq_univ_of_forall fun x ↦ by_contra fun hx ↦ h ⟨x, hx⟩).symm ▸
    MeasurableSet.univ)

/-- A Luzin set in Baire space provides two proper bounding non-splitting
factors with a nontrivial join failing both tests. The factors here have
dense positive singletons. -/
theorem luzin_join {L : Set (ℕ → ℕ)} (hL : IsLuzinSet L) :
    ∃ I J : Set (Set (ℕ → ℕ)), IsBorelSigmaIdeal I ∧ IsBorelSigmaIdeal J ∧
      DensePoints I ∧ DensePoints J ∧
      ProperBoundingNonSplitting (ℕ → ℕ) I ∧ ProperBoundingNonSplitting (ℕ → ℕ) J ∧
      univ ∉ joinIdeal I J ∧ ¬IsBoundingIdealForcing (ℕ → ℕ) (joinIdeal I J) ∧
      ¬AddsNoSplitting (ℕ → ℕ) (joinIdeal I J) := by
  have hs : L.Nonempty := Set.Infinite.nonempty (fun h ↦ hL.not_countable h.countable)
  have hi := restricted_ideal point_ideal hs
  have hj := restricted_ideal point_ideal (compl_nonempty hL)
  refine ⟨avoid L, avoid Lᶜ, hi, hj, dense_points _, dense_points _,
    of_dense_points hi.1 (dense_points _), of_dense_points hj.1 (dense_points _),
    nontrivial hL, failure_of_nonmeagre_projection (nontrivial hL) continuous_id ?_⟩
  intro E he hp
  rw [image_id]
  exact large hL he hp

private instance : PerfectSpace X := by
  by_contra hn
  exact DiscreteNaturalsPower.no_isolated_point
    (hasIsolatedPoint_iff_not_perfectSpace.mpr hn).exists_isOpen_singleton

/-- Under CH a Luzin set suffices for the simultaneous failure. -/
theorem luzin_join_of_ch (hc : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ I J : Set (Set (ℕ → ℕ)), IsBorelSigmaIdeal I ∧ IsBorelSigmaIdeal J ∧
      DensePoints I ∧ DensePoints J ∧
      ProperBoundingNonSplitting (ℕ → ℕ) I ∧ ProperBoundingNonSplitting (ℕ → ℕ) J ∧
      univ ∉ joinIdeal I J ∧ ¬IsBoundingIdealForcing (ℕ → ℕ) (joinIdeal I J) ∧
      ¬AddsNoSplitting (ℕ → ℕ) (joinIdeal I J) := by
  obtain ⟨_, h⟩ := LuzinCH.exists_isLuzinSet (X := X) hc
  exact luzin_join h

end TopologyByExample.IdealForcing
