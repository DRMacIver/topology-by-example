/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaAnalyticProfile
import all TopologyByExample.Theorems.AlphaCountableTests
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Countable bases on all countable subspaces

For Fréchet–Urysohn spaces with analytic data on each countable support,
α₂ is equivalent to second countability of all countable subspaces. The
ambient space may have arbitrarily large character.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace MeasureTheory TallIdeal

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- Restrict convergence tests to a subspace. -/
theorem CountablyTested.subtype {D : Set X} {x : D} (h : CountablyTested x.val D) :
    CountablyTested x univ := by
  obtain ⟨E, he⟩ := h
  refine ⟨fun n ↦ Subtype.val ⁻¹' E n, fun A _ ↦ ?_⟩
  have hs : Subtype.val '' A ⊆ D := by
    rintro _ ⟨a, -, rfl⟩
    exact a.property
  rw [← converges_image_iff IsEmbedding.subtypeVal rfl, he _ hs]
  exact forall_congr' fun n ↦ by
    rw [← image_inter_preimage, finite_image_iff Subtype.val_injective.injOn]

/-- Countable subspaces suffice to test any of the five properties. -/
theorem space_iff_countable_subspaces {k : Kind} :
    Space k X ↔ ∀ D : Set X, D.Countable → Space k D := by
  refine ⟨fun _ _ _ ↦ of_embedding IsEmbedding.subtypeVal, fun h ↦ ⟨fun x ↦ ?_⟩⟩
  obtain ⟨D, hc, hs, he⟩ := countable_reflection (countable_singleton x)
  let y : D := ⟨x, hs rfl⟩
  exact (he D Subset.rfl y y.property k).mp ((h D hc).out y)

/-- Countable character on countable subspaces suffices without any
regularity assumption. -/
theorem one_of_countable_bases
    (h : ∀ D : Set X, D.Countable → FirstCountableTopology D) : Space .one X := by
  apply space_iff_countable_subspaces.mpr
  intro D hd
  have := h D hd
  exact firstCountable

/-- With analytic data on the supports and Fréchet selection, the
converse already follows from α₂. -/
theorem Space.secondCountable_of_analytic [FrechetUrysohnSpace X] (h : Space .two X)
    (ha : ∀ (x : X) (f : ℕ → X), Injective f →
      AnalyticSet (codes (convergingFamily x f)) ∨ AnalyticSet (codes (avoidingFamily x f)))
    (D : Set X) (hc : D.Countable) : SecondCountableTopology D := by
  have : Countable D := hc.to_subtype
  rcases D.finite_or_infinite with hd | hd
  · have : Finite D := hd.to_subtype
    infer_instance
  have : Infinite D := hd.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ D) := nonempty_equiv_of_countable
  let f : ℕ → X := fun n ↦ e n
  have hf : Injective f := Subtype.val_injective.comp e.injective
  have ht (x : D) : CountablyTested x.val D :=
    (((show Selects .two x.val from h.out x.val).on _).countablyTested_of_analytic
      (ha x.val f hf)).mono fun y hy ↦
        ⟨e.symm ⟨y, hy⟩, congrArg Subtype.val (e.apply_symm_apply _)⟩
  have : FirstCountableTopology D := ⟨fun x ↦
    countable_first_iff_countablyTested.mpr (ht x).subtype⟩
  infer_instance

/-- The two tiers on arbitrary Fréchet–Urysohn spaces with analytic
descriptions of convergence or avoidance on each countable support. -/
theorem analytic_supports [FrechetUrysohnSpace X]
    (ha : ∀ (x : X) (f : ℕ → X), Injective f →
      AnalyticSet (codes (convergingFamily x f)) ∨ AnalyticSet (codes (avoidingFamily x f))) :
    List.TFAE [Space .one X, Space .half X, Space .two X, StrictlyFrechetUrysohn X,
      ∀ D : Set X, D.Countable → SecondCountableTopology D] ∧
    List.TFAE [Space .three X, Space .four X, StronglyFrechetUrysohn X, Ramsey X] := by
  constructor
  · tfae_have 1 → 2 := one_half
    tfae_have 2 → 3 := half_two
    tfae_have 3 ↔ 4 := ⟨fun _ ↦ StrictlyFrechetUrysohn.of_alphaTwo,
      StrictlyFrechetUrysohn.alphaTwo⟩
    tfae_have 3 → 5 := fun h ↦ h.secondCountable_of_analytic ha
    tfae_have 5 → 1 := fun h ↦ one_of_countable_bases fun D hd ↦ by
      have := h D hd
      infer_instance
    tfae_finish
  tfae_have 1 → 2 := three_four
  tfae_have 2 → 3 := fun _ ↦ StronglyFrechetUrysohn.of_alphaFour
  tfae_have 3 → 4 := fun h ↦ ramsey_of_analytic_sequences h fun x f hf ↦
    analytic_sequences_or_compl (ha x f hf)
  tfae_have 4 → 1 := Ramsey.three
  tfae_finish

end TopologyByExample.Alpha
