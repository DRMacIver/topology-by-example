/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitUT.Traces
import all TopologyByExample.Forcing.TightnessModels.UniformisingTowerIn

/-!
# Interpreting the labelled tower principle

The countable families of tests in the model become sequences of sets of
natural numbers. For the label bits choose the test for each bit, and for
intervals simply enumerate the family, adjoining the empty set if needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.OrbitUT

open Set Filter TransitiveModel OrdinalCombinatorics

private abbrev V := (Set.univ : Set ZFSet.{0})

variable {A : OmegaOne → Set ℕ} {x : OmegaOne ↪ (ℕ → Bool)} {D : Set OmegaOne}
  {X F L : ZFSet.{0}}

private def Tested (A : OmegaOne → Set ℕ) (x : OmegaOne ↪ (ℕ → Bool)) (D : Set OmegaOne)
    (H W : ℕ → Set ℕ) : Prop :=
  ∀ γ ∈ D, ∀ δ ∈ D, γ < δ → (∀ ξ ∈ D, γ < ξ → ¬ξ < δ) →
    (∀ n, ∀ᶠ m in atTop, m ∈ A δ \ A γ → (m ∈ H n ↔ x γ n = true)) ∧
    ∀ a b, γ ≤ a → a < b → b ≤ δ → ∃ k, SelectsInterval A γ δ a b (W k)

private theorem decode (hx : Labels X x) (hf : ∀ H ∈ F, H ⊆ ZFSet.omega)
    (hc : IsCountableIn V L) (hl : ∀ W ∈ L, W ⊆ ZFSet.omega)
    (ht : Tests V (codeOmegaOneTower A) X (codeSpaceClub D) F L) :
    ∃ H W, Tested A x D H W := by
  choose H hH hh using fun n ↦ ht.1 _ (zfNat_mem_omega n)
  rw [isCountableIn_univ_iff, card_le_aleph0_iff_countable] at hc
  obtain ⟨W, hw⟩ := ((hc.image decodeSetNat).insert ∅).exists_eq_range (insert_nonempty _ _)
  refine ⟨fun n ↦ decodeSetNat (H n), W, fun γ hγ δ hδ hlt hn ↦ ?_⟩
  have hg := gap_iff.mpr (show γ ∈ D ∧ δ ∈ D ∧ γ < δ ∧ _ from ⟨hγ, hδ, hlt, hn⟩)
  constructor
  · intro n
    refine reads_iff.mp ?_
    rw [codeSetNat_decodeSetNat (hf _ (hH n)), ← hx.bit]
    exact hh n _ _ hg
  · intro a b ha hab hb
    obtain ⟨w, h, hs⟩ := ht.2 _ _ hg _ (spaceOmegaOneIso a).property _ (spaceOmegaOneIso b).property
      (indexCode_subset.mpr ha) (spaceOmegaOneIso_mem_iff.mpr hab) (indexCode_subset.mpr hb)
    obtain ⟨k, hk⟩ := hw.le (mem_insert_of_mem _ (mem_image_of_mem decodeSetNat h))
    refine ⟨k, selects_iff.mp ?_⟩
    rwa [hk, codeSetNat_decodeSetNat (hl _ h)]

private noncomputable def family (H : ℕ → Set ℕ) := ZFSet.range fun n ↦ codeSetNat (H n)

private theorem family_countable (H : ℕ → Set ℕ) : IsCountableIn V (family H) := by
  rw [isCountableIn_univ_iff, card_le_aleph0_iff_countable]
  exact (countable_range fun n ↦ codeSetNat (H n)).mono fun _ hx ↦ ZFSet.mem_range.mp hx

private theorem family_subset (H : ℕ → Set ℕ) : ∀ x ∈ family H, x ⊆ ZFSet.omega := by
  intro x hx
  obtain ⟨n, rfl⟩ := ZFSet.mem_range.mp hx
  exact codeSetNat_subset_omega (H n)

