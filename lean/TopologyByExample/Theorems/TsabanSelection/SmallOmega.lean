/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaSelection
public import TopologyByExample.Theorems.LeafBundle006
public import TopologyByExample.Theorems.RothbergerBounds

/-!
# The pseudo-intersection and meagre covering bounds for single selections

Single selections from open ω-covers reduce to diagonalizing countable arrays. An eventual
diagonal gives a γ-cover. A single hit for each finite subset gives an ω-cover.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal Set Filter TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

variable {X : Type} [TopologicalSpace X]

/-- Below 𝔭, every second countable space has the Gerlits–Nagy property. -/
theorem gerlitsNagy_of_cardinal_lt_pseudoIntersectionNumber [SecondCountableTopology X]
    (hX : #X < pseudoIntersectionNumber) : GerlitsNagy X := by
  intro U hu
  choose V hv hc using fun n ↦ exists_omegaCover_enumeration (hu n).1 (hu n).2
  obtain ⟨g, hg⟩ := exists_diagonal_of_lt_pseudoIntersectionNumber hX
    (fun x n k ↦ x ∈ V n k) (fun n F ↦ hc n F)
  refine ⟨fun n ↦ V n (g n), fun n ↦ hv n (g n),
    range_mem_gammaCovers_of_eventually _ (fun n ↦ (hu n).1.isOpen _ (hv n (g n))) ?_ hg⟩
  exact fun n hn ↦ (hu n).1.not_univ (hn ▸ hv n (g n))

/-- Below the meagre covering number one choice per ω-cover suffices to
cover every finite subset. -/
theorem sOne_omega_omega_of_cardinal_lt_meagreCoveringNumber [SecondCountableTopology X]
    (hX : #X < meagreCoveringNumber) : SOne (omegaCovers X) (omegaCovers X) := by
  intro U hu
  choose V hv hc using fun n ↦ exists_omegaCover_enumeration (hu n).1 (hu n).2
  choose f hf using fun (F : Finset X) (n : ℕ) ↦ hc n F
  have hcard := mk_finset_lt_of_aleph0_lt
    (aleph0_lt_aleph_one.trans_le aleph_one_le_meagreCoveringNumber) hX
  obtain ⟨g, hg⟩ := hasCommonMatch_iff.mpr hcard _ le_rfl f
  refine ⟨fun n ↦ V n (g n), fun n ↦ hv n (g n),
    mem_omegaCovers_of_forall_finset_subset ?_ ?_ ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (hu n).1.isOpen _ (hv n (g n))
  · rintro ⟨n, hn⟩
    exact (hu n).1.not_univ (hn ▸ hv n (g n))
  · intro F
    obtain ⟨n, hn⟩ := hg F
    exact ⟨_, mem_range_self n, by simpa only [hn] using hf F n⟩

/-- Every Lindelöf space below the meagre covering number is Rothberger. -/
theorem rothberger_of_cardinal_lt_meagreCoveringNumber [LindelofSpace X]
    (hX : #X < meagreCoveringNumber) : Rothberger X := by
  intro U hu
  choose V hv hc using fun n ↦ (hu n).exists_enumeration
  choose f hf using fun (x : X) (n : ℕ) ↦ hc n x
  obtain ⟨g, hg⟩ := hasCommonMatch_iff.mpr hX _ le_rfl f
  refine ⟨fun n ↦ V n (g n), fun n ↦ hv n (g n),
    ⟨⟨range_nonempty _, ?_, ?_⟩, ?_⟩⟩
  · intro x
    obtain ⟨n, hn⟩ := hg x
    exact ⟨_, mem_range_self n, by simpa only [hn] using hf x n⟩
  · rintro ⟨n, hn⟩
    exact (hu n).not_univ (hn ▸ hv n (g n))
  · rintro _ ⟨n, rfl⟩
    exact (hu n).isOpen _ (hv n (g n))

/-- Every continuous image of a Rothberger space in Baire space admits a common match. -/
theorem Rothberger.exists_match (h : Rothberger X) {f : X → ℕ → ℕ} (hf : Continuous f) :
    ∃ g : ℕ → ℕ, ∀ x, ∃ n, g n = f x n := by
  let U (n k : ℕ) := {x | f x n = k}
  by_cases hc : ∃ n k, U n k = Set.univ
  · obtain ⟨n, k, hk⟩ := hc
    exact ⟨fun _ ↦ k, fun x ↦ ⟨n, (show x ∈ U n k from hk ▸ mem_univ x).symm⟩⟩
  have ho (n) : range (U n) ∈ openCovers X := by
    refine ⟨⟨range_nonempty _, fun x ↦ ⟨_, mem_range_self (f x n), rfl⟩, ?_⟩, ?_⟩
    · rintro ⟨k, hk⟩
      exact hc ⟨n, k, hk⟩
    · rintro _ ⟨k, rfl⟩
      exact (isOpen_discrete ({k} : Set ℕ)).preimage ((continuous_apply n).comp hf)
  obtain ⟨V, hv, hout⟩ := h _ ho
  choose g hg using hv
  refine ⟨g, fun x ↦ ?_⟩
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hout.covers x
  rw [← hg n] at hn
  exact ⟨n, (show f x n = g n from hn).symm⟩

/-- A real subspace of size cov(ℳ) failing Rothberger selection. -/
theorem exists_real_not_rothberger_cardinal_eq :
    ∃ S : Set ℝ, #S = meagreCoveringNumber ∧ ¬Rothberger S := by
  by_contra! h
  have hm : HasCommonMatch meagreCoveringNumber := by
    intro I hi f
    let e := isEmbedding_baireReal.homeomorphImage (range f)
    have hc : #(baireReal '' range f) ≤ meagreCoveringNumber :=
      (mk_congr e.toEquiv.symm).le.trans (mk_range_le.trans hi)
    have hr : Rothberger (baireReal '' range f) := hc.lt_or_eq.elim
      rothberger_of_cardinal_lt_meagreCoveringNumber (h _)
    obtain ⟨g, hg⟩ := hr.exists_match (continuous_subtypeVal.comp e.symm.continuous)
    refine ⟨g, fun i ↦ ?_⟩
    simpa only [Function.comp_apply, Homeomorph.symm_apply_apply] using
      hg (e ⟨f i, mem_range_self i⟩)
  exact lt_irrefl _ hm.lt_meagreCoveringNumber

/-- Real Rothberger spaces have critical cardinal cov(ℳ). -/
theorem critical_rothberger :
    criticalRealCardinal (fun S ↦ Rothberger S) = meagreCoveringNumber :=
  criticalRealCardinal_eq (fun _ h ↦ rothberger_of_cardinal_lt_meagreCoveringNumber h)
    exists_real_not_rothberger_cardinal_eq

/-- Single ω-to-ω selection has critical cardinal cov(ℳ). -/
theorem critical_sOne_omega_omega :
    criticalRealCardinal (fun S ↦ SOne (omegaCovers S) (omegaCovers S)) =
      meagreCoveringNumber := by
  apply criticalRealCardinal_eq (fun _ h ↦ sOne_omega_omega_of_cardinal_lt_meagreCoveringNumber h)
  obtain ⟨S, hS, hn⟩ := exists_real_not_rothberger_cardinal_eq
  exact ⟨S, hS, fun h ↦ hn (rothberger_of_sOne_omega_omega h)⟩

end TopologyByExample.SelectionPrinciples
