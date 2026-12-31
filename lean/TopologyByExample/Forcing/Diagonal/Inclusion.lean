/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Diagonal.Tables
import TopologyByExample.Forcing.Boolean.Expressions

/-!
# The diagonal transformation preserves and reflects almost inclusion

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Diagonal

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {G : Set ZFSet.{u}} {R S A x y z : ZFSet.{u}}

local notation "ω₀" => ZFSet.omega

/-- Inclusion modulo finite sets. -/
@[expose] def Below (x y : ZFSet.{u}) : Prop :=
  ∃ k ∈ ω₀, ∀ n ∈ ω₀, k ∈ n → n ∈ x → n ∈ y

theorem Below.refl (x : ZFSet.{u}) : Below x x :=
  ⟨_, ZFSet.omega_zero, fun _ _ _ ↦ id⟩

theorem Below.trans (h : Below x y) (h' : Below y z) : Below x z := by
  obtain ⟨k, hk, ha⟩ := h
  obtain ⟨l, hl, hb⟩ := h'
  obtain ⟨j, hj, hc⟩ := exists_omega_bound_finite (T := {k, l}) (by simp) (by simp [hk, hl])
  refine ⟨j, hj, fun n hn hjn hx ↦ ?_⟩
  have htr := (isOrdinal_omega.mem hn).isTransitive
  exact hb n hn (htr.mem_trans (hc l (by simp)) hjn)
    (ha n hn (htr.mem_trans (hc k (by simp)) hjn) hx)

theorem Below.same (h : Below x y) (h' : Below y x) :
    ∃ k ∈ ω₀, ∀ n ∈ ω₀, k ∈ n → (n ∈ x ↔ n ∈ y) := by
  obtain ⟨k, hk, ha⟩ := h
  obtain ⟨l, hl, hb⟩ := h'
  obtain ⟨j, hj, hc⟩ := exists_omega_bound_finite (T := {k, l}) (by simp) (by simp [hk, hl])
  refine ⟨j, hj, fun n hn hjn ↦ ?_⟩
  have htr := (isOrdinal_omega.mem hn).isTransitive
  exact ⟨ha n hn (htr.mem_trans (hc k (by simp)) hjn),
    hb n hn (htr.mem_trans (hc l (by simp)) hjn)⟩

/-- Every condition is fixed by all but finitely many singleton flips. -/
@[expose] def EventuallyFixed (P : ForcingPoset M.carrier) (A : ZFSet.{u}) :=
  ∀ p ∈ P.P, ∃ k ∈ ω₀, ∀ n ∈ ω₀, k ∈ n → apply (apply A {n}) p = p

local notation "v" => read (genericSet P G)

/-- A condition forcing inclusion and its bound belongs to all sufficiently late
translated filters. Thus diagonal translation preserves inclusion. -/
theorem below_twist (a : Orbit.Action P ω₀ A) (hf : EventuallyFixed P A)
    (hG : IsGeneric P G) (hr : R ∈ M.carrier) (hs : S ∈ M.carrier)
    (h : Below (v R) (v S)) : Below (v (twist P.P A R)) (v (twist P.P A S)) := by
  obtain ⟨k, hk, hk'⟩ := h
  have hkM : k ∈ M.carrier := trans omega_mem hk
  have hc := (cone% P [r := P.checkName hr, s := P.checkName hs, b := P.checkName hkM,
      g := P.genericName] in _V =>
    ∀ n ∈ ZFSet.omega, b ∈ n → (∃ p ∈ g, ZFSet.pair n p ∈ r) →
      ∃ p ∈ g, ZFSet.pair n p ∈ s) hG
  simp only [forcing_simps] at hc
  obtain ⟨p, hp, hp'⟩ := hc fun n hn hkn h' ↦
    (ZFSet.mem_sep.mp (hk' n hn hkn (ZFSet.mem_sep.mpr ⟨hn, h'⟩))).2
  obtain ⟨l, hl, hl'⟩ := hf p (hG.subset hp)
  obtain ⟨j, hj, hg⟩ := exists_omega_bound_finite (T := {k, l}) (by simp) (by simp [hk, hl])
  refine ⟨j, hj, fun n hn hjn ↦ ?_⟩
  rw [mem_twist a hG hn, mem_twist a hG hn]
  have htr := (isOrdinal_omega.mem hn).isTransitive
  have hN := a.generic (singleton_mem_finSubsetsIn a.indices hn) hG
  have hpN : p ∈ Orbit.move P A {n} G :=
    ⟨hG.subset hp, by rwa [hl' n hn (htr.mem_trans (hg l (by simp)) hjn)]⟩
  intro hr'
  exact ZFSet.mem_sep.mpr ⟨hn, hp' _ hN hpN n hn (htr.mem_trans (hg k (by simp)) hjn)
    (ZFSet.mem_sep.mp hr').2⟩

theorem below_twist_iff (a : Orbit.Action P ω₀ A) (hf : EventuallyFixed P A)
    (hG : IsGeneric P G) (hr : R ∈ M.carrier) (hs : S ∈ M.carrier) :
    Below (v (twist P.P A R)) (v (twist P.P A S)) ↔ Below (v R) (v S) := by
  refine ⟨fun h ↦ ?_, below_twist a hf hG hr hs⟩
  have h' := below_twist a hf hG (mem_tables.mp (twist_mem a.table hr (P := P))).1
    (mem_tables.mp (twist_mem a.table hs (P := P))).1 h
  rwa [twice a hG, twice a hG] at h'

end TopologyByExample.Forcing.Diagonal
