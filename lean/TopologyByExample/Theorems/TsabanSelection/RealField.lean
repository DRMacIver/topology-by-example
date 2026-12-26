/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.FieldPowers
public import TopologyByExample.Theorems.TsabanSelection.RealPowers
public import Mathlib.SetTheory.Cardinal.Subfield

/-!
# A Hurewicz real subfield of size 𝔟

Place a bounding scale with finite supports inside a stable Cantor set, then generate a
subfield. Every finite power remains Hurewicz. Every compact subset remains countable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal Topology

namespace TopologyByExample.ScaleSets

open SelectionPrinciples CardinalCharacteristics RealFieldTerms

/-- A subfield of the real line of size 𝔟 with Hurewicz finite powers, no nonempty
perfect subset and only countable compact subsets. -/
theorem exists_real_hurewicz_subfield :
    ∃ K : Subfield ℝ, #K = boundingNumber ∧
      (∀ n : ℕ, Hurewicz (Fin n → (K : Set ℝ))) ∧ ¬SigmaCompactSpace (K : Set ℝ) ∧
      (∀ P : Set ℝ, Perfect P → P ⊆ K → P = ∅) ∧
      (∀ P : Set ℝ, IsCompact P → P ⊆ K → P.Countable) := by
  obtain ⟨e, he, hc⟩ := exists_stable_embedding
  obtain ⟨f, hf, hi, hu, hp⟩ := exists_scale_hurewicz_finite_powers
  let A := withFiniteSupport f
  let H := e '' A
  have hcard : #H = boundingNumber := (mk_image_eq he.injective).trans
    (cardinal_withFiniteSupport f hf hi)
  have hH (P : Set ℝ) (hP : IsCompact P) (hs : P ⊆ H) : P.Countable := by
    have hr := hs.trans (image_subset_range _ _)
    have hpre := he.isInducing.isCompact_preimage' hP hr
    have hsub : e ⁻¹' P ⊆ A := by
      intro x hx
      obtain ⟨y, hy, hyx⟩ := hs hx
      exact he.injective hyx ▸ hy
    have hcount := (countable_compact_scale f hf hi hu hpre hsub).image e
    rwa [image_preimage_eq_of_subset hr] at hcount
  have hh (k : ℕ) : Hurewicz (Fin k → H) := by
    let E : A ≃ₜ H := he.homeomorphImage A
    let p := Homeomorph.piCongrRight (fun _ : Fin k ↦ E)
    exact hurewicz_of_countable_images (I := Unit) (X := fun _ ↦ Fin k → A)
      (fun _ ↦ p) (fun _ ↦ p.continuous)
      (fun y ↦ ⟨(), p.symm y, p.apply_symm_apply y⟩) (fun _ ↦ hp k)
  have huy : ℵ₀ < #H := aleph0_lt_boundingNumber.trans_eq hcard.symm
  have : Infinite H := aleph0_le_mk_iff.mp huy.le
  let K := Subfield.closure H
  have hk : #K = boundingNumber := (Subfield.cardinalMk_closure H).trans hcard
  have hcompact (P : Set ℝ) (hP : IsCompact P) (hs : P ⊆ K) : P.Countable :=
    hc.countable_compact (isCompact_range he.continuous) (image_subset_range e A) hH hP hs
  exact ⟨K, hk, hurewicz_powers_closure H hh,
    not_sigmaCompact_of_countable_compact (aleph0_lt_boundingNumber.trans_eq hk.symm) hcompact,
    fun _ ↦ no_perfect_of_countable_compact hcompact, hcompact⟩

/-- The additive group of this field gives the corresponding subgroup example. -/
theorem exists_real_hurewicz_subgroup :
    ∃ G : AddSubgroup ℝ, #G = boundingNumber ∧
      (∀ n : ℕ, Hurewicz (Fin n → (G : Set ℝ))) ∧ ¬SigmaCompactSpace (G : Set ℝ) ∧
      ∀ P : Set ℝ, Perfect P → P ⊆ G → P = ∅ := by
  obtain ⟨K, hk, hp, hn, h, _⟩ := exists_real_hurewicz_subfield
  exact ⟨K.toAddSubgroup, hk, hp, hn, h⟩

end TopologyByExample.ScaleSets