private theorem encode {H W : ℕ → Set ℕ} (hx : Labels X x) (ht : Tested A x D H W) :
    Tests V (codeOmegaOneTower A) X (codeSpaceClub D) (family H) (family W) := by
  constructor
  · intro n hn
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨_, ZFSet.mem_range.mpr ⟨n, rfl⟩, fun γ δ hg ↦ ?_⟩
    obtain ⟨γ, rfl⟩ := exists_spaceOmegaOneIso_eq (codeSpaceClub_subset_aleph1In _ hg.1)
    obtain ⟨δ, rfl⟩ := exists_spaceOmegaOneIso_eq (codeSpaceClub_subset_aleph1In _ hg.2.1)
    obtain ⟨hγ, hδ, hlt, h⟩ := gap_iff.mp hg
    rw [hx.bit, reads_iff]
    exact (ht γ hγ δ hδ hlt h).1 n
  · intro γ δ hg a ha b hb h₁ h₂ h₃
    obtain ⟨γ, rfl⟩ := exists_spaceOmegaOneIso_eq (codeSpaceClub_subset_aleph1In _ hg.1)
    obtain ⟨δ, rfl⟩ := exists_spaceOmegaOneIso_eq (codeSpaceClub_subset_aleph1In _ hg.2.1)
    obtain ⟨a, rfl⟩ := exists_spaceOmegaOneIso_eq ha
    obtain ⟨b, rfl⟩ := exists_spaceOmegaOneIso_eq hb
    obtain ⟨hγ, hδ, hlt, h⟩ := gap_iff.mp hg
    obtain ⟨k, hk⟩ := (ht γ hγ δ hδ hlt h).2 a b (indexCode_subset.mp h₁)
      (spaceOmegaOneIso_mem_iff.mp h₂) (indexCode_subset.mp h₃)
    exact ⟨_, ZFSet.mem_range.mpr ⟨k, rfl⟩, selects_iff.mpr hk⟩

/-- In the universe of all sets the internal principle has its usual meaning. -/
theorem labelledIn_univ_iff :
    LabelledIn (Set.univ : Set ZFSet.{0}) ↔ ExistsLabelledTower := by
  constructor
  · rintro ⟨A, -, hA, X, -, hi, hq, hs⟩
    obtain ⟨A, rfl⟩ := exists_tower hA
    obtain ⟨x, hx⟩ := decode_labels hi
    refine ⟨A, isIncOmega1TowerIn_codeOmegaOneTower_iff.mp hA, x, (hx.qset hi).mp hq, fun C hc ↦ ?_⟩
    obtain ⟨D, -, hd, hz, hdc, F, -, -, hf, L, -, hl, hl', ht⟩ :=
      hs _ (mem_univ _) (isClubIn_univ_codeSpaceClub_iff.mpr hc)
    obtain ⟨D, rfl⟩ := exists_club hd.1
    exact ⟨D, isClubIn_univ_codeSpaceClub_iff.mp hd, zero_mem.mp hz, subclub.mp hdc,
      decode hx hf hl hl' ht⟩
  · rintro ⟨A, hA, x, hq, hs⟩
    obtain ⟨X, hi, hx⟩ := encode_labels x
    refine ⟨_, mem_univ _, isIncOmega1TowerIn_codeOmegaOneTower_iff.mpr hA, X, mem_univ _, hi,
      (hx.qset hi).mpr hq, fun C _ hc ↦ ?_⟩
    obtain ⟨C, rfl⟩ := exists_club hc.1
    obtain ⟨D, hd, hz, hdc, H, W, ht⟩ := hs C (isClubIn_univ_codeSpaceClub_iff.mp hc)
    exact ⟨_, mem_univ _, isClubIn_univ_codeSpaceClub_iff.mpr hd, zero_mem.mpr hz, subclub.mpr hdc,
      _, mem_univ _, family_countable H, family_subset H,
      _, mem_univ _, family_countable W, family_subset W, encode hx ht⟩

end TopologyByExample.Forcing.OrbitUT
