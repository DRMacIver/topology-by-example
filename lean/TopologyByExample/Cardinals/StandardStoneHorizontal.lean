/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardStoneLayer
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Limits of horizontal layers in the uniform ultrafilter topology

Both extensions have the same weight and character. Where only one
layer receives its own limit, another layer remains closed discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter

section SigmaCompact

open SigmaCompactUniformUltrafilterOmegaOne

private theorem sigmaUniform_profile : Layer.Profile SigmaCompactUniformUltrafilterOmegaOne := by
  apply Layer.profile core_injective
  · intro A hA
    refine Or.inr ⟨mem_of_superset hA (subset_preimage_image _ _), ?_⟩
    simp
  · exact fun _ ho hn ↦ (ho.resolve_left hn.ne_empty).1
  · exact (countable_range tip).mono (by rintro (a | n) h <;> simp_all)
  · exact ⟨tip 0, by simp⟩
  · rintro (x | n) hx
    · exact (hx (mem_range_self x)).elim
    refine Layer.of_finite mk_omegaOne (fun a ↦ core (a, n)) (by simp) ?_ ?_
    · intro U ho hx
      exact (ho.resolve_left (nonempty_of_mem hx).ne_empty).2 n hx
    intro b hb A hA
    refine Or.inr ⟨mem_of_superset hA (fun i hi ↦ mem_insert_of_mem _
      (Or.inl (mem_image_of_mem _ hi))), ?_⟩
    intro m hm
    obtain rfl : m = n := by simpa using hm
    refine hb.subset fun i hi ↦ ?_
    exact by_contra fun hn ↦ hi (mem_insert_of_mem _ (Or.inr (mem_image_of_mem _ hn)))

theorem sigmaUniform_size : #SigmaCompactUniformUltrafilterOmegaOne = ℵ₁ :=
  sigmaUniform_profile.size

theorem sigmaUniform_character :
    character SigmaCompactUniformUltrafilterOmegaOne ≤ uniformCharacter :=
  sigmaUniform_profile.character

theorem sigmaUniform_piCharacter :
    uniformCharacter ≤ piCharacter SigmaCompactUniformUltrafilterOmegaOne :=
  sigmaUniform_profile.piCharacter

theorem sigmaUniform_pseudocharacter :
    ℵ₁ ≤ pseudocharacter SigmaCompactUniformUltrafilterOmegaOne :=
  sigmaUniform_profile.pseudocharacter

theorem sigmaUniform_tightness : ℵ₁ ≤ tightness SigmaCompactUniformUltrafilterOmegaOne :=
  sigmaUniform_profile.tightness

theorem sigmaUniform_spread : ℵ₁ ≤ spread SigmaCompactUniformUltrafilterOmegaOne :=
  sigmaUniform_profile.spread

assert_standard_axioms sigmaUniform_profile

end SigmaCompact

section NonHomogeneous

open NonHomogeneousUniformUltrafilterOmegaOne

private theorem nonHomogeneousUniform_profile :
    Layer.Profile NonHomogeneousUniformUltrafilterOmegaOne := by
  apply Layer.profile core_injective
  · intro A hA
    refine Or.inr ⟨mem_of_superset hA (subset_preimage_image _ _), ?_⟩
    simp
  · exact fun _ ho hn ↦ (ho.resolve_left hn.ne_empty).1
  · exact (countable_singleton infty).mono (by rintro (a | _) h <;> simp_all)
  · exact ⟨infty, by simp⟩
  · rintro (x | _) hx
    · exact (hx (mem_range_self x)).elim
    refine Layer.of_finite mk_omegaOne (fun a ↦ core (a, 0)) (by simp) ?_ ?_
    · intro U ho hx
      exact (ho.resolve_left (nonempty_of_mem hx).ne_empty).2 hx
    intro b hb A hA
    refine Or.inr ⟨mem_of_superset hA (fun i hi ↦ mem_insert_of_mem _
      (Or.inl (mem_image_of_mem _ hi))), fun _ ↦ hb.subset ?_⟩
    intro i hi
    exact by_contra fun hn ↦ hi (mem_insert_of_mem _ (Or.inr (mem_image_of_mem _ hn)))

theorem nonHomogeneousUniform_size : #NonHomogeneousUniformUltrafilterOmegaOne = ℵ₁ :=
  nonHomogeneousUniform_profile.size

theorem nonHomogeneousUniform_character :
    character NonHomogeneousUniformUltrafilterOmegaOne ≤ uniformCharacter :=
  nonHomogeneousUniform_profile.character

theorem nonHomogeneousUniform_piCharacter :
    uniformCharacter ≤ piCharacter NonHomogeneousUniformUltrafilterOmegaOne :=
  nonHomogeneousUniform_profile.piCharacter

theorem nonHomogeneousUniform_pseudocharacter :
    ℵ₁ ≤ pseudocharacter NonHomogeneousUniformUltrafilterOmegaOne :=
  nonHomogeneousUniform_profile.pseudocharacter

theorem nonHomogeneousUniform_tightness : ℵ₁ ≤ tightness NonHomogeneousUniformUltrafilterOmegaOne :=
  nonHomogeneousUniform_profile.tightness

theorem nonHomogeneousUniform_spread : ℵ₁ ≤ spread NonHomogeneousUniformUltrafilterOmegaOne :=
  nonHomogeneousUniform_profile.spread

theorem nonHomogeneousUniform_extent : ℵ₁ ≤ extent NonHomogeneousUniformUltrafilterOmegaOne := by
  let g : OmegaOne → NonHomogeneousUniformUltrafilterOmegaOne := fun a ↦ core (a, 1)
  have hi : Function.Injective g := fun _ _ h ↦ congrArg Prod.fst (core_injective h)
  have hm : core ⁻¹' (range g)ᶜ ∈ F := by
    refine mem_of_superset (UniformUltrafilterOmegaOne.tail_mem_ultra 2) ?_
    intro x hx
    rintro ⟨a, ha⟩
    have h : (a, 1) = x := core_injective ha
    subst x
    exact Nat.not_succ_le_self 1 hx
  have hop (S : Set NonHomogeneousUniformUltrafilterOmegaOne) (hs : (range g)ᶜ ⊆ S) :
      IsOpen S := by
    refine Or.inr ⟨mem_of_superset hm (preimage_mono hs), fun _ ↦ finite_empty.subset ?_⟩
    intro i hi
    apply (hi (hs ?_)).elim
    rintro ⟨a, he⟩
    exact Nat.one_ne_zero (congrArg Prod.snd (core_injective he))
  rw [← mk_omegaOne, ← mk_range_eq _ hi]
  apply mk_le_extent (isOpen_compl_iff.mp (hop _ Subset.rfl))
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨_, hop _ (subset_insert x _), Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨mem_insert _ _, hx⟩)⟩
  rintro y ⟨hy, h⟩
  exact hy.resolve_right (fun hn ↦ hn h)

assert_standard_axioms nonHomogeneousUniform_profile
assert_standard_axioms nonHomogeneousUniform_extent

end NonHomogeneous

end TopologyByExample.Cardinals.Standard
