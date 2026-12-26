/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Inside

/-!
# Finite restrictions in a tree fusion

We adapt the directed family of forbidden sets in CccIncidence.Avoid. There
may now be an inspection at every node of a countable level and an
additional entry reserved for the very end of the construction.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S : System V}
  {θ K L h U p q a b t w : ZFSet.{u}} {Z W Y : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- A directed family of restrictions on new entries during fusion. -/
structure Limits (S : System V) (θ K L h Z : ZFSet.{u}) : Prop where
  /-- The models are isomorphic. -/
  iso : IsoPair V θ K L h
  /-- The poset is present. -/
  left : S.poset.P ∈ K
  /-- The isomorphism fixes it. -/
  fixed : apply h S.poset.P = S.poset.P
  /-- The restrictions are internal. -/
  mem : Z ∈ V
  /-- At least one restriction is available. -/
  start : ∃ z, z ∈ Z
  /-- Any two restrictions may be imposed at once. -/
  directed : ∀ z ∈ Z, ∀ y ∈ Z, ∃ x ∈ Z, z ⊆ x ∧ y ⊆ x

/-- A sufficient family of local tests for the limit, verified by restrictions. -/
structure LocalTests (S : System V) (K L h Z Y W : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- An internal index set of inspections. -/
  mem : W ∈ V
  /-- Countably many inspections per entry. -/
  count : IsCountableIn V W
  /-- At least one per entry. -/
  start : ∃ i, i ∈ W
  /-- Definability of the local test. -/
  formula : Definable3 V R
  /-- A single restriction can ensure the requested local test. -/
  protect : ∀ p ∈ side S K, ∀ x ∈ both h p, ∀ i ∈ W, ∃ z ∈ Z, ∀ b ∈ V,
    b ⊆ K ∪ L → both h p ⊆ b → Avoid (both h p) b z → R x i b
  /-- The inspections suffice to insert Y at the end. -/
  finish : ∀ z ∈ V, IsCountableIn V z → z ⊆ S.base →
    Guarded (bounds V K L Z) W R z → z ∪ Y ∈ S.poset.P

namespace Limits

variable (C : Limits S θ K L h Z)

include C

/-- The bounds used with these restrictions. -/
theorem frame : Frame S θ K L h (bounds V K L Z) := by
  have hu := union_mem C.iso.left.1 C.iso.right.1
  have hz := C.mem
  refine ⟨C.iso, C.left, C.fixed, ?_, ?_⟩
  · exact sep_mem_of_definable (by zfdef) (powersetIn_mem hu)
  obtain ⟨z, hz⟩ := C.start
  exact ZFSet.mem_sep.mpr ⟨(mem_powersetIn hu).mpr ⟨hu, fun _ ht ↦ ht⟩, z, hz,
    fun _ ht _ ↦ ht⟩

/-- Impose an additional restriction without discarding any entries. -/
theorem narrow (hp : p ∈ side S K) (ha : a ∈ bounds V K L Z) (hs : both h p ⊆ a)
    {z : ZFSet.{u}} (hz : z ∈ Z) :
    ∃ b ∈ bounds V K L Z, b ⊆ a ∧ both h p ⊆ b ∧ Avoid (both h p) b z := by
  have hu := union_mem C.iso.left.1 C.iso.right.1
  obtain ⟨hpa, z', hz', ha'⟩ := ZFSet.mem_sep.mp ha
  obtain ⟨hav, hsub⟩ := (mem_powersetIn hu).mp hpa
  obtain ⟨y, hy, hzy, hz'y⟩ := C.directed z hz z' hz'
  let b := ZFSet.sep (fun x ↦ x ∈ both h p ∨ x ∉ z) a
  have hkv := (ZFSet.mem_inter.mp hp).1
  have hv : both h p ∈ V :=
    union_mem (trans C.iso.left.1 hkv) (trans C.iso.right.1 (C.iso.image hkv))
  have hzv := trans C.mem hz
  have hb : b ∈ V := sep_mem_of_definable (by zfdef) hav
  have hb' : b ∈ bounds V K L Z := by
    refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn hu).mpr
      ⟨hb, fun _ hx ↦ hsub (ZFSet.mem_sep.mp hx).1⟩, y, hy, fun x hx hxy ↦ ?_⟩
    exact ZFSet.mem_sep.mpr ⟨ha' _ hx (fun h ↦ hxy (hz'y h)), .inr fun h ↦ hxy (hzy h)⟩
  exact ⟨b, hb', ZFSet.sep_subset, fun _ hx ↦ ZFSet.mem_sep.mpr ⟨hs hx, .inl hx⟩,
    fun _ hx hxz ↦ (ZFSet.mem_sep.mp hx).2.resolve_right (fun h ↦ h hxz)⟩

/-- Local tests supply the insertion schedule. -/
theorem insertion (H : LocalTests S K L h Z Y W R) :
    Insertion S θ K L h (bounds V K L Z) Y := by
  refine ⟨C.frame, W, R, ⟨H.mem, H.count, H.start, H.formula, ?_⟩, H.finish⟩
  intro p hp a ha hs x hx i hi
  obtain ⟨z, hz, hr⟩ := H.protect p hp x hx i hi
  obtain ⟨b, hb, hba, hpb, hv⟩ := C.narrow hp ha hs hz
  obtain ⟨hm, hk⟩ := (mem_powersetIn (union_mem C.iso.left.1 C.iso.right.1)).mp
    (ZFSet.mem_sep.mp hb).1
  exact ⟨b, hb, hba, hpb, hr b hm hk hpb hv⟩

/-- Avoiding the current restriction keeps the extended pair inside the bound. -/
theorem keep (hq : q ∈ side S K) (hs : both h p ⊆ a)
    {z : ZFSet.{u}} (hz : ∀ t ∈ K ∪ L, t ∉ z → t ∈ a) (hv : Avoid (both h p) (both h q) z) :
    both h q ⊆ a := by
  intro x hx
  by_cases h : x ∈ z
  · exact hs (hv _ hx h)
  exact hz x (C.frame.within hq hx) h

end Limits

end TopologyByExample.Forcing.TreePromises
