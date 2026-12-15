/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardStoneDoubledBases
public import TopologyByExample.Cardinals.StandardStoneLayer
public import TopologyByExample.Spaces.UniformUltrafilterDoubledCantor
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Uniform ultrafilter doubled Cantor space

Separating the two copies of the same Cantor point forces a large
basis even when the attached ultrafilter has small character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter UniformUltrafilterDoubledCantor

/-- The two Cantor layers over the uniform ultrafilter space. -/
def uniformDoubleDiagram :
    Doubled.Diagram UniformUltrafilterDoubledCantor UniformUltrafilterOmegaOne F where
  d := core
  b := base
  t := dup
  R := ∅
  small := countable_empty
  extra := by simp
  cover := by rintro (x | x | x) <;> simp
  hi := fun _ _ h ↦ core.inj h
  bi := fun _ _ h ↦ base.inj h
  ti := fun _ _ h ↦ dup.inj h
  ne := by simp
  open_d := by
    intro A ha
    have hb : base ⁻¹' (core '' A) = ∅ := by ext; simp
    refine ⟨fun _ ↦ mem_of_superset ha (subset_preimage_image _ _),
      ?_, by simp⟩
    rw [hb]
    exact isOpen_empty
  mem_d := fun _ ho ↦ ho.1
  open_b := by
    intro W hw
    refine ⟨by simp,  ?_, by simp⟩
    rwa [preimage_image_eq _ (fun _ _ h ↦ base.inj h)]
  cont_b := continuous_def.mpr fun _ ho ↦ ho.2.1
  mem_t := by
    intro U hu z hz
    obtain ⟨V, hv, hm, ht, hb, hf⟩ := hu.2.2 z hz
    exact ⟨V, hv, hm, image_subset_iff.mpr (fun _ h ↦ ht _ h),
      image_subset_iff.mpr (fun _ h ↦ hb _ h.1 h.2), hf⟩
  open_t := by
    intro A ha V hv z
    let U := core '' A ∪ dup '' V ∪ base '' (V \ {z})
    have hm : core ⁻¹' U ∈ F :=
      mem_of_superset ha fun _ h ↦ Or.inl (Or.inl (mem_image_of_mem _ h))
    have hb : base ⁻¹' U = V \ {z} := by ext; simp [U]
    refine ⟨fun _ ↦ hm,  ?_, ?_⟩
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

theorem uniformDouble_size : #UniformUltrafilterDoubledCantor = 𝔠 :=
  uniformDoubleDiagram.size (uniform_size.trans_le aleph_one_le_continuum)

theorem uniformDouble_networkWeight : networkWeight UniformUltrafilterDoubledCantor ≤ ℵ₁ := by
  rw [← uniform_size]
  exact uniformDoubleDiagram.networkWeight (uniform_size.ge.trans' aleph0_lt_aleph_one.le)

theorem uniformDouble_piCharacter :
    uniformCharacter ≤ piCharacter UniformUltrafilterDoubledCantor :=
  uniformDoubleDiagram.piCharacter (fun _ h ↦
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl (mem_cofinite.mp h).countable)

theorem uniformDouble_character :
    character UniformUltrafilterDoubledCantor ≤ uniformCharacter :=
  uniformDoubleDiagram.character (aleph0_lt_aleph_one.le.trans Layer.uniform_large)

theorem uniformDouble_weight :
    weight UniformUltrafilterDoubledCantor = max 𝔠 uniformCharacter := by
  have hc := (card_le_iff aleph0_le_continuum).mpr uniformDouble_size.le
  exact le_antisymm ((weight_le_max_card_character _).trans
    (max_le_max hc uniformDouble_character))
    (max_le uniformDoubleDiagram.continuum_le_weight (uniformDouble_piCharacter.trans
      ((piCharacter_le_piWeight _).trans (piWeight_le_weight _))))

theorem uniformDouble_pseudocharacter : pseudocharacter UniformUltrafilterDoubledCantor ≤ ℵ₀ :=
  uniformDoubleDiagram.pseudocharacter _ UniformUltrafilterOmegaOne.tail_mem_ultra
    (fun i ↦ ⟨i.2 + 1, Nat.not_succ_le_self _⟩)

assert_standard_axioms uniformDouble_weight
assert_standard_axioms uniformDouble_pseudocharacter

end TopologyByExample.Cardinals.Standard
