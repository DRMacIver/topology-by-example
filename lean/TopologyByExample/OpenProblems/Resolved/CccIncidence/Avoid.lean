/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Fusion

/-!
# Fusion with forbidden sets

The finite restrictions in the method of Eisworth, Nyikos and Shelah
can be described by sets of entries to avoid. A restriction applies only
to future additions. Directedness lets the construction retain all earlier
restrictions.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S : System V} {θ K L h Z p q a b t z : ZFSet.{u}}

/-- The new entries of the second set miss the forbidden set. -/
def Avoid (p q z : ZFSet.{u}) : Prop := ∀ t ∈ q, t ∈ z → t ∈ p

/-- A directed family of restrictions which can protect each test and still meet dense sets. -/
structure Restrictions (S : System V) (θ K L h Z : ZFSet.{u}) : Prop where
  /-- The pair of submodels. -/
  iso : IsoPair V θ K L h
  /-- The forcing belongs to the first submodel. -/
  left : S.poset.P ∈ K
  /-- The isomorphism fixes the forcing. -/
  fixed : apply h S.poset.P = S.poset.P
  /-- An internal set of restrictions. -/
  mem : Z ∈ V
  /-- At least one restriction is available. -/
  nonempty : ∃ z, z ∈ Z
  /-- Any two restrictions may be imposed at the same time. -/
  directed : ∀ z ∈ Z, ∀ z' ∈ Z, ∃ y ∈ Z, z ⊆ y ∧ z' ⊆ y
  /-- Each individual test can be secured by some restriction. -/
  protect : ∀ p ∈ side S K, ∀ t ∈ both h p, ∃ z ∈ Z, ∀ b ∈ V,
    both h p ⊆ b → Avoid (both h p) b z → S.test t b
  /-- The next dense set can be reached under any of the restrictions. -/
  dense : ∀ p ∈ side S K, ∀ z ∈ Z, ∀ D ∈ K, D ⊆ S.poset.P → S.poset.IsDense D →
    ∃ q ∈ side S K, p ⊆ q ∧ Avoid (both h p) (both h q) z ∧ q ∈ D

/-- A bound contains all entries outside some forbidden set in the two models. -/
def bounds (V : Set ZFSet.{u}) [TransitiveModel V] (K L Z : ZFSet.{u}) :=
  ZFSet.sep (fun a ↦ ∃ z ∈ Z, ∀ t ∈ K ∪ L, t ∉ z → t ∈ a) (powersetIn V (K ∪ L))

namespace Restrictions

variable (R : Restrictions S θ K L h Z)

include R

/-- Definability of the set of bounds. -/
theorem bounds_mem : bounds V K L Z ∈ V := by
  have hu := union_mem R.iso.left.1 R.iso.right.1
  have hz := R.mem
  exact sep_mem_of_definable (by zfdef) (powersetIn_mem hu)

/-- The family of restrictions gives the bounds used in fusion. -/
theorem toBounds : Bounds S θ K L h (bounds V K L Z) := by
  have hu := union_mem R.iso.left.1 R.iso.right.1
  refine ⟨R.iso, R.left, R.fixed, R.bounds_mem, ?_, ?_, ?_⟩
  · obtain ⟨z, hz⟩ := R.nonempty
    exact ZFSet.mem_sep.mpr ⟨(mem_powersetIn hu).mpr ⟨hu, fun _ ht ↦ ht⟩,
      z, hz, fun _ ht _ ↦ ht⟩
  · intro p hp a ha hs t ht
    obtain ⟨z, hz, ht'⟩ := R.protect p hp t ht
    obtain ⟨hpa, z', hz', ha'⟩ := ZFSet.mem_sep.mp ha
    obtain ⟨hav, hsub⟩ := (mem_powersetIn hu).mp hpa
    obtain ⟨y, hy, hzy, hz'y⟩ := R.directed z hz z' hz'
    let b := ZFSet.sep (fun x ↦ x ∈ both h p ∨ x ∉ z) a
    have hkv := (ZFSet.mem_inter.mp hp).1
    have hv : both h p ∈ V :=
      union_mem (trans R.iso.left.1 hkv) (trans R.iso.right.1 (R.iso.image hkv))
    have hzv := trans R.mem hz
    have hb : b ∈ V := sep_mem_of_definable (by zfdef) hav
    have hb' : b ∈ bounds V K L Z := by
      refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn hu).mpr ⟨hb,
        fun _ hx ↦ hsub (ZFSet.mem_sep.mp hx).1⟩, y, hy, fun x hx hxy ↦ ?_⟩
      exact ZFSet.mem_sep.mpr ⟨ha' _ hx (fun h ↦ hxy (hz'y h)), .inr fun h ↦ hxy (hzy h)⟩
    have hsb : both h p ⊆ b := fun _ hx ↦ ZFSet.mem_sep.mpr ⟨hs hx, .inl hx⟩
    exact ⟨b, hb', ZFSet.sep_subset, hsb, ht' b hb hsb fun _ hx hxz ↦
      (ZFSet.mem_sep.mp hx).2.resolve_right (fun h ↦ h hxz)⟩
  · intro p hp b hb hs D hd hsub hden
    obtain ⟨-, z, hz, hb'⟩ := ZFSet.mem_sep.mp hb
    obtain ⟨q, hq, he, hav, hqd⟩ := R.dense p hp z hz D hd hsub hden
    refine ⟨q, hq, he, fun x hx ↦ ?_, hqd⟩
    by_cases h : x ∈ z
    · exact hs (hav _ hx h)
    have hk := (ZFSet.mem_inter.mp hq).1
    have hc := (S.mem_conds.mp (ZFSet.mem_inter.mp hq).2).2.2.1
    apply hb' x _ h
    exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hx).imp
      (fun h ↦ R.iso.model₁.countable_subset hk hc h)
      (fun h ↦ R.iso.model₂.countable_subset (R.iso.image hk) (R.iso.countable_image hk hc) h))

end Restrictions

end TopologyByExample.Forcing.ENS
