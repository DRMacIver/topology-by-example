/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalLimits
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Spaces.OmegaOne

/-!
# Small diagonals and local bases of size at most aleph one

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

open scoped Ordinal

universe u

variable {X : Type*} [TopologicalSpace X] [T1Space X]

/-- In a T₁ space with a small diagonal, every point with an open local
base indexed by a subset of ω₁ is a Gδ point. -/
theorem gdelta_of_local_base (h : SmallDiagonal X) (x : X)
    (B : Set (Set X)) (ho : ∀ U ∈ B, IsOpen U) (hx : ∀ U ∈ B, x ∈ U)
    (hb : ∀ V : Set X, IsOpen V → x ∈ V → ∃ U ∈ B, U ⊆ V)
    (i : B ↪ OmegaOne) : IsGδ ({x} : Set X) := by
  by_contra hn
  let W (a : OmegaOne) := ⋂ U ∈ i ⁻¹' Iio a, U.val
  have hex (a : OmegaOne) : ∃ y ∈ W a, y ≠ x := by
    by_contra! no
    have he : W a = {x} := Subset.antisymm (fun y hy ↦ no y hy)
      (singleton_subset_iff.mpr (mem_iInter₂.mpr fun U _ ↦ hx _ U.property))
    rw [← he] at hn
    exact hn (.biInter_of_isOpen ((OmegaOne.countable_Iio a).preimage i.injective)
      fun U _ ↦ ho _ U.property)
  choose f hf hne using hex
  have ht : Tendsto f cocountable (𝓝 x) := by
    refine (nhds_basis_opens x).tendsto_right_iff.mpr ?_
    rintro V ⟨hxv, hv⟩
    obtain ⟨U, hu, huv⟩ := hb V hv hxv
    refine mem_cocountable.mpr ((OmegaOne.countable_Iic (i ⟨U, hu⟩)).mono fun a ha ↦ ?_)
    change a ≤ i ⟨U, hu⟩
    exact le_of_not_gt fun hlt ↦ ha (huv (mem_iInter₂.mp (hf a) ⟨U, hu⟩ hlt))
  have fibers : ∀ y ∈ range f, (f ⁻¹' {y}).Countable := by
    rintro _ ⟨a, rfl⟩
    have hc := mem_cocountable.mp (ht (isClosed_singleton.isOpen_compl.mem_nhds
      (show x ∈ ({f a} : Set X)ᶜ from (hne a).symm)))
    simpa using hc
  refine not_countable (α := OmegaOne) (countable_univ_iff.mp
    (((h.countable_range_of_tendsto ht).biUnion fibers).mono ?_))
  exact fun a _ ↦ mem_iUnion₂.mpr ⟨f a, mem_range_self a, rfl⟩

/-- In a T₁ space with a small diagonal, every point with a local base of at most
ℵ₁ open sets is a Gδ point. -/
theorem gdelta_of_card (h : SmallDiagonal X) (x : X)
    (B : Set (Set X)) (ho : ∀ U ∈ B, IsOpen U) (hx : ∀ U ∈ B, x ∈ U)
    (hb : ∀ V : Set X, IsOpen V → x ∈ V → ∃ U ∈ B, U ⊆ V)
    (hc : #B ≤ ℵ₁) : IsGδ ({x} : Set X) := by
  have he : #OmegaOne = ℵ₁ := by
    change #(ω₁ : Ordinal.{0}).ToType = ℵ₁
    rw [mk_toType, Ordinal.card_omega]
  obtain ⟨i⟩ : Nonempty (B ↪ OmegaOne) := lift_mk_le'.mp (by
    rw [he, lift_uzero, lift_aleph, Ordinal.lift_one]
    exact hc)
  exact gdelta_of_local_base h x B ho hx hb i

/-- A basis of size at most ℵ₁ supplies the required local bases. -/
theorem gdelta_of_weight (h : SmallDiagonal X) {B : Set (Set X)}
    (hb : IsTopologicalBasis B) (hc : #B ≤ ℵ₁) (x : X) : IsGδ ({x} : Set X) := by
  refine gdelta_of_card h x {U ∈ B | x ∈ U} (fun _ hu ↦ hb.isOpen hu.1)
    (fun _ hu ↦ hu.2) ?_ ((mk_le_mk_of_subset (sep_subset B fun U ↦ x ∈ U)).trans hc)
  intro V hv hx
  obtain ⟨U, hu, hxu, huv⟩ := hb.exists_subset_of_mem_open hx hv
  exact ⟨U, ⟨hu, hxu⟩, huv⟩

/-- Under CH the weight bound by the continuum suffices. -/
theorem gdelta_of_ch {Y : Type u} [TopologicalSpace Y] [T1Space Y] [WeightAtMostContinuum Y]
    (ch : continuum.{0} = ℵ₁) (h : SmallDiagonal Y) (x : Y) :
    IsGδ ({x} : Set Y) := by
  have hch := congrArg Cardinal.lift.{u} ch
  rw [lift_continuum, lift_aleph, Ordinal.lift_one] at hch
  obtain ⟨B, hb, hc⟩ := WeightAtMostContinuum.out (X := Y)
  exact gdelta_of_weight h hb (hc.trans_eq hch) x

end TopologyByExample.Independence
