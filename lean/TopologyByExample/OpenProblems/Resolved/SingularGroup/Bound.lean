/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.Theorems.NumberOfOpenSets.Singular
import TopologyByExample.Theorems.DispersionFedorchukMainClosures
import TopologyByExample.Theorems.Consolidated.GeneralLayer030

/-!
# An obstruction to countably compact group topologies

Every nonempty open set in a countably compact group has finitely many
translates covering the group. The Baire property and the bound on the
size of closures in a Hausdorff space then exclude any uncountable strong
limit cardinal of countable cofinality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology Pointwise

namespace TopologyByExample.OpenProblems.Resolved.SingularGroup

open scoped Cardinal
open Solutions.TbeOp0898

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CountablyCompactSpace G]

/-- A set with nonempty interior in an infinite countably compact group
has full cardinality. -/
theorem full_size (hG : ℵ₀ ≤ #G) {U : Set G} (hU : (interior U).Nonempty) : #G ≤ #U := by
  let _ : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have : IsUniformGroup G := isUniformGroup_of_countablyCompact
  obtain ⟨x, hx⟩ := hU
  let W := (fun y : G ↦ x * y) ⁻¹' U
  have hw : W ∈ 𝓝 (1 : G) :=
    (continuous_const.mul continuous_id).continuousAt
      (by simpa using mem_interior_iff_mem_nhds.mp hx)
  obtain ⟨T, ht, h⟩ := totallyBounded_iff_subset_finite_iUnion_nhds_one.mp
    (totallyBounded_univ_of_countablyCompact (H := G)) W hw
  let f (p : T × U) := p.1.val * (x⁻¹ * p.2.val)
  have hf : Surjective f := by
    intro y
    obtain ⟨t, ht', z, hz, rfl⟩ := mem_iUnion₂.mp (h (mem_univ y))
    exact ⟨(⟨t, ht'⟩, ⟨x * z, hz⟩), by simp [f]⟩
  have he := mk_le_of_surjective hf
  rw [mk_prod, lift_id, lift_id] at he
  by_contra! h
  exact he.not_gt (mul_lt_of_lt hG ((lt_aleph0_iff_subtype_finite.mpr ht).trans_le hG) h)

/-- Uncountable strong limit cardinals of countable cofinality are not
sizes of countably compact Hausdorff groups. -/
theorem obstruction [T2Space G] (hG : ℵ₀ < #G) (hl : IsStrongLimit #G)
    (hc : (#G).ord.cof = ℵ₀) : False := by
  let I := (#G).ord.ToType
  have hi : #I = #G := mk_ord_toType _
  obtain ⟨e⟩ := Cardinal.eq.mp hi
  obtain ⟨S, hs, hm⟩ := Order.exists_cof_eq I
  have : Countable S := le_aleph0_iff_set_countable.mp
    ((hm.trans ((Ordinal.cof_toType _).trans hc)).le)
  let A (i : S) := e '' Iic i.val
  have hA (i : S) : #(A i) < #G := mk_image_le.trans_lt
    ((mk_Iic_lt i.val (by simp [I]) (hG.le.trans_eq hi.symm)).trans_eq hi)
  have hcov : ⋃ i, closure (A i) = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi', hx⟩ := hs (e.symm x)
    exact mem_iUnion.mpr ⟨⟨i, hi'⟩, subset_closure ⟨_, hx, e.apply_symm_apply _⟩⟩
  have : BaireSpace G := DispersionFedorchukMainClosures.baireSpace_of_countablyCompact_regular
  obtain ⟨i, hi'⟩ := nonempty_interior_of_iUnion_of_closed (fun _ ↦ isClosed_closure) hcov
  have hsmall := hl.isStrongPrelimit (hl.isStrongPrelimit (max_lt hG (hA i)))
  exact hsmall.not_ge ((full_size hG.le hi').trans
    (ShelahThin.closure_bound (le_max_left _ _) (le_max_right _ _)))

end TopologyByExample.OpenProblems.Resolved.SingularGroup
