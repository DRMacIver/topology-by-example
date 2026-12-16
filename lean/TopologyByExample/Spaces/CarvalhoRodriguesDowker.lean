/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.InductiveDimension.Classes
public import TopologyByExample.Theorems.DowkerAlephTwo.Space
public import TopologyByExample.Theorems.PSpaces

/-!
# The Carvalho–Rodrigues Dowker P-space of cardinality `ℵ₂`

This module exposes the canonical space carrier `CarvalhoRodriguesDowkerPSpace` built in
`TopologyByExample.Theorems.DowkerAlephTwo`, together with its verified topological properties:

* `normalSpace`: normal (`T₄`);
* `not_countablyMetacompactSpace`: not countably metacompact (hence not countably paracompact);
* `pSpace`: a P-space (every `G_δ` set is open);
* `zeroDimensionalSpace`: zero-dimensional (has a basis of clopen sets);
* `card_eq_aleph_two`: cardinality exactly `ℵ₂` (and hence at most `2 ^ 𝔠`).

## References

* R. R. Carvalho and V. de O. Rodrigues, *A Dowker P-space of cardinality ℵ₂ in ZFC*,
  arXiv:2612.09821v1 (2026), preprint.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section

open Set Cardinal Topology TopologicalSpace
open TopologyByExample.DowkerAlephTwo

namespace TopologyByExample.Spaces.CarvalhoRodriguesDowker

/-- The Carvalho–Rodrigues Dowker P-space of cardinality `ℵ₂` in ZFC. -/
abbrev CarvalhoRodriguesDowkerPSpace : Type := TopologyByExample.DowkerAlephTwo.core

instance : Nonempty CarvalhoRodriguesDowkerPSpace := by
  obtain ⟨θ⟩ := (inferInstance : Nonempty Omega2)
  obtain ⟨p, hp, _⟩ := big_core θ
  exact ⟨⟨p, hp⟩⟩

instance : Nontrivial CarvalhoRodriguesDowkerPSpace := by
  obtain ⟨θ⟩ := (inferInstance : Nonempty Omega2)
  obtain ⟨p, hp, _⟩ := big_core θ
  obtain ⟨q, hq, hpq⟩ := big_core p.o
  refine ⟨⟨p, hp⟩, ⟨q, hq⟩, fun h ↦ ?_⟩
  have ho : p.o = q.o := congrArg (fun x : CarvalhoRodriguesDowkerPSpace ↦ x.val.o) h
  exact hpq.ne ho

/-- `CarvalhoRodriguesDowkerPSpace` is normal. -/
theorem normalSpace : NormalSpace CarvalhoRodriguesDowkerPSpace :=
  normalSpace_core

/-- `CarvalhoRodriguesDowkerPSpace` is not countably metacompact. -/
theorem not_countablyMetacompactSpace :
    ¬ CountablyMetacompactSpace CarvalhoRodriguesDowkerPSpace :=
  not_countablyMetacompactSpace_core

/-- The ambient walk space `Pt` is a P-space. -/
theorem pSpace_pt : PSpace Pt := by
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨T, hTo, hTc, rfl⟩ := hs
  rw [isOpen_iff]
  intro p hp hE
  have hex : ∀ U : T, ∃ γ < p.o, ∀ ξ, γ < ξ → ξ < p.o → (⟨ξ, p.z + rho2 ξ p.o⟩ : Pt) ∈ U.val :=
    fun U ↦ (isOpen_iff.mp (hTo U.val U.property)) p (hp U.val U.property) hE
  choose γ hγlt hγ using hex
  have : Countable T := hTc.to_subtype
  obtain ⟨γ₀, hγ₀lt, hγ₀⟩ :=
    exists_bound_of_mem_E hE (countable_range γ) (by rintro _ ⟨U, rfl⟩; exact hγlt U)
  refine ⟨γ₀, hγ₀lt, fun ξ h1 h2 ↦ mem_sInter.mpr fun U hUT ↦ ?_⟩
  exact hγ ⟨U, hUT⟩ ξ ((hγ₀ (γ ⟨U, hUT⟩) ⟨⟨U, hUT⟩, rfl⟩).trans h1) h2

