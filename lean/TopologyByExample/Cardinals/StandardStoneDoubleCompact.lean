/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardStoneDoubledBases
public import TopologyByExample.Cardinals.StandardStoneHyper
public import TopologyByExample.Spaces.CompactUltrafilterSpaces
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Compact ultrafilter doubled Cantor space

Separating the two copies of the same Cantor point forces a large
basis even when the attached ultrafilter has small character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter CompactUltrafilterDoubledCantor

private theorem extraBase : Doubled.HasBase CompactUltrafilterDoubledCantor infty ℵ₀ := by
  let V := fun s : Finset ℕ ↦ insert infty (nat '' (s : Set ℕ)ᶜ)
  refine ⟨range V, ?_, ?_, mk_range_le.trans mk_le_aleph0⟩
  · rintro _ ⟨s, rfl⟩
    refine ⟨⟨fun _ ↦ mem_of_superset (hyperfilter_le_cofinite s.finite_toSet.compl_mem_cofinite)
      (fun i hi ↦ mem_insert_of_mem _ (mem_image_of_mem _ hi)),
      fun _ ↦ s.finite_toSet.subset ?_, ?_, ?_⟩, mem_insert _ _⟩
    · intro i hi
      exact by_contra fun hn ↦ hi (mem_insert_of_mem _ (mem_image_of_mem _ hn))
    · have he : base ⁻¹' V s = ∅ := by ext; simp [V]
      rw [he]
      exact isOpen_empty
    · simp [V]
  intro U ho hx
  have hf := ho.2.1 hx
  refine ⟨_, mem_range_self hf.toFinset, insert_subset hx (image_subset_iff.mpr ?_)⟩
  intro i hi
  exact by_contra fun hn ↦ hi (hf.mem_toFinset.mpr hn)

/-- The two Cantor layers over the natural numbers with a free ultrafilter. -/
def compactDoubleDiagram : Doubled.Diagram CompactUltrafilterDoubledCantor ℕ (hyperfilter ℕ) where
  d := nat
  b := base
  t := dup
  R := {infty}
  small := countable_singleton _
  extra := by simpa using extraBase
  cover := by rintro (_ | x | x | x) <;> simp
  hi := fun _ _ h ↦ nat.inj h
  bi := fun _ _ h ↦ base.inj h
  ti := fun _ _ h ↦ dup.inj h
  ne := by simp
  open_d := by
    intro A ha
    have hb : base ⁻¹' (nat '' A) = ∅ := by ext; simp
    refine ⟨fun _ ↦ mem_of_superset ha (subset_preimage_image _ _), by simp,
      ?_, by simp⟩
    rw [hb]
    exact isOpen_empty
  mem_d := fun _ ho ↦ ho.1
  open_b := by
    intro W hw
    refine ⟨by simp, by simp, ?_, by simp⟩
    rwa [preimage_image_eq _ (fun _ _ h ↦ base.inj h)]
  cont_b := continuous_def.mpr fun _ ho ↦ ho.2.2.1
  mem_t := by
    intro U hu z hz
    obtain ⟨V, hv, hm, ht, hb, hf⟩ := hu.2.2.2 z hz
    exact ⟨V, hv, hm, image_subset_iff.mpr (fun _ h ↦ ht _ h),
      image_subset_iff.mpr (fun _ h ↦ hb _ h.1 h.2), hf⟩
  open_t := by
    intro A ha V hv z
    let U := nat '' A ∪ dup '' V ∪ base '' (V \ {z})
    have hm : nat ⁻¹' U ∈ (hyperfilter ℕ) :=
      mem_of_superset ha fun _ h ↦ Or.inl (Or.inl (mem_image_of_mem _ h))
    have hb : base ⁻¹' U = V \ {z} := by ext; simp [U]
    refine ⟨fun _ ↦ hm, by simp, ?_, ?_⟩
    · change IsOpen (base ⁻¹' U)
      rw [hb]
      exact hv.sdiff isClosed_singleton
    intro y hy
    have hyV : y ∈ V := by simpa using hy
    by_cases he : y = z
    · subst y
      exact ⟨V, hv, hyV, fun _ h ↦ Or.inl (Or.inr (mem_image_of_mem _ h)),
        fun _ h hn ↦ Or.inr (mem_image_of_mem _ ⟨h, hn⟩), hm⟩
    exact ⟨V \ {z}, hv.sdiff isClosed_singleton, ⟨hyV, he⟩,
      fun _ h ↦ Or.inl (Or.inr (mem_image_of_mem _ h.1)),
      fun _ h _ ↦ Or.inr (mem_image_of_mem _ h), hm⟩

theorem compactDouble_size : #CompactUltrafilterDoubledCantor = 𝔠 :=
  compactDoubleDiagram.size (mk_nat.trans_le aleph0_le_continuum)

theorem compactDouble_networkWeight : networkWeight CompactUltrafilterDoubledCantor ≤ ℵ₀ := by
  rw [← mk_nat]
  exact compactDoubleDiagram.networkWeight (mk_nat.ge.trans' le_rfl)

theorem compactDouble_piCharacter :
    hyperCharacter ≤ piCharacter CompactUltrafilterDoubledCantor :=
  compactDoubleDiagram.piCharacter hyperfilter_le_cofinite

theorem compactDouble_character :
    character CompactUltrafilterDoubledCantor ≤ hyperCharacter :=
  compactDoubleDiagram.character aleph0_le_hyperCharacter

theorem compactDouble_weight :
    weight CompactUltrafilterDoubledCantor = 𝔠 := by
  have hc := (card_le_iff aleph0_le_continuum).mpr compactDouble_size.le
  exact le_antisymm ((weight_le_max_card_character _).trans
    (max_le hc (compactDouble_character.trans hyperCharacter_le_continuum)))
    compactDoubleDiagram.continuum_le_weight

theorem compactDouble_pseudocharacter : pseudocharacter CompactUltrafilterDoubledCantor ≤ ℵ₀ :=
  compactDoubleDiagram.pseudocharacter (fun i ↦ ({i}ᶜ : Set ℕ))
    (fun i ↦ hyperfilter_le_cofinite (finite_singleton i).compl_mem_cofinite)
    (fun i ↦ ⟨i, fun h ↦ h rfl⟩)

assert_standard_axioms compactDouble_weight
assert_standard_axioms compactDouble_pseudocharacter

end TopologyByExample.Cardinals.Standard
