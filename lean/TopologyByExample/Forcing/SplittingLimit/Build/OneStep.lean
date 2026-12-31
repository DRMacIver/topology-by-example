/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Local

/-!
# A closed level obtained by splitting a single point

The new bit is prescribed by a set locally clopen off s. Over s both values are
allowed. This gives a closed subset of the larger cube and adds exactly one fork.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {a b K s P U W x y z d : ZFSet.{u}}

theorem common (ha : a ∈ V) (hu : U ∈ basic V a) (hw : W ∈ basic V a)
    (hx : Hits x U) (hy : Hits x W) :
    ∃ B ∈ basic V a, Hits x B ∧ ∀ y, Hits y B → Hits y U ∧ Hits y W := by
  have hf := union_mem_finSubsetsIn ha (mem_basic hu).2.1 (mem_basic hw).2.1
  exact ⟨_, hood_mem ha hf, hits_self, fun _ h ↦
    ⟨hx.of_hood (fun _ hi ↦ ZFSet.mem_union.mpr (.inl hi)) h,
      hy.of_hood (fun _ hi ↦ ZFSet.mem_union.mpr (.inr hi)) h⟩⟩

/-- Forgetting the last bit, one can shrink to a cylinder at the previous level
which decides the requested neighbourhood condition given this bit. -/
theorem previous_basic (ha : a ∈ V) (hu : U ∈ basic V (insert a a))
    (hx : Hits x U) :
    ∃ W ∈ basic V a, Hits (x ∩ a) W ∧
      ∀ y, Hits (y ∩ a) W → (a ∈ y ↔ a ∈ x) → Hits y U := by
  have h := succ_ordinal_mem ha
  have hf := finite_of_mem_finSubsetsIn h (mem_basic hu).2.1
  have hw : fst U ∩ a ∈ finSubsetsIn V a :=
    mem_finSubsetsIn_of_finite ha (hf.subset fun _ h ↦ (ZFSet.mem_inter.mp h).1)
      zfInter_subset_right
  refine ⟨_, hood_mem ha hw, hits_self, fun y hy he ↦ hx.congr (fun i hi ↦ ?_)⟩
  rcases ZFSet.mem_insert_iff.mp (basic_support h hu hi) with rfl | hia
  · exact he
  have hg := hits_hood.mp hy i (ZFSet.mem_inter.mpr ⟨hi, hia⟩)
  rwa [ZFSet.mem_inter, ZFSet.mem_inter, and_iff_left hia, and_iff_left hia] at hg

theorem projected_adh (ha : a ∈ V) (hb : b ∈ V) (hle : a ⊆ b)
    (hh : Adh V b K x) {D : ZFSet.{u}} (h : ∀ y ∈ K, y ∩ a ∈ D) : Adh V a D (x ∩ a) := by
  intro U hu hx
  have he := inter_hits (basic_support ha hu) (x := x)
  obtain ⟨y, hy, hc⟩ := hh _ (basic_mono ha hb hle hu) (he.mp hx)
  exact ⟨_, h y hy, (inter_hits (basic_support ha hu)).mpr hc⟩

/-- Both extensions of s are kept. All other points receive the bit prescribed by P. -/
def forkAt (V : Set ZFSet.{u}) [TransitiveModel V] (a K s P : ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ x ∩ a ∈ K ∧ (x ∩ a = s ∨ (a ∈ x ↔ x ∩ a ∈ P)))
    (powersetIn V (insert a a))

theorem mem_forkAt : x ∈ forkAt V a K s P ↔ x ∈ powersetIn V (insert a a) ∧
    x ∩ a ∈ K ∧ (x ∩ a = s ∨ (a ∈ x ↔ x ∩ a ∈ P)) := ZFSet.mem_sep

theorem forkAt_mem (ha : a ∈ V) (hK : K ∈ V) (hs : s ∈ V) (hp : P ∈ V) :
    forkAt V a K s P ∈ V :=
  sep_mem_of_definable (by zfdef) (powersetIn_mem (succ_ordinal_mem ha))

theorem forkAt_down (hx : x ∈ forkAt V a K s P) : x ∩ a ∈ K := (mem_forkAt.mp hx).2.1

