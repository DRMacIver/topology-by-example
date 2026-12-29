/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.SelfTree.Branches
import TopologyByExample.Forcing.SelfTree.Small

/-!
# Tests for a new level of the tree

Close a countable family of dense sets under pulling back along the projection,
pulling back along prefix replacement and projecting the part above a given node.
A branch meeting all these tests serves as a node of the next limit level.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SelfTree

open TransitiveModel SouslinPair


variable {M : Set ZFSet.{u}} [TransitiveModel M] {α β γ δ P Q D S X Y A : ZFSet.{u}}
  {x y t z s r q p a b v w : ZFSet.{u}}
variable {𝒟 E : ZFSet.{u}}

/-- Density in the order by extension. -/
@[expose] def DenseIn (P D : ZFSet.{u}) : Prop := D ⊆ P ∧ ∀ p ∈ P, ∃ q ∈ D, p ⊆ q

/-- The test obtained by projecting. -/
@[expose] def Pull (M : Set ZFSet.{u}) [TransitiveModel M] (D _p y : ZFSet.{u}) : Prop :=
  ∃ x ∈ D, Reads M x y

/-- The test obtained by replacing the prefix by `p`. -/
@[expose] def Swap (P D p y : ZFSet.{u}) : Prop :=
  dom p ⊆ dom y ∧ ∃ z ∈ P, z = patch p y ∧ ∃ x ∈ D, x ⊆ z

/-- The test obtained by projecting extensions of `p` that meet `D`. -/
@[expose] def Push (M : Set ZFSet.{u}) [TransitiveModel M] (P D p x : ZFSet.{u}) : Prop :=
  ∀ a ∈ P, Reads M a p → (a ⊆ x ∨ x ⊆ a) → ∃ r ∈ P, p ⊆ r ∧ Reads M x r ∧ ∃ t ∈ D, t ⊆ r

/-- The countable dense family and its closure properties. -/
structure Tests (M : Set ZFSet.{u}) [TransitiveModel M] (P 𝒟 : ZFSet.{u}) : Prop where
  /-- The family is in the model. -/
  mem : 𝒟 ∈ M
  /-- The family is countable. -/
  small : IsCountableIn M 𝒟
  /-- There is at least one test. -/
  nonempty : ∃ D, D ∈ 𝒟
  /-- All tests are dense. -/
  dense : ∀ D ∈ 𝒟, DenseIn P D
  /-- The test can be met after projecting. -/
  pull : ∀ D ∈ 𝒟, ∀ p ∈ P, ∃ E ∈ 𝒟, ∀ y ∈ E, Pull M D p y
  /-- The test can be met after patching. -/
  swap : ∀ D ∈ 𝒟, ∀ p ∈ P, ∃ E ∈ 𝒟, ∀ y ∈ E, Swap P D p y
  /-- The test can be met along a lift. -/
  push : ∀ D ∈ 𝒟, ∀ p ∈ P, ∃ E ∈ 𝒟, ∀ y ∈ E, Push M P D p y

namespace Lower

variable (H : Lower M δ P)
include H

private theorem exists_pull (hD : DenseIn P D) (p) (hq : q ∈ P) :
    ∃ y ∈ P, q ⊆ y ∧ Pull M D p y := by
  obtain ⟨r, hr, hqr, a, ha, hπ⟩ := H.even hq
  obtain ⟨x, hx, hs⟩ := hD.2 a ha
  obtain ⟨y, hy, hry, he⟩ := H.pi.lift a ha r hr hπ x (hD.1 hx) hs
  exact ⟨y, hy, hqr.trans hry, x, hx, he⟩

private theorem exists_swap (hD : DenseIn P D) (hp : p ∈ P) (hq : q ∈ P) :
    ∃ y ∈ P, q ⊆ y ∧ Swap P D p y := by
  obtain ⟨v, hv, -, hs, hqv⟩ := H.reach hq (H.height hp)
  obtain ⟨z, hz, hqz⟩ := hD.2 _ (H.replace p hp v hv hs)
  have hzP := hD.1 hz
  have hpz := (H.bin hp).dom_subset (H.bin hzP) ((subset_patch p v).trans hqz)
  have hcut : restrictBin v (dom p) ∈ P := by
    rcases (H.lim.1.mem (H.height hp)).mem_trichotomous (H.lim.1.mem (H.height hv)) with
      h | h | h
    · exact H.normal.2.2.1 _ hv _ h
    · rwa [h, restrictBin_eq_self (H.bin hv)]
    exact (ZFSet.mem_irrefl _ (hs h)).elim
  have hr : Bin (dom p) (restrictBin v (dom p)) := restrictBin_isFunc hs (H.bin hv)
  have hy := H.replace _ hcut z hzP (by rw [hr.dom_eq]; exact hpz)
  obtain ⟨hvz, he⟩ := restore (H.bin hp) (H.bin hv) (H.bin hzP) hs hqz
  exact ⟨_, hy, hqv.trans hvz, hs.trans ((H.bin hv).dom_subset (H.bin hy) hvz),
    z, hzP, he.symm, z, hz, subset_rfl⟩

