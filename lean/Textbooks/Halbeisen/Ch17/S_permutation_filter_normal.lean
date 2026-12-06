/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch17

/-!
# Halbeisen 17.S.permutation_filter_normal: the permutation filter is a normal filter

Halbeisen 17.S.permutation_filter_normal is an unnumbered remark in the Cohen-model example of Chapter 17. It
says that the filter `𝓕` on the group `𝒢` of automorphisms of `C_ω` induced by permutations of `ω`, generated
by the subgroups `fix_𝒢(E)` for finite sets `E`, is a normal filter. The notion is the Chapter 17 one
(`Halbeisen.IsNormalFilter`, 17.D.normal_filter), which the book models on Chapter 8; Chapter 8's extra clause
about atoms has no counterpart for a group of automorphisms of a forcing notion. The Lean statement is about the
glossary object `Halbeisen.permFilter`. The book treats the verification as evident. Here it is checked
directly from the glossary definitions: the filter contains the whole group, is closed under enlargement and
under intersection (a common finite set serves both fixing subgroups), and is closed under conjugation, since
conjugating `fix_𝒢(E)` by the automorphism `α_σ` gives the fixing subgroup of the image of `E` under `σ`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Helper: a larger finite set gives a smaller fixing subgroup. -/
private theorem permFix_mono {E E' : Finset ℕ} (h : E ⊆ E') : permFix E' ≤ permFix E := by
  intro α hα
  obtain ⟨π, hπ, hα⟩ := (mem_permFix_iff E' α).mp hα
  exact (mem_permFix_iff E α).mpr ⟨π, fun n hn => hπ n (h hn), hα⟩

/-- Helper: the automorphism `α_π` of `C_ω` is multiplicative in the sense needed for conjugation
computations: `α_{a⁻¹ b c} = α_a⁻¹ α_b α_c`. -/
private theorem permAut_triple (a b c : Equiv.Perm ℕ) :
    permAut (a⁻¹ * b * c) = (permAut a)⁻¹ * permAut b * permAut c := by
  show permHom (a⁻¹ * b * c) = permHom a⁻¹ * permHom b * permHom c
  simp only [map_mul, map_inv]

/-- Halbeisen 17.S.permutation_filter_normal. The filter `permFilter` of subgroups of the group `𝒢` of
permutation automorphisms of `C_ω` is a normal filter on `𝒢`. -/
theorem permutation_filter_isNormalFilter : IsNormalFilter permFilter := by
  refine ⟨⟨∅, le_top⟩, ?_, ?_, ?_⟩
  · rintro H K ⟨E, hE⟩ hHK
    exact ⟨E, hE.trans hHK⟩
  · rintro H K ⟨E, hE⟩ ⟨E', hE'⟩
    exact ⟨E ∪ E', le_inf ((permFix_mono Finset.subset_union_left).trans hE)
      ((permFix_mono Finset.subset_union_right).trans hE')⟩
  · rintro α H ⟨E, hE⟩
    obtain ⟨σ, hσ⟩ := MonoidHom.mem_range.mp α.2
    have hσ' : permAut σ = (α : Equiv.Perm CohenOmegaGrid) := hσ
    refine ⟨E.image σ, ?_⟩
    intro β hβ
    obtain ⟨πβ, hπβ, hβeq⟩ := (mem_permFix_iff _ β).mp hβ
    have hmem : α⁻¹ * β * α ∈ permFix E := by
      rw [mem_permFix_iff]
      refine ⟨σ⁻¹ * πβ * σ, ?_, ?_⟩
      · intro n hn
        have h1 := hπβ (σ n) (Finset.mem_image_of_mem σ hn)
        simp [Equiv.Perm.mul_apply, h1]
      · simp only [Subgroup.coe_mul, Subgroup.coe_inv]
        rw [permAut_triple, ← hσ', hβeq]
    refine Subgroup.mem_map.mpr ⟨α⁻¹ * β * α, hE hmem, ?_⟩
    show α * (α⁻¹ * β * α) * α⁻¹ = β
    group

end Halbeisen
