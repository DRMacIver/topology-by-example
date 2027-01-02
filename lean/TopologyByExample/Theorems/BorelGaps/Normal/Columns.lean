/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Normal.Padding
public import TopologyByExample.Theorems.BorelGaps.Normal.Extension

/-!
# Removing finite columns

A direct sum only tests its infinite columns, because all subsets
of a finite column belong to its ideal. If the sum contains an
infinite set, the same membership test works after replacing the
finite columns by countably many unrestricted infinite columns.
Otherwise the sum is the finite-set ideal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Separation

variable {ι : Type} {X : ι → Type} {I : ∀ i, Set (Set (X i))}

/-- The inclusion of the infinite columns suffices to test the full sum. -/
theorem exists_infinite_columns (h : ∀ i, Bipolar (I i)) :
    ∃ f : (Σ i : {i // Infinite (X i)}, X i.val) → Σ i, X i,
      Injective f ∧ ∀ A, A ∈ directSum I ↔
        f ⁻¹' A ∈ directSum (fun i : {i // Infinite (X i)} ↦ I i.val) := by
  let f : (Σ i : {i // Infinite (X i)}, X i.val) → Σ i, X i := fun d ↦ ⟨d.1.val, d.2⟩
  refine ⟨f, ?_, fun A ↦ ⟨fun ha i ↦ ha i.val, ?_⟩⟩
  · rintro ⟨i, x⟩ ⟨j, y⟩ he
    have hij : i = j := Subtype.ext (congrArg Sigma.fst he)
    subst j
    have hxy : x = y := eq_of_heq (Sigma.mk.inj he).2
    rw [hxy]
  intro ha i
  by_cases hi : Infinite (X i)
  · exact ha ⟨i, hi⟩
  have : Finite (X i) := Finite.of_not_infinite hi
  exact (h i).finite_mem (toFinite _)

/-- In a countably infinite sum space, only the infinite summands need
to have been built from FIN. No restriction on the number or sizes of the
finite summands is needed. -/
theorem fromFinOmega_directSum [Countable ι] [Infinite (Σ i, X i)]
    (h : ∀ i, Generated (I i)) (hi : ∀ i, Infinite (X i) → FromFinOmega (I i)) :
    FromFinOmega (directSum I) := by
  have hs := Generated.sum h
  have : Countable (Σ i, X i) := hs.countable
  by_cases hex : ∃ A ∈ directSum I, A.Infinite
  · obtain ⟨A, ha, hin⟩ := hex
    let K := directSum (fun i : {i // Infinite (X i)} ↦ I i.val)
    have hk : Bipolar K := bipolar_directSum fun i ↦ (h i.val).bipolar
    obtain ⟨f, hf, ht⟩ := exists_infinite_columns fun i ↦ (h i).bipolar
    obtain ⟨Y, J, g, hj, hg, hy, hu⟩ := exists_padded_sum
      (I := fun i : {i // Infinite (X i)} ↦ I i.val) fun i ↦ hi i.val i.property
    have : Countable Y := hj.fromFin.countable
    obtain ⟨e, he⟩ := exists_transport_of_common_test hk hf hg ht hu ha hin hy
    rw [← he]
    exact hj.iso e
  rw [hs.bipolar.eq_fin_of_no_infinite hex]
  exact FromFinOmega.finite_sets _

end TopologyByExample.Alpha.Transversal.Separation