private theorem exists_push (hD : DenseIn P D) (hp : p ∈ P) (hq : q ∈ P) :
    ∃ x ∈ P, q ⊆ x ∧ Push M P D p x := by
  by_cases h : ∃ a ∈ P, Reads M a p ∧ (a ⊆ q ∨ q ⊆ a)
  swap
  · exact ⟨q, hq, subset_rfl, fun a ha he hs ↦ (h ⟨a, ha, he, hs⟩).elim⟩
  obtain ⟨a, ha, hap, hs⟩ := h
  obtain ⟨b, hb, hqb, hab⟩ : ∃ b ∈ P, q ⊆ b ∧ a ⊆ b := hs.elim
    (fun h ↦ ⟨q, hq, subset_rfl, h⟩) (fun h ↦ ⟨a, ha, h, subset_rfl⟩)
  obtain ⟨s, hs, hps, hbs⟩ := H.pi.lift a ha p hp hap b hb hab
  obtain ⟨t, ht, hst⟩ := hD.2 s hs
  obtain ⟨r, hr, htr, x, hx, hxr⟩ := H.even (hD.1 ht)
  exact ⟨x, hx, hqb.trans (hbs.mono hxr (hst.trans htr)), fun _ _ _ _ ↦
    ⟨r, hr, hps.trans (hst.trans htr), hxr, t, ht, htr⟩⟩

/-- Close a given dense set under the three operations. -/
theorem exists_tests (hD : D ∈ M) (hd : DenseIn P D) : ∃ 𝒟, Tests M P 𝒟 ∧ D ∈ 𝒟 := by
  let X := ZFSet.sep (DenseIn P) (powersetIn M P)
  have hP := H.mem
  have hX : X ∈ M := sep_mem_of_definable (by unfold DenseIn; zfdef) (powersetIn_mem hP)
  have hDX : D ∈ X := ZFSet.mem_sep.mpr ⟨(mem_powersetIn hP).mpr ⟨hD, hd.1⟩, hd⟩
  have hh := definable_reads (M := M)
  have hp := definable_patch (M := M)
  have h₁ : Definable3 M (Pull M) := by unfold Pull; zfdef [hh]
  have h₂ : Definable3 M (Swap P) := by unfold Swap; zfdef [hp]
  have h₃ : Definable3 M (Push M P) := by unfold Push; zfdef [hh]
  let wrap (L : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (D p E : ZFSet.{u}) :=
    ∀ y ∈ E, L D p y
  have hw {L} (h : Definable3 M L) : Definable3 M (wrap L) := by unfold wrap; zfdef [h]
  obtain ⟨𝒟, h𝒟, hsub, hc, hD𝒟, hR, hF, hG⟩ :=
    exists_small hX hP H.small (hw h₁) (hw h₂) (hw h₃) hDX
  have aux {L} (h : Definable3 M L) (ha : ClosedFor X P 𝒟 (wrap L))
      (he : ∀ D, DenseIn P D → ∀ p ∈ P, ∀ q ∈ P, ∃ y ∈ P, q ⊆ y ∧ L D p y) :
      ∀ D ∈ 𝒟, ∀ p ∈ P, ∃ E ∈ 𝒟, ∀ y ∈ E, L D p y := by
    intro B hB p hp
    have hBM := trans h𝒟 hB
    have hpM := trans hP hp
    have hE := sep_mem_of_definable (P := L B p) (by zfdef [h]) hP
    apply ha B hB p hp
    refine ⟨_, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hP).mpr ⟨hE, ZFSet.sep_subset⟩,
      ZFSet.sep_subset, ?_⟩, fun _ hy ↦ (ZFSet.mem_sep.mp hy).2⟩
    intro q hq
    obtain ⟨t, ht, hqt, ht'⟩ := he B (ZFSet.mem_sep.mp (hsub hB)).2 p hp q hq
    exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, ht'⟩, hqt⟩
  exact ⟨𝒟, ⟨h𝒟, hc, ⟨D, hD𝒟⟩, fun _ h ↦ (ZFSet.mem_sep.mp (hsub h)).2,
    aux h₁ hR (fun _ hd p _ _ hq ↦ H.exists_pull hd p hq),
    aux h₂ hF (fun _ hd _ hp _ hq ↦ H.exists_swap hd hp hq),
    aux h₃ hG (fun _ hd _ hp _ hq ↦ H.exists_push hd hp hq)⟩, hD𝒟⟩

end Lower

end TopologyByExample.Forcing.SelfTree