/-- `CarvalhoRodriguesDowkerPSpace` is a P-space. -/
theorem pSpace : PSpace CarvalhoRodriguesDowkerPSpace := by
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨T, hTo, hTc, rfl⟩ := hs
  have hU' : ∀ U : T, ∃ V : Set Pt, IsOpen V ∧ Subtype.val ⁻¹' V = U.val :=
    fun U ↦ isOpen_induced_iff.mp (hTo U.val U.property)
  choose V hVo hV using hU'
  have : Countable T := hTc.to_subtype
  have hGδ : IsGδ (⋂₀ Set.range V) :=
    ⟨Set.range V, by rintro _ ⟨U, rfl⟩; exact hVo U, countable_range V, rfl⟩
  have hOpen : IsOpen (⋂₀ Set.range V) := pSpace_pt.isOpen_of_isGδ _ hGδ
  have heq : ⋂₀ T = Subtype.val ⁻¹' (⋂₀ Set.range V) := by
    ext x
    simp only [mem_sInter, mem_preimage, mem_range, forall_exists_index, forall_apply_eq_imp_iff]
    constructor
    · intro hx U
      rw [← mem_preimage, hV U]
      exact hx U.val U.property
    · intro hx U hUT
      have h := hx ⟨U, hUT⟩
      rwa [← mem_preimage, hV ⟨U, hUT⟩] at h
  rw [heq]
  exact hOpen.preimage continuous_subtypeVal

/-- The ambient walk space `Pt` is zero-dimensional. -/
theorem zeroDimensionalSpace_pt : ZeroDimensionalSpace Pt := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_
  intro p U hp hUo
  by_cases hE : p.o ∈ E
  · obtain ⟨γ, hγ, hG⟩ := (isOpen_iff.mp hUo) p hp hE
    refine ⟨G p.o p.z γ, ⟨isClosed_G p.o p.z hγ, isOpen_G p.o p.z hγ⟩, mem_G_self _ _ _, ?_⟩
    rintro q (rfl | ⟨h1, h2, h3⟩)
    · exact hp
    · rw [show q = ⟨q.o, p.z + rho2 q.o p.o⟩ from Pt.ext rfl h3]
      exact hG q.o h1 h2
  · refine ⟨{p}, ⟨isClosed_singleton_pt p, isOpen_singleton_of_not_mem hE⟩, mem_singleton p,
      singleton_subset_iff.mpr hp⟩

/-- `CarvalhoRodriguesDowkerPSpace` is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace CarvalhoRodriguesDowkerPSpace := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  have hB := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp zeroDimensionalSpace_pt
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_
  intro x W hx hWo
  obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.mp hWo
  obtain ⟨U, hUcl, hxU, hUV⟩ := hB.exists_subset_of_mem_open hx hVo
  exact ⟨Subtype.val ⁻¹' U, hUcl.preimage continuous_subtypeVal, hxU, preimage_mono hUV⟩

/-- `CarvalhoRodriguesDowkerPSpace` has cardinality `ℵ₂`. -/
theorem card_eq_aleph_two : #CarvalhoRodriguesDowkerPSpace = ℵ_ 2 := by
  apply le_antisymm mk_core_le
  have hcof : IsCofinal (Set.range (fun x : CarvalhoRodriguesDowkerPSpace ↦ x.val.o)) := by
    intro θ
    obtain ⟨p, hp, hθp⟩ := big_core θ
    exact ⟨p.o, ⟨⟨p, hp⟩, rfl⟩, hθp.le⟩
  have h1 : Order.cof Omega2 ≤ #(Set.range (fun x : CarvalhoRodriguesDowkerPSpace ↦ x.val.o)) :=
    Order.cof_le hcof
  have h2 : #(Set.range (fun x : CarvalhoRodriguesDowkerPSpace ↦ x.val.o)) ≤
      #CarvalhoRodriguesDowkerPSpace := mk_range_le
  have h3 : (ℵ_ 2 : Cardinal.{0}) = Order.cof Omega2 := by
    rw [cof_omega2, Cardinal.succ_aleph, one_add_one_eq_two]
  exact h3.le.trans (h1.trans h2)

/-- `CarvalhoRodriguesDowkerPSpace` has cardinality at most `2 ^ 𝔠`. -/
theorem card_le_two_pow_continuum : #CarvalhoRodriguesDowkerPSpace ≤ 2 ^ Cardinal.continuum := by
  rw [card_eq_aleph_two]
  have h1 : (ℵ_ 1 : Cardinal.{0}) ≤ Cardinal.continuum := by
    rw [← Cardinal.succ_aleph0]
    exact Order.succ_le_of_lt Cardinal.aleph0_lt_continuum
  have h2 : (ℵ_ 2 : Cardinal.{0}) = Order.succ (ℵ_ 1 : Cardinal.{0}) := by
    rw [Cardinal.succ_aleph, one_add_one_eq_two]
  rw [h2]
  exact Order.succ_le_of_lt (h1.trans_lt (Cardinal.cantor Cardinal.continuum))

end TopologyByExample.Spaces.CarvalhoRodriguesDowker
