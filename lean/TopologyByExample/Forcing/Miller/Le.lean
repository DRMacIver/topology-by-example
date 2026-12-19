/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Protect

/-!
# Finite protection in the Miller fusion order

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {R S T t u n m k j : ZFSet.{u}}

/-- The first available child index at or above a threshold. -/
def MillerNext (T u m k : ZFSet.{u}) : Prop :=
  m ⊆ k ∧ snoc u k ∈ T ∧ ∀ j ∈ k, m ⊆ j → snoc u j ∉ T

/-- Child indices reserved by thresholds below n. -/
def MillerReserved (n T u k : ZFSet.{u}) : Prop :=
  ∃ m ∈ n, MillerNext T u m k

/-- The finite preservation clause in the fusion order. -/
def MillerKeep (n R T : ZFSet.{u}) : Prop :=
  ∀ u ∈ T, MillerProtected n T u → MillerSplit R u ∧
    ∀ k ∈ ZFSet.omega, MillerReserved n T u k → snoc u k ∈ R

/-- Inclusion of Miller trees preserving the splits and children at level n. -/
def MillerLeAt (M : Set ZFSet.{u}) [TransitiveModel M] (n R T : ZFSet.{u}) : Prop :=
  (millerPoset M).Le R T ∧ MillerKeep n R T

theorem MillerNext.unique (h : MillerNext T u m k) (h' : MillerNext T u m j)
    (hk : k ∈ ZFSet.omega) (hj : j ∈ ZFSet.omega) : k = j := by
  rcases (isOrdinal_omega.mem hk).mem_trichotomous (isOrdinal_omega.mem hj) with hlt | he | hgt
  · exact (h'.2.2 k hlt h.1 h.2.1).elim
  · exact he
  exact (h.2.2 j hgt h'.1 h'.2.1).elim

theorem MillerSplit.next (h : MillerSplit T u) (hm : m ∈ ZFSet.omega) :
    ∃ k ∈ ZFSet.omega, MillerNext T u m k := by
  let X : Set ℕ := {a | m ⊆ zfNat.{u} a ∧ snoc u (zfNat a) ∈ T}
  have hx : X.Nonempty := by
    obtain ⟨k, hk, hmk, ht⟩ := h m hm
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨a, (isOrdinal_omega.mem hk).isTransitive _ hmk, ht⟩
  obtain ⟨h1, h2⟩ := WellFounded.min_mem (wellFounded_lt (α := ℕ)) X hx
  refine ⟨_, zfNat_mem_omega _, h1, h2, fun j hj hmj ht ↦ ?_⟩
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hj)
  exact WellFounded.not_lt_min (wellFounded_lt (α := ℕ)) X ⟨hmj, ht⟩ (zfNat_mem_iff.mp hj)

theorem MillerReserved.mono (h : MillerReserved m T u k) (hmn : m ⊆ n) :
    MillerReserved n T u k :=
  let ⟨j, hj, he⟩ := h
  ⟨j, hmn hj, he⟩

theorem MillerReserved.child (h : MillerReserved n T u k) : snoc u k ∈ T := by
  obtain ⟨_, -, hk⟩ := h
  exact hk.2.1

theorem MillerReserved.persist (h : MillerReserved n T u k) (hs : R ⊆ T)
    (hr : snoc u k ∈ R) : MillerReserved n R u k := by
  obtain ⟨m, hm, hmk, -, hmin⟩ := h
  exact ⟨m, hm, hmk, hr, fun j hj hmj h' ↦ hmin j hj hmj (hs h')⟩

namespace MillerLeAt

theorem refl (h : IsMillerTree M T) : MillerLeAt M n T T :=
  ⟨millerPoset_le_iff.mpr ⟨h, h, fun _ hx ↦ hx⟩,
    fun _ _ hu ↦ ⟨hu.split, fun _ _ hk ↦ hk.child⟩⟩

theorem le (h : MillerLeAt M n S T) : (millerPoset M).Le S T := h.1

theorem subset (h : MillerLeAt M n S T) : S ⊆ T := (millerPoset_le_iff.mp h.1).2.2

theorem tree (h : MillerLeAt M n S T) : IsMillerTree M S := (millerPoset_le_iff.mp h.1).1

theorem protect (h : MillerLeAt M n S T) (hu : MillerProtected n T u) :
    MillerProtected n S u :=
  hu.persist h.tree (millerPoset_le_iff.mp h.1).2.1 h.subset (h.2 u hu.mem hu).1

theorem trans (h : MillerLeAt M n R S) (h' : MillerLeAt M n S T) : MillerLeAt M n R T := by
  refine ⟨h.le.trans h'.le, fun u _ hu ↦ ?_⟩
  have hs := h'.protect hu
  obtain ⟨hsp, hc⟩ := h.2 u hs.mem hs
  exact ⟨hsp, fun k hk hr ↦ hc k hk (hr.persist h'.subset ((h'.2 u hu.mem hu).2 k hk hr))⟩

theorem mono (h : MillerLeAt M n S T) (hmn : m ⊆ n) : MillerLeAt M m S T :=
  ⟨h.le, fun u htu hu ↦
    let ⟨hsp, hc⟩ := h.2 u htu (hu.mono hmn)
    ⟨hsp, fun k hk hr ↦ hc k hk (hr.mono hmn)⟩⟩

end MillerLeAt

end TopologyByExample.Forcing