theorem forkAt_closed (ha : a ∈ V) (hk : Closed V a K) (hp : Local V a K s P) :
    Closed V (insert a a) (forkAt V a K s P) := by
  refine ⟨ZFSet.sep_subset, fun x hx hh ↦ ?_⟩
  have hm := succ_ordinal_mem ha
  have hsub := ((mem_powersetIn hm).mp hx).1
  have hy := hk.2 _ ((mem_powersetIn ha).mpr ⟨inter_mem hsub ha, zfInter_subset_right⟩)
    (projected_adh ha hm (subset_insert_self a) hh (fun _ ↦ forkAt_down))
  refine mem_forkAt.mpr ⟨hx, hy, or_iff_not_imp_left.mpr fun hn ↦ ?_⟩
  obtain ⟨U, hu, hhx, hU⟩ := hp _ hy hn
  have hf := insert_mem_finSubsetsIn hm (ZFSet.mem_insert a a)
    (mem_basic (basic_mono ha hm (subset_insert_self a) hu)).2.1
  obtain ⟨y, hy, hh'⟩ := hh _ (hood_mem hm hf) hits_self
  have hyu : Hits (y ∩ a) U := (inter_hits (basic_support ha hu)).mpr
    (((inter_hits (basic_support ha hu)).mp hhx).of_hood
      (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hh')
  obtain ⟨hne, he⟩ := hU _ (forkAt_down hy) hyu
  exact (hits_hood.mp hh' a (ZFSet.mem_insert _ _)).symm.trans
    (((mem_forkAt.mp hy).2.2.resolve_left hne).trans he)

theorem cut_insert (hx : x ⊆ a) : insert a x ∩ a = x := by
  ext i
  rw [ZFSet.mem_inter, ZFSet.mem_insert_iff]
  exact ⟨fun ⟨h, hi⟩ ↦ h.resolve_left (fun he ↦ ZFSet.mem_irrefl _ (he ▸ hi)),
    fun hi ↦ ⟨.inr hi, hx hi⟩⟩

theorem forkAt_onto (ha : a ∈ V) (hk : Closed V a K) (s P : ZFSet.{u})
    (hx : x ∈ K) : ∃ y ∈ forkAt V a K s P, y ∩ a = x := by
  obtain ⟨hm, hs⟩ := (mem_powersetIn ha).mp (hk.1 hx)
  by_cases hp : x ∈ P
  · refine ⟨insert a x, mem_forkAt.mpr ⟨(mem_powersetIn (succ_ordinal_mem ha)).mpr
      ⟨insert_mem ha hm, fun i hi ↦ ?_⟩, ?_⟩, cut_insert hs⟩
    · exact ZFSet.mem_insert_iff.mpr ((ZFSet.mem_insert_iff.mp hi).imp_right fun h ↦ hs h)
    rw [cut_insert hs]
    exact ⟨hx, .inr (iff_of_true (ZFSet.mem_insert _ _) hp)⟩
  refine ⟨x, mem_forkAt.mpr ⟨(mem_powersetIn (succ_ordinal_mem ha)).mpr
    ⟨hm, fun _ h ↦ ZFSet.mem_insert_of_mem _ (hs h)⟩, ?_⟩, cut_self hs⟩
  rw [cut_self hs]
  exact ⟨hx, .inr (iff_of_false (fun h ↦ ZFSet.mem_irrefl _ (hs h)) hp)⟩

theorem forkAt_splits (ha : a ∈ V) (hk : Closed V a K) (hs : s ∈ K) (P : ZFSet.{u}) :
    Fork (forkAt V a K s P) a s := by
  obtain ⟨hm, hsub⟩ := (mem_powersetIn ha).mp (hk.1 hs)
  have hne : insert a s ≠ s := fun he ↦
    ZFSet.mem_irrefl a (hsub (he ▸ ZFSet.mem_insert a s))
  refine ⟨insert a s, mem_forkAt.mpr ⟨(mem_powersetIn (succ_ordinal_mem ha)).mpr
    ⟨insert_mem ha hm, fun _ hi ↦ ZFSet.mem_insert_iff.mpr
      ((ZFSet.mem_insert_iff.mp hi).imp_right fun h ↦ hsub h)⟩,
    by rwa [cut_insert hsub], .inl (cut_insert hsub)⟩, s,
    mem_forkAt.mpr ⟨(mem_powersetIn (succ_ordinal_mem ha)).mpr
      ⟨hm, fun _ h ↦ ZFSet.mem_insert_of_mem _ (hsub h)⟩,
      by rwa [cut_self hsub], .inl (cut_self hsub)⟩, cut_insert hsub, cut_self hsub, hne⟩

theorem forkAt_unique (ha : a ∈ V) (hx : x ∈ forkAt V a K s P) (hy : y ∈ forkAt V a K s P)
    (he : x ∩ a = y ∩ a) (hs : x ∩ a ≠ s) : x = y := by
  have hx' := (mem_forkAt.mp hx).2.2.resolve_left hs
  have hy' := (mem_forkAt.mp hy).2.2.resolve_left (he ▸ hs)
  rw [he] at hx'
  ext i
  by_cases hi : i = a
  · subst i
    exact hx'.trans hy'.symm
  have hb {z} (hz : z ∈ forkAt V a K s P) (h : i ∈ z) : i ∈ z ∩ a :=
    ZFSet.mem_inter.mpr ⟨h, (ZFSet.mem_insert_iff.mp
      (((mem_powersetIn (succ_ordinal_mem ha)).mp (mem_forkAt.mp hz).1).2 h)).resolve_left hi⟩
  exact ⟨fun h ↦ zfInter_subset_left (he ▸ hb hx h),
    fun h ↦ zfInter_subset_left (he.symm ▸ hb hy h)⟩

end TopologyByExample.Forcing.SplittingLimit.Build
