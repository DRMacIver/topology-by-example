/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardStoneLayer
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Compact and Lindelöf extensions of the uniform ultrafilter topology

The neighbourhoods of the additional point omit finitely many or
countably many points of the core. Both families admit a basis of
size at most ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology Filter

namespace TopologyByExample.Cardinals.Standard

section Compact

open CompactUniformUltrafilterOmegaOne

private theorem compactUniform_profile : Layer.Profile CompactUniformUltrafilterOmegaOne := by
  apply Layer.profile core_injective
  · intro A hA
    refine Or.inr ⟨mem_of_superset hA (subset_preimage_image _ _), ?_⟩
    simp
  · exact fun _ ho hn ↦ (ho.resolve_left hn.ne_empty).1
  · exact (countable_singleton infty).mono (by rintro (a | _) h <;> simp_all)
  · exact ⟨infty, by simp⟩
  · rintro (x | _) hx
    · exact (hx (mem_range_self x)).elim
    refine Layer.of_finite uniform_size core (by simp) ?_ ?_
    · intro U ho hx
      exact (ho.resolve_left (nonempty_of_mem hx).ne_empty).2 hx
    intro b hb A hA
    refine Or.inr ⟨mem_of_superset hA (fun i hi ↦ mem_insert_of_mem _
      (Or.inl (mem_image_of_mem _ hi))), fun _ ↦ hb.subset ?_⟩
    intro i hi
    exact by_contra fun hn ↦ hi (mem_insert_of_mem _ (Or.inr (mem_image_of_mem _ hn)))

theorem compactUniform_size : #CompactUniformUltrafilterOmegaOne = ℵ₁ :=
  compactUniform_profile.size

theorem compactUniform_character :
    character CompactUniformUltrafilterOmegaOne ≤ uniformCharacter :=
  compactUniform_profile.character

theorem compactUniform_piCharacter :
    uniformCharacter ≤ piCharacter CompactUniformUltrafilterOmegaOne :=
  compactUniform_profile.piCharacter

theorem compactUniform_pseudocharacter : ℵ₁ ≤ pseudocharacter CompactUniformUltrafilterOmegaOne :=
  compactUniform_profile.pseudocharacter

theorem compactUniform_tightness : ℵ₁ ≤ tightness CompactUniformUltrafilterOmegaOne :=
  compactUniform_profile.tightness

theorem compactUniform_spread : ℵ₁ ≤ spread CompactUniformUltrafilterOmegaOne :=
  compactUniform_profile.spread

assert_standard_axioms compactUniform_profile

end Compact

section Lindelof

open LindelofUniformUltrafilterOmegaOne

private theorem lindelofUniform_profile : Layer.Profile LindelofUniformUltrafilterOmegaOne := by
  apply Layer.profile core_injective
  · intro A hA
    refine Or.inr ⟨mem_of_superset hA (subset_preimage_image _ _), ?_⟩
    simp
  · exact fun _ ho hn ↦ (ho.resolve_left hn.ne_empty).1
  · exact (countable_singleton infty).mono (by rintro (a | _) h <;> simp_all)
  · exact ⟨infty, by simp⟩
  · rintro (x | _) hx
    · exact (hx (mem_range_self x)).elim
    obtain ⟨B, hb, hc, hr⟩ := CountableCover.alephOne uniform_size.le
    refine ⟨_, core, B, uniform_size, hb, by simp, hc, ?_, ?_⟩
    · intro U ho hx
      obtain ⟨b, hB, hb⟩ := hr _ ((ho.resolve_left (nonempty_of_mem hx).ne_empty).2 hx)
      exact ⟨b, hB, image_subset_iff.mpr (compl_subset_comm.mp hb)⟩
    intro b hB A hA
    refine Or.inr ⟨mem_of_superset hA (fun i hi ↦ mem_insert_of_mem _
      (Or.inl (mem_image_of_mem _ hi))), fun _ ↦ (hc b hB).mono ?_⟩
    intro i hi
    exact by_contra fun hn ↦ hi (mem_insert_of_mem _ (Or.inr (mem_image_of_mem _ hn)))

theorem lindelofUniform_size : #LindelofUniformUltrafilterOmegaOne = ℵ₁ :=
  lindelofUniform_profile.size

theorem lindelofUniform_character :
    character LindelofUniformUltrafilterOmegaOne ≤ uniformCharacter :=
  lindelofUniform_profile.character

theorem lindelofUniform_piCharacter :
    uniformCharacter ≤ piCharacter LindelofUniformUltrafilterOmegaOne :=
  lindelofUniform_profile.piCharacter

theorem lindelofUniform_pseudocharacter : ℵ₁ ≤ pseudocharacter LindelofUniformUltrafilterOmegaOne :=
  lindelofUniform_profile.pseudocharacter

theorem lindelofUniform_tightness : ℵ₁ ≤ tightness LindelofUniformUltrafilterOmegaOne :=
  lindelofUniform_profile.tightness

theorem lindelofUniform_spread : ℵ₁ ≤ spread LindelofUniformUltrafilterOmegaOne :=
  lindelofUniform_profile.spread

assert_standard_axioms lindelofUniform_profile

end Lindelof

end TopologyByExample.Cardinals.Standard
