/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SmallSubsets.Markers
public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# Avoiding sets by a small family of translations

If a small family F witnesses left largeness, try to cover a given
point after first translating by an element of B. A choice avoiding
A guarantees that the resulting cover uses only the complement of
A in the large set. The new translating family lies in B⁻¹F.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.SmallSubsets

open Cardinal hiding univ


open UltrametricLength

open QagtPartQ2

variable {G : Type} [Group G] [Infinite G] {A : Set G}

/-- The inverse image of the set under inversion. -/
def rev (A : Set G) : Set G := {x | x⁻¹ ∈ A}

theorem left_of_avoid (h : Avoid A) {L : Set G} (hl : IsLeftKappaLarge #G L) :
    IsLeftKappaLarge #G (L \ A) := by
  obtain ⟨F,hf,he⟩ := hl
  obtain ⟨B,hb,ha⟩ := h F hf
  let r (p : B × F) := p.1.val⁻¹ * p.2.val
  refine ⟨range r,mk_range_le.trans_lt ?_,eq_univ_of_forall fun x ↦ ?_⟩
  · rw [mk_prod,lift_id,lift_id]
    exact mul_lt_of_lt (aleph0_le_mk G) hb hf
  obtain ⟨b,hb',hh⟩ := ha x
  obtain ⟨f,hf',y,hy,hy'⟩ := mem_iUnion₂.mp (he.symm.subset (mem_univ (b * x)))
  have hxy : f⁻¹ * b * x = y := by rw [mul_assoc,← hy',inv_mul_cancel_left]
  refine mem_iUnion₂.mpr ⟨r (⟨b,hb'⟩,⟨f,hf'⟩),mem_range_self _,y,
    ⟨hy,hxy ▸ hh f hf'⟩,?_⟩
  change b⁻¹ * f * y = x
  dsimp only at hy'
  rw [mul_assoc,hy',inv_mul_cancel_left]

theorem small_of_avoid (h : Avoid A) (hr : Avoid (rev A)) : IsKappaSmall #G A := by
  refine ⟨fun _ ↦ left_of_avoid h,fun L hl ↦ ?_⟩
  have hs : IsLeftKappaLarge #G (rev L) := by
    obtain ⟨F,hf,he⟩ := hl
    refine ⟨Inv.inv '' F,mk_image_le.trans_lt hf,eq_univ_of_forall fun x ↦ ?_⟩
    obtain ⟨f,hf',y,hy,hy'⟩ := mem_iUnion₂.mp (he.symm.subset (mem_univ x⁻¹))
    refine mem_iUnion₂.mpr ⟨_,mem_image_of_mem _ hf',y⁻¹,show (y⁻¹)⁻¹ ∈ L by simpa,?_⟩
    change f⁻¹ * y⁻¹ = x
    change y * f = x⁻¹ at hy'
    rw [← mul_inv_rev,hy',inv_inv]
  obtain ⟨F,hf,he⟩ := left_of_avoid hr hs
  refine ⟨Inv.inv '' F,mk_image_le.trans_lt hf,eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨f,hf',y,hy,hy'⟩ := mem_iUnion₂.mp (he.symm.subset (mem_univ x⁻¹))
  refine mem_iUnion₂.mpr ⟨_,mem_image_of_mem _ hf',y⁻¹,⟨hy.1,hy.2⟩,?_⟩
  change y⁻¹ * f⁻¹ = x
  change f * y = x⁻¹ at hy'
  rw [← mul_inv_rev,hy',inv_inv]

theorem avoid_singletons (hc : #G = ℵ₀) (hs : A.Subsingleton) : Avoid A := by
  intro F hf
  have hF := lt_aleph0_iff_set_finite.mp (hf.trans_eq hc)
  obtain ⟨b,hb⟩ := hF.infinite_compl.nonempty
  refine ⟨insert b F,(lt_aleph0_iff_set_finite.mpr (hF.insert b)).trans_eq hc.symm,
    fun x ↦ ?_⟩
  by_contra! hn
  choose! f hmem hA using hn
  have hi : InjOn f (insert b F) := by
    intro y hy z hz he
    have h := hs (hA y hy) (hA z hz)
    rw [he] at h
    exact mul_left_cancel (mul_right_cancel h)
  have hle := ncard_le_ncard (show f '' insert b F ⊆ F from by
    rintro _ ⟨y,hy,rfl⟩
    exact hmem y hy) hF
  rw [hi.ncard_image,ncard_insert_of_notMem hb hF] at hle
  exact Nat.not_succ_le_self _ hle

/-- Every infinite group has a countable partition into sets small on both sides. -/
theorem op3960 : ProtasovSlobodianiukPartitionCountablyManySmallSubsets := by
  intro G _ _
  obtain ⟨A,hA⟩ : ∃ A : G → ℕ, ∀ n, IsKappaSmall #G {x | A x = n} := by
    rcases (aleph0_le_mk G).eq_or_lt with h | h
    · have : Countable G := mk_le_aleph0_iff.mp h.ge
      obtain ⟨c,hc⟩ := exists_injective_nat G
      refine ⟨c,fun n ↦ small_of_avoid (avoid_singletons h.symm ?_) (avoid_singletons h.symm ?_)⟩
      · exact fun _ hx _ hy ↦ hc ((show _ = n from hx).trans (show _ = n from hy).symm)
      exact fun _ hx _ hy ↦ inv_injective
        (hc ((show _ = n from hx).trans (show _ = n from hy).symm))
    obtain ⟨T⟩ := test_exists G
    refine ⟨fun x ↦ max (T.d x) (T.d x⁻¹),fun n ↦ small_of_avoid (T.avoid h n) ?_⟩
    have he : rev (T.level n) = T.level n := by ext; simp [rev,Test.level,max_comm]
    change Avoid (rev (T.level n))
    rw [he]
    exact T.avoid h n
  refine ⟨fun n ↦ {x | A x = n},fun m n h ↦ disjoint_left.mpr ?_,?_,hA⟩
  · exact fun _ hm hn ↦ h ((show _ = m from hm).symm.trans (show _ = n from hn))
  exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨A x,rfl⟩

end TopologyByExample.OpenProblems.Resolved.SmallSubsets
