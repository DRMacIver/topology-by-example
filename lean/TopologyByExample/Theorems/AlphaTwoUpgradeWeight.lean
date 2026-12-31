/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoUpgradeCompact
public import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Theorems.CountableChainCondition
import Mathlib.Topology.Algebra.Group.Pointwise

/-!
# Weight bounds for weakly Lindelöf subspaces of groups

Translates of identity neighbourhoods give uniform covers. On a weakly Lindelöf
subspace countably many translates suffice at each scale. In particular small
character gives small weight on the closed separable subspaces testing α₁.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


public section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped Pointwise

namespace TopologyByExample.Alpha.CompactGroup

open Cardinals CardinalCharacteristics

universe u

variable {G : Type u} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]
  {X : Type u} [TopologicalSpace X]

omit [TopologicalSpace G] [IsTopologicalGroup G] in
private theorem inv_mul_mem {U V : Set G} (hi : V⁻¹ = V) (hs : V * V ⊆ U)
    {x y : G} (hx : x ∈ V) (hy : y ∈ V) : x⁻¹ * y ∈ U := by
  have hx' : x⁻¹ ∈ V := (show x ∈ V⁻¹ by rwa [hi])
  exact hs (mul_mem_mul hx' hy)

variable [WeaklyLindelofSpace X] {f : X → G}

/-- Countably many translates cover the image of a weakly Lindelöf space. -/
theorem countable_translates (hf : Continuous f) {U : Set G} (hu : U ∈ 𝓝 (1 : G)) :
    ∃ D : Set X, D.Countable ∧ ∀ x, ∃ y ∈ D, (f y)⁻¹ * f x ∈ U := by
  obtain ⟨V, hv, -, hi, hs⟩ := exists_closed_nhds_one_inv_eq_mul_subset hu
  let A (x : X) := {y | (f x)⁻¹ * f y ∈ interior V}
  have ho (x) : IsOpen (A x) := isOpen_interior.preimage (continuous_const.mul hf)
  have ha (x) : x ∈ A x := by
    simpa [A] using mem_interior_iff_mem_nhds.mpr hv
  obtain ⟨D, hd, hD⟩ := WeaklyLindelofSpace.elim A ho fun x ↦ ⟨x, ha x⟩
  refine ⟨D, hd, fun x ↦ ?_⟩
  obtain ⟨z, hz, hzx⟩ := hD.inter_open_nonempty (A x) (ho x) ⟨x, ha x⟩
  obtain ⟨y, hy, hzy⟩ := mem_iUnion₂.mp hzx
  have hg : (f x)⁻¹ * f z ∈ V := interior_subset hz
  have hg' : (f y)⁻¹ * f z ∈ V := interior_subset hzy
  have hzi : ((f x)⁻¹ * f z)⁻¹ ∈ V := show (f x)⁻¹ * f z ∈ V⁻¹ by rwa [hi]
  refine ⟨y, hy, ?_⟩
  simpa [mul_assoc] using hs (mul_mem_mul hg' hzi)

/-- Weakly Lindelöf subspaces have weight at most the ambient group character. -/
theorem weight_le_character (hf : IsInducing f) : weight X ≤ character G := by
  obtain ⟨B, ho, hb, hc⟩ := exists_nhds_basis_mk_eq_localCharacter (1 : G)
  choose D hd hD using fun b : B ↦ countable_translates hf.continuous
    ((ho b b.property).1.mem_nhds (ho b b.property).2)
  let I := Σ b : B, D b
  let A (p : I) := {x | (f p.2.val)⁻¹ * f x ∈ p.1.val}
  have ha : IsTopologicalBasis (range A) := by
    apply isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ ⟨p, rfl⟩
      exact (ho _ p.1.property).1.preimage (continuous_const.mul hf.continuous)
    intro x O hx hO
    have hn := hO.mem_nhds hx
    rw [hf.nhds_eq_comap] at hn
    obtain ⟨W, hw, hs⟩ := mem_comap.mp hn
    have hw' : (fun z ↦ f x * z) ⁻¹' W ∈ 𝓝 (1 : G) :=
      (continuous_const.mul continuous_id).continuousAt.preimage_mem_nhds (by simpa using hw)
    obtain ⟨V, hv, -, hi, hv'⟩ := exists_closed_nhds_one_inv_eq_mul_subset hw'
    obtain ⟨b, hbb, hsub⟩ := hb _ isOpen_interior (mem_interior_iff_mem_nhds.mpr hv)
    let i : B := ⟨b, hbb⟩
    obtain ⟨y, hy, hyx⟩ := hD i x
    refine ⟨_, mem_range_self (f := A) ⟨i, y, hy⟩, hyx, ?_⟩
    intro z hz
    have hl := inv_mul_mem hi hv' (interior_subset (hsub hyx)) (interior_subset (hsub hz))
    apply hs
    change f x * (((f y)⁻¹ * f x)⁻¹ * ((f y)⁻¹ * f z)) ∈ W at hl
    simpa [mul_assoc] using hl
  refine (weight_le_iff (aleph0_le_character G)).mpr ⟨_, ha, mk_range_le.trans ?_⟩
  change #(Σ b : B, D b) ≤ _
  rw [mk_sigma]
  have hle (b : B) : #(D b) ≤ character G :=
    (le_aleph0_iff_set_countable.mpr (hd b)).trans (aleph0_le_character G)
  apply (Cardinal.sum_le_sum _ (fun _ ↦ character G) hle).trans
  rw [Cardinal.sum_const, lift_id, lift_id, hc]
  exact (mul_le_mul' (localCharacter_le_character 1) le_rfl).trans_eq
    (mul_eq_self (aleph0_le_character G))

/-- Small character implies α₁ by restriction to closed separable subspaces. -/
theorem one_of_character (h : character G < Cardinal.lift.{u} boundingNumber) :
    Space .one G := by
  apply closed_separable_iff.mpr
  intro C _ _
  have : WeaklyLindelofSpace C :=
    WeaklyLindelofSpace.of_ccc countableChainCondition_of_separableSpace
  exact one_of_small_weight ((weight_le_character
    (f := (Subtype.val : C → G)) IsEmbedding.subtypeVal.isInducing).trans_lt h)

end TopologyByExample.Alpha.CompactGroup
