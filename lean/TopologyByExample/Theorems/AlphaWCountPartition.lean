/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofPartition
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Partitioning a space with clopen supersets of finite support

Induct on the number of generators of a clopen set. Well-order the
generators and use initial segments to split the set into clopen
pieces. Finite support ensures that open unions at limit stages
remain closed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.WSpace

universe u

variable {X : Type u} [TopologicalSpace X]

private def partitioned (S : Set X) : Prop :=
  ∃ P : Set (Set X), ⋃₀ P = S ∧ P.PairwiseDisjoint id ∧
    ∀ s ∈ P, IsClopen s ∧ IsLindelof s

private theorem partition_union {I : Type*} [LinearOrder I] [WellFoundedLT I]
    (B : I → Set X) (hb : ∀ i, partitioned (B i))
    (hc : ∀ i, IsClopen (⋃ j < i, B j)) : partitioned (⋃ i, B i) := by
  choose P hp hd hs using hb
  let R (i : I) (V : Set X) := V ∩ (⋃ j < i, B j)ᶜ
  have sub {i : I} {V : Set X} (hv : V ∈ P i) : R i V ⊆ B i :=
    inter_subset_left.trans ((subset_sUnion_of_mem hv).trans (hp i).le)
  refine ⟨⋃ i, R i '' P i, ?_, ?_, ?_⟩
  · refine subset_antisymm ?_ fun x hx ↦ ?_
    · intro x hx
      obtain ⟨V, hv, hx⟩ := mem_sUnion.mp hx
      obtain ⟨i, W, hw, rfl⟩ := mem_iUnion.mp hv
      exact mem_iUnion.mpr ⟨i, sub hw hx⟩
    obtain ⟨i, hi, hm⟩ := wellFounded_lt.has_min {i | x ∈ B i} (mem_iUnion.mp hx)
    obtain ⟨V, hv, hxv⟩ := mem_sUnion.mp ((hp i).ge hi)
    refine mem_sUnion.mpr ⟨_, mem_iUnion.mpr ⟨i, V, hv, rfl⟩, hxv, fun h ↦ ?_⟩
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp h
    exact hm j hxj hj
  · intro V hv W hw hne
    obtain ⟨i, U, hu, rfl⟩ := mem_iUnion.mp hv
    obtain ⟨j, Z, hz, rfl⟩ := mem_iUnion.mp hw
    refine disjoint_left.mpr fun x hx hy ↦ ?_
    rcases lt_trichotomy i j with h | rfl | h
    · exact hy.2 (mem_iUnion₂.mpr ⟨i, h, sub hu hx⟩)
    · exact disjoint_left.mp (hd i hu hz fun he ↦ hne (congrArg (R i) he)) hx.1 hy.1
    exact hx.2 (mem_iUnion₂.mpr ⟨j, h, sub hz hy⟩)
  intro V hv
  obtain ⟨i, U, hu, rfl⟩ := mem_iUnion.mp hv
  exact ⟨(hs i U hu).1.inter (hc i).compl, (hs i U hu).2.inter_right (hc i).compl.isClosed⟩

/-- A monotone, finitely determined choice of clopen supersets which
are Lindelöf for countable inputs yields a partition into clopen
Lindelöf subspaces. -/
theorem partition_of_hulls (T : Set X → Set X) (hm : Monotone T)
    (hi : ∀ A, A ⊆ T A) (hc : ∀ A, IsClopen (T A))
    (hl : ∀ A, A.Countable → IsLindelof (T A))
    (hf : ∀ A x, x ∈ T A → ∃ F ⊆ A, F.Finite ∧ x ∈ T F) :
    ∃ P : Set (Set X), ⋃₀ P = univ ∧ P.PairwiseDisjoint id ∧
      ∀ s ∈ P, IsClopen s ∧ IsLindelof s := by
  have chain {I : Type u} [LinearOrder I] [Nonempty I] (B : I → Set X)
      (hb : Monotone B) : T (⋃ i, B i) = ⋃ i, T (B i) := by
    refine subset_antisymm (fun x hx ↦ ?_) (iUnion_subset fun i ↦ hm (subset_iUnion B i))
    obtain ⟨F, hs, hfin, hF⟩ := hf _ _ hx
    obtain ⟨i, hsub⟩ := hb.directed_le.exists_mem_subset_of_finset_subset_biUnion
      (s := hfin.toFinset) (by rwa [hfin.coe_toFinset])
    rw [hfin.coe_toFinset] at hsub
    exact mem_iUnion.mpr ⟨i, hm hsub hF⟩
  suffices h : ∀ μ : Cardinal.{u}, ∀ A : Set X, #A = μ → partitioned (T A) by
    have hp := h _ univ rfl
    rwa [univ_subset_iff.mp (hi univ)] at hp
  intro μ
  induction μ using WellFoundedLT.induction with
  | ind μ ih =>
    intro A ha
    by_cases ha' : A.Countable
    · refine ⟨{T A}, sUnion_singleton _, ?_, fun V hv ↦ ?_⟩
      · rintro _ rfl _ rfl h
        exact (h rfl).elim
      obtain rfl := mem_singleton_iff.mp hv
      exact ⟨hc A, hl A ha'⟩
    have hu : ℵ₀ < μ := by
      rw [← ha]
      exact lt_of_not_ge fun h ↦ ha' (le_aleph0_iff_set_countable.mp h)
    obtain ⟨e⟩ := Cardinal.eq.mp ((mk_ord_toType μ).trans ha.symm)
    let B (i : μ.ord.ToType) := (Subtype.val ∘ e) '' Iic i
    have hb : Monotone B := fun _ _ h ↦ image_mono (Iic_subset_Iic.mpr h)
    have he : ⋃ i, B i = A := by
      refine (iUnion_subset fun i ↦ image_subset_iff.mpr fun j _ ↦ (e j).property).antisymm
        fun y hy ↦ ?_
      let i := e.symm ⟨y, hy⟩
      exact mem_iUnion.mpr ⟨i, i, mem_Iic.mpr le_rfl, by simp [i]⟩
    have : Nonempty μ.ord.ToType := mk_ne_zero_iff.mp
      ((mk_ord_toType μ).trans_ne (aleph0_pos.trans hu).ne')
    rw [← he, chain B hb]
    refine partition_union (fun i ↦ T (B i)) (fun i ↦ ih _ ?_ _ rfl) (fun i ↦ ?_)
    · exact mk_image_le.trans_lt ((mk_Iic_lt i (by simp) (by simpa using hu.le)).trans_eq
        (mk_ord_toType _))
    change IsClopen (⋃ j ∈ Iio i, T (B j))
    rw [biUnion_eq_iUnion]
    cases isEmpty_or_nonempty (Iio i) with
    | inl h =>
      rw [iUnion_of_empty]
      exact isClopen_empty
    | inr h =>
      rw [← chain (fun j : Iio i ↦ B j.val) (fun _ _ h ↦ hb h)]
      exact hc _

end TopologyByExample.WSpace
