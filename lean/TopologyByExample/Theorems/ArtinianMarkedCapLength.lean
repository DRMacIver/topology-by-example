/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianAttachmentMarks
import TopologyByExample.Theorems.ArtinianMarkedInfinite

/-!
# Distinguishing new chains by the sizes of closures

When chains are added below closed points, the closure of an
original isolated point is unchanged. There are only finitely many
of those sizes, so a suitable common length makes the first points
of the chains recognisable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.ChainAttachment

open MarkedFibres.InfiniteBase

universe u

variable {X ι : Type u} [TopologicalSpace X] {a : ι → X} {n : ℕ}

private theorem card_old (m : Fin (n + 1)) (x : X) :
    Nat.card {y : ChainAttachment a m // old x ⤳ y} =
      Nat.card {y : X // x ⤳ y} := by
  let f : {y : X // x ⤳ y} → {y : ChainAttachment a m // old x ⤳ y} :=
    fun y ↦ ⟨old y.val, old_spec.mpr y.property⟩
  have hf : Bijective f := by
    refine ⟨fun _ _ he ↦ Subtype.ext (old.inj (congrArg Subtype.val he)), ?_⟩
    rintro ⟨y | ⟨i, j⟩, hy⟩
    · exact ⟨⟨y, old_spec.mp hy⟩, rfl⟩
    exact (no_spec _ _ _ hy).elim
  exact (Nat.card_congr (Equiv.ofBijective f hf)).symm

private theorem card_first (m : Fin (n + 1)) (i : ι) (hi : IsClosed ({a i} : Set X)) :
    Nat.card {y : ChainAttachment a m // arm i 0 ⤳ y} = n + 2 := by
  let f : Option (Fin (n + 1)) →
      {y : ChainAttachment a m // arm i 0 ⤳ y}
    | none => ⟨old (a i), below i (Fin.zero_le _)⟩
    | some j => ⟨arm i j, arm_spec.mpr ⟨rfl, Fin.zero_le _⟩⟩
  have hf : Bijective f := by
    constructor
    · rintro (_ | j) (_ | k) he
      · rfl
      · have : (old (a i) : ChainAttachment a m) = arm i k :=
          congrArg Subtype.val he
        contradiction
      · have : (arm i j : ChainAttachment a m) = old (a i) :=
          congrArg Subtype.val he
        contradiction
      exact congrArg some (arm.inj (congrArg Subtype.val he)).2
    rintro ⟨y | ⟨l, j⟩, hy⟩
    · have he : y = a i := (across.mp hy).2.mem_closed hi (mem_singleton _)
      exact ⟨none, Subtype.ext (congrArg old he.symm)⟩
    obtain ⟨rfl, -⟩ := arm_spec.mp hy
    exact ⟨some j, rfl⟩
  rw [← Nat.card_congr (Equiv.ofBijective f hf)]
  simp

private theorem card_image {Y : Type u} [TopologicalSpace Y] (e : Y ≃ₜ Y) (x : Y) :
    Nat.card {y : Y // x ⤳ y} = Nat.card {y : Y // e x ⤳ y} :=
  Nat.card_congr (e.toEquiv.subtypeEquiv fun y ↦
    show x ⤳ y ↔ e x ⤳ e y from e.isInducing.specializes_iff.symm)

private theorem preserves_fork {m : Fin (n + 1)}
    (hm : m = ⊤ ∨ (m = 0 ∧ ∃ j, m < j ∧ j < ⊤))
    (hc : ∀ i, IsClosed ({a i} : Set X))
    (hn : ∀ x : X, IsOpen ({x} : Set X) → Nat.card {y : X // x ⤳ y} ≠ n + 2) :
    PreservesOld a m := by
  intro e x
  cases he : e (old x) with
  | old y => exact ⟨y, rfl⟩
  | arm i j =>
    have hs : arm i 0 ⤳ e (old x) := he.symm ▸ arm_spec.mpr ⟨rfl, Fin.zero_le _⟩
    have ht : e.symm (arm i 0) ⤳ old x := by simpa using hs.map e.symm.continuous
    cases hu : e.symm (arm i 0) with
    | old y =>
      have hy : e (old y) = arm i 0 := (congrArg e hu.symm).trans (e.apply_symm_apply _)
      have h₀ : IsOpen ({arm i 0} : Set (ChainAttachment a m)) := by
        simpa [show Iic (0 : Fin (n + 1)) = {0} by ext; simp] using
          open_segment (a := a) (m := m) i 0
      have hp : old ⁻¹' (e ⁻¹' {arm i 0}) = {y} := by
        rw [← hy]
        ext z
        simp
      have ho : IsOpen ({y} : Set X) := hp ▸ (h₀.preimage e.continuous).preimage
        old_closed.continuous
      apply (hn y ho).elim
      rw [← card_old (a := a) m, card_image e, hy, card_first m i (hc i)]
    | arm l k =>
      rw [hu] at ht
      have hcl : x = a l := (across.mp ht).2.mem_closed (hc l) (mem_singleton _)
      have hx : IsClosed ({old x} : Set (ChainAttachment a m)) :=
        old_isClosed.mpr (hcl.symm ▸ hc _)
      have h' : IsClosed {e (old x)} := by simpa using e.isClosedMap _ hx
      rw [he] at h'
      obtain ⟨rfl, hlt⟩ := arm_isClosed.mp h'
      obtain ⟨hm, r, hr, hr'⟩ := hm.resolve_left hlt.ne
      have hl : arm l k ⤳ e.symm (arm i r) := by
        rw [← hu]
        exact (arm_spec.mpr ⟨rfl, Fin.zero_le _⟩).map e.symm.continuous
      have hx' : e.symm (arm i r) ⤳ old x := by
        rw [← e.symm_apply_apply (old x), he]
        exact (arm_spec.mpr ⟨rfl, le_top⟩).map e.symm.continuous
      cases hv : e.symm (arm i r) with
      | old z =>
        rw [hv] at hl
        have heq : z = a l := (across.mp hl).2.mem_closed (hc l) (mem_singleton _)
        have ht' := (e.apply_symm_apply (arm i r)).symm
        rw [hv, heq.trans hcl.symm, he] at ht'
        exact (hr'.ne (arm.inj ht').2).elim
      | arm t b =>
        rw [hv] at hl hx'
        obtain ⟨rfl, hkb⟩ := arm_spec.mp hl
        have hbk : b = k := (le_trans ((across.mp hx').1.trans_eq hm)
          (Fin.zero_le k)).antisymm hkb
        rw [hbk, ← hu] at hv
        exact (hr.ne (hm.trans (arm.inj (e.symm.injective hv)).2.symm)).elim

/-- If the first point of each new chain has a closure size different
from those of the original isolated points, all symmetries preserve
the original space. -/
theorem preserves_of_length (hc : ∀ i, IsClosed ({a i} : Set X))
    (hn : ∀ x : X, IsOpen ({x} : Set X) → Nat.card {y : X // x ⤳ y} ≠ n + 2) :
    PreservesOld a (⊤ : Fin (n + 1)) :=
  preserves_fork (.inl rfl) hc hn

/-- Long chains joined to a closed point just at their first position
can also be distinguished from the original space. -/
theorem exists_fork_length [ArtinianSpace X] (hc : ∀ i, IsClosed ({a i} : Set X)) :
    ∃ n : ℕ, PreservesOld a (0 : Fin (n + 2 + 1)) := by
  let s := {x : X | IsOpen ({x} : Set X)}
  have hs : s.Finite := (finite_ends X).subset fun _ hx ↦ Or.inl hx
  obtain ⟨n, hn⟩ := (hs.image (fun x ↦ Nat.card {y : X // x ⤳ y} - 4)).exists_notMem
  refine ⟨n, preserves_fork (.inr ⟨rfl, ⟨1, by omega⟩, ?_, ?_⟩) hc ?_⟩
  · exact Nat.zero_lt_one
  · change 1 < n + 2
    omega
  intro x hx he
  exact hn ⟨x, hx, by simp [he, Nat.add_assoc]⟩

/-- A suitable common chain length exists since only finitely many
original points are isolated. -/
theorem exists_length [ArtinianSpace X] (hc : ∀ i, IsClosed ({a i} : Set X)) :
    ∃ n : ℕ, PreservesOld a (⊤ : Fin (n + 1)) := by
  let s := {x : X | IsOpen ({x} : Set X)}
  have hs : s.Finite := (finite_ends X).subset fun _ hx ↦ Or.inl hx
  obtain ⟨n, hn⟩ := (hs.image (fun x ↦ Nat.card {y : X // x ⤳ y} - 2)).exists_notMem
  refine ⟨n, preserves_of_length hc fun x hx he ↦ hn ⟨x, hx, ?_⟩⟩
  simp [he]

end TopologyByExample.ChainAttachment
