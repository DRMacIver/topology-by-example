/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NarrowRefinement.NarrowControl

/-!
# Factoring over groups of weight at most the continuum

The chosen identity neighborhoods yield a group topology with a basis of size
at most the continuum. Pass to its Hausdorff quotient to finish the factorization.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.NarrowRefinement

open TopologicalSpace

open ArhangelskiiTkachenkoGroups2

theorem basis_of_cover {X I : Type} [TopologicalSpace X] (hI : #I ≤ 𝔠) (c : I → Set X)
    (hc : ∀ x W, W ∈ 𝓝 x → ∃ i, c i ∈ 𝓝 x ∧ c i ⊆ W) :
    ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B ≤ 𝔠 := by
  refine ⟨range (fun i ↦ interior (c i)), ?_, mk_range_le.trans hI⟩
  refine isTopologicalBasis_of_isOpen_of_nhds (forall_mem_range.mpr fun _ ↦
    isOpen_interior) (fun x W hx hw ↦ ?_)
  obtain ⟨i, hi, hs⟩ := hc x W (hw.mem_nhds hx)
  exact ⟨_, mem_range_self i, mem_interior_iff_mem_nhds.mpr hi, interior_subset.trans hs⟩

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

theorem Prepared.weight {h : IsOmegaNarrowGroup G} {A : Set (N G)}
    (ha : Prepared h A) (hc : #A ≤ 𝔠) :
    ∃ B : Set (Set G), @IsTopologicalBasis G ha.basis.topology B ∧ #B ≤ 𝔠 := by
  let c (q : A × ℕ) : Set G :=
    (fun u ↦ anchor h (small q.1.val) q.2 * u) '' (small q.1.val).val
  have hi : #(A × ℕ) ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact (mul_le_mul' hc aleph0_le_continuum).trans (mul_eq_self aleph0_le_continuum).le
  refine @basis_of_cover G _ ha.basis.topology hi c (fun x W hw ↦ ?_)
  obtain ⟨_, ⟨U, hu, rfl⟩, hs⟩ := (ha.basis.nhds_hasBasis x).mem_iff.mp hw
  obtain ⟨n, u, hm, rfl⟩ := covered h (small U) x
  let d := anchor h (small U) n
  refine ⟨(⟨U, hu⟩, n), ?_, ?_⟩
  · refine (ha.basis.nhds_hasBasis _).mem_iff.mpr
      ⟨_, mem_image_of_mem _ (ha.shrink (ha.shrink hu)), ?_⟩
    rintro _ ⟨v, hv, rfl⟩
    exact ⟨u * v, mul_small hm hv, (mul_assoc d u v).symm⟩
  · rintro _ ⟨v, hv, rfl⟩
    exact hs ⟨u⁻¹ * v, mul_small (small_subset _ (inv_small hm)) hv,
      by simp [mul_assoc]⟩

theorem reduce (hw : ∃ B : Set (Set G), IsTopologicalBasis B ∧ #B ≤ 𝔠) :
    IsFactorizableOver (fun (H : Type) [TopologicalSpace H] ↦ topWeight H ≤ 𝔠) G := by
  intro f hf
  obtain ⟨B, hb, hc⟩ := hw
  refine ⟨SeparationQuotient G, inferInstance, inferInstance, SeparationQuotient.mkMonoidHom,
    SeparationQuotient.lift f fun _ _ h ↦ (h.map hf).eq, inferInstance, inferInstance, ?_,
    SeparationQuotient.continuous_mk, SeparationQuotient.surjective_mk,
    SeparationQuotient.continuous_lift hf, fun _ ↦ rfl⟩
  let D := Set.image (SeparationQuotient.mk : G → _) '' B
  refine le_trans (b := #D) ?_ (mk_image_le.trans hc)
  exact csInf_le' ⟨D, SeparationQuotient.isOpenQuotientMap_mk.isTopologicalBasis hb, rfl⟩

/-- TBE-OP-2812. A continuous real map on an ω-narrow Hausdorff group factors
through a Hausdorff topological group of weight at most the continuum. -/
theorem op2812 : OmegaNarrowGroupFactorizableOverWeightAtMostContinuum := by
  intro G _ t h _ f hf
  have := h.1
  obtain ⟨A, hc, ha, hf'⟩ := control h hf
  obtain ⟨H, iH, tH, π, g, h₁, h₂, h₃, hπ, hs, hg, he⟩ :=
    @reduce G _ ha.basis.topology ha.basis.isTopologicalGroup (ha.weight hc) f (ha.retain hf')
  exact ⟨H, iH, tH, π, g, h₁, h₂, h₃, continuous_le_dom ha.coarser hπ, hs, hg, he⟩

end TopologyByExample.OpenProblems.Resolved.NarrowRefinement
