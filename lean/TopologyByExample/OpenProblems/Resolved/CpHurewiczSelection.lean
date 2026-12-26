/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Definitions
import TopologyByExample.OpenProblems.DefinitionBridges
import TopologyByExample.Theorems.HurewiczGroupable
import TopologyByExample.Theorems.TinyBundle005
import TopologyByExample.Theorems.TinyBundle006

/-!
# Eventual finite selections from arbitrary open covers

Reduce each cover to a countable subcover by the Menger property, then use the Hurewicz
bound on initial segments. In particular a sequence of indexed covers can be handled even
when some covers contain the whole space or have repeated members.

This file was written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.CpHurewicz

open SelectionPrinciples

variable {X : Type} [TopologicalSpace X]

private theorem enumerate_cover (hX : Hurewicz X) (x₀ : X) (𝒰 : Set (Set X))
    (ho : ∀ U ∈ 𝒰, IsOpen U) (hc : ∀ x, ∃ U ∈ 𝒰, x ∈ U) :
    ∃ V : ℕ → Set X, (∀ i, V i ∈ 𝒰) ∧ ∀ x, ∃ i, x ∈ V i := by
  by_cases hu : univ ∈ 𝒰
  · exact ⟨fun _ ↦ univ, fun _ ↦ hu, fun x ↦ ⟨0, mem_univ x⟩⟩
  obtain ⟨U, hU, -⟩ := hc x₀
  have hop : 𝒰 ∈ openCovers X := ⟨⟨⟨U, hU⟩, hc, hu⟩, ho⟩
  obtain ⟨F, hF, hcov⟩ := hX.menger (fun _ ↦ 𝒰) (fun _ ↦ hop)
  have hcount : (⋃ n, (↑(F n) : Set (Set X))).Countable :=
    countable_iUnion fun n ↦ (F n).finite_toSet.countable
  obtain ⟨V, hV⟩ := hcount.exists_eq_range hcov.nonempty
  refine ⟨V, fun i ↦ ?_, fun x ↦ ?_⟩
  · have hi : V i ∈ ⋃ n, (↑(F n) : Set (Set X)) := hV.symm ▸ mem_range_self i
    obtain ⟨n, hn⟩ := mem_iUnion.mp hi
    exact hF n hn
  · obtain ⟨W, hW, hx⟩ := hcov.covers x
    rw [hV] at hW
    obtain ⟨i, rfl⟩ := hW
    exact ⟨i, hx⟩

/-- The Hurewicz property is equivalent to eventual pointwise coverage by finite selections,
including for covers admitting a finite subcover. -/
theorem hurewicz_iff_eventual :
    IsHurewiczSpace X ↔ ∀ 𝒰 : ℕ → Set (Set X), (∀ n, ∀ U ∈ 𝒰 n, IsOpen U) →
      (∀ n x, ∃ U ∈ 𝒰 n, x ∈ U) →
      ∃ ℱ : ℕ → Set (Set X), (∀ n, (ℱ n).Finite ∧ ℱ n ⊆ 𝒰 n) ∧
        ∀ x, ∃ N : ℕ, ∀ n ≥ N, x ∈ ⋃₀ ℱ n := by
  classical
  rw [isHurewiczSpace_iff_hurewicz]
  constructor
  · intro hX 𝒰 ho hc
    rcases isEmpty_or_nonempty X with he | hx₀
    · exact ⟨fun _ ↦ ∅, fun _ ↦ ⟨finite_empty, empty_subset _⟩, fun x ↦ (he.false x).elim⟩
    choose V hV hcov using fun n ↦ enumerate_cover hX (Classical.choice hx₀) (𝒰 n) (ho n) (hc n)
    obtain ⟨b, hb⟩ := hX.exists_bound V (fun n i ↦ ho n _ (hV n i)) hcov
    refine ⟨fun n ↦ V n '' Iic (b n),
      fun n ↦ ⟨(finite_Iic _).image _, image_subset_iff.mpr fun i _ ↦ hV n i⟩, fun x ↦ ?_⟩
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hb x)
    refine ⟨N, fun n hn ↦ ?_⟩
    obtain ⟨i, hi, hx⟩ := hN n hn
    exact mem_sUnion.mpr ⟨V n i, ⟨i, mem_Iic.mpr hi, rfl⟩, hx⟩
  · intro h 𝒰 ho hn
    obtain ⟨ℱ, hF, hc⟩ := h 𝒰 (fun n ↦ (ho n).isOpen) (fun n ↦ (ho n).covers)
    let F (n : ℕ) := (hF n).1.toFinset
    have hsub (n : ℕ) : (↑(F n) : Set (Set X)) ⊆ 𝒰 n := by
      simpa only [F, Set.Finite.coe_toFinset] using (hF n).2
    refine ⟨F, hsub, gammaCovers_of_eventual_finite_selections ho hn F hsub ?_⟩
    intro x
    apply eventually_atTop.mpr
    simpa only [F, Set.Finite.coe_toFinset] using hc x

/-- Select finitely many actual indices per row of an indexed open cover. -/
theorem hurewicz_select {ι : Type} (hX : IsHurewiczSpace X) (U : ℕ → ι → Set X)
    (ho : ∀ n i, IsOpen (U n i)) (hc : ∀ n x, ∃ i, x ∈ U n i) :
    ∃ F : ℕ → Finset ι, ∀ x, ∃ N : ℕ, ∀ n ≥ N, ∃ i ∈ F n, x ∈ U n i := by
  classical
  have hopen (n : ℕ) : ∀ V ∈ range (U n), IsOpen V := by
    rintro _ ⟨i, rfl⟩
    exact ho n i
  have hcov (n : ℕ) (x : X) : ∃ V ∈ range (U n), x ∈ V := by
    obtain ⟨i, hi⟩ := hc n x
    exact ⟨_, mem_range_self i, hi⟩
  obtain ⟨ℱ, hF, he⟩ := hurewicz_iff_eventual.mp hX _ hopen hcov
  have liftRow (n : ℕ) : ∃ t : Finset ι, U n '' (↑t : Set ι) = ℱ n := by
    have hs : ℱ n ⊆ U n '' univ := by simpa only [image_univ] using (hF n).2
    obtain ⟨t, -, ht, hEq⟩ := (hF n).1.exists_subset_finite_image_eq hs
    exact ⟨ht.toFinset, by simpa only [Set.Finite.coe_toFinset] using hEq⟩
  choose F hF' using liftRow
  refine ⟨F, fun x ↦ ?_⟩
  obtain ⟨N, hN⟩ := he x
  refine ⟨N, fun n hn ↦ ?_⟩
  obtain ⟨V, hV, hx⟩ := mem_sUnion.mp (hN n hn)
  rw [← hF' n] at hV
  obtain ⟨i, hi, rfl⟩ := hV
  exact ⟨i, hi, hx⟩

end TopologyByExample.OpenProblems.Solutions.CpHurewicz
