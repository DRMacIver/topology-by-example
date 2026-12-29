/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceAut.Basic
import Mathlib.Data.Set.Finite.Lemmas

/-!
# Markers for two orthogonal families

Index the members on each side by distinct natural numbers. A one at
position `k` of a code protects every later position belonging to some
set of index below `k` on just one of the sides. Protection on opposite
sides cannot conflict. Infinitely many markers suffice to protect each
set up to finitely many errors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

/-- A nonempty directed family of subsets of the integers, with its indexing. -/
structure Side (P e : ZFSet.{u}) : Prop where
  sub : ∀ p ∈ P, p ⊆ ZFSet.omega
  index : IsInjection P ZFSet.omega e
  zero : ∅ ∈ P
  join : ∀ p ∈ P, ∀ q ∈ P, ∃ r ∈ P, AlmostSubset (p ∪ q) r

/-- Position `n` belongs to the union of the first `k` members on this side. -/
def Early (P e k n : ZFSet.{u}) : Prop :=
  ∃ p ∈ P, apply e p ∈ k ∧ n ∈ p

/-- An earlier marker protects `n` on the first side. -/
def Protected (P e Q f z n : ZFSet.{u}) : Prop :=
  ∃ k ∈ n, ZFSet.pair k (zfNat 1) ∈ z ∧ Early P e k n ∧ ¬ Early Q f k n

/-- The code places a marker after every given position. -/
def Markers (z : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, m ∈ k ∧ ZFSet.pair k (zfNat 1) ∈ z

variable {P e Q f p z n : ZFSet.{u}}

/-- A bound in a directed family for the first `k` indices, with a single cutoff. -/
theorem Side.collect (h : Side P e) {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega) :
    ∃ r ∈ P, ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ∈ n → Early P e k n → n ∈ r := by
  have hFin : {p | p ∈ P ∧ apply e p ∈ k}.Finite := by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
    exact Set.Finite.of_injOn (f := apply e) (fun p hp ↦ hp.2)
      (fun p hp q hq ↦ IsInjection.apply_inj h.index hp.1 hq.1) (finite_zfNat m)
  suffices aux : ∀ L : Set ZFSet.{u}, L.Finite → (∀ p ∈ L, p ∈ P) →
      ∃ r ∈ P, ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ∈ n → ∀ p ∈ L, n ∈ p → n ∈ r by
    obtain ⟨r, hr, N, hN, ha⟩ := aux _ hFin fun _ hp ↦ hp.1
    exact ⟨r, hr, N, hN, fun n hn hNn ⟨p, hp, hk, hnp⟩ ↦ ha n hn hNn p ⟨hp, hk⟩ hnp⟩
  intro L hL hs
  induction L, hL using Set.Finite.induction_on with
  | empty => exact ⟨_, h.zero, _, ZFSet.omega_zero, fun _ _ _ _ hp ↦ hp.elim⟩
  | @insert p L _ _ ih =>
    obtain ⟨q, hq, M, hM, hb⟩ := ih fun r hr ↦ hs r (.inr hr)
    obtain ⟨r, hr, N, hN, hc⟩ := h.join p (hs p (.inl rfl)) q hq
    obtain ⟨K, hK, hd⟩ := omega_max hM hN
    refine ⟨r, hr, K, hK, fun n hn hKn a ha hna ↦ hc _ (ZFSet.mem_union.mpr ?_)
      (hd _ hn hKn).2⟩
    rcases ha with rfl | ha
    · exact .inl hna
    · exact .inr (hb _ hn (hd _ hn hKn).1 _ ha hna)

/-- No two markers can reserve the same position on opposite sides. -/
theorem Protected.excludes (hn : n ∈ ZFSet.omega) (h : Protected P e Q f z n) :
    ¬ Protected Q f P e z n := by
  obtain ⟨k, hk, -, ⟨p, hp, he, hnp⟩, hq⟩ := h
  rintro ⟨l, hl, -, ⟨q, hq', hf, hnq⟩, hp'⟩
  have ho := isOrdinal_omega.mem hn
  rcases (ho.mem hk).mem_trichotomous (ho.mem hl) with H | rfl | H
  · exact hp' ⟨p, hp, (ho.mem hl).mem_trans he H, hnp⟩
  · exact hp' ⟨p, hp, he, hnp⟩
  · exact hq ⟨q, hq', (ho.mem hk).mem_trans hf H, hnq⟩

/-- Every member on the first side is eventually protected against the second side. -/
theorem Side.protects (h : Side P e) (g : Side Q f) (hz : Markers z) (hp : p ∈ P)
    (ho : ∀ q ∈ Q, AlmostSubset p (ZFSet.omega \ q)) :
    ∃ N ∈ ZFSet.omega, ∀ n ∈ p, N ∈ n → Protected P e Q f z n := by
  obtain ⟨k, hk, he, h1⟩ := hz _ (apply_mem_codomain h.index.1 hp)
  obtain ⟨r, hr, J, hJ, hu⟩ := g.collect hk
  obtain ⟨K, hK, hv⟩ := ho r hr
  obtain ⟨L, hL, hw⟩ := omega_max hJ hK
  obtain ⟨N, hN, hn⟩ := omega_max hk hL
  refine ⟨N, hN, fun n hnp hNn ↦ ?_⟩
  have hnω := h.sub _ hp hnp
  obtain ⟨hkn, hLn⟩ := hn _ hnω hNn
  obtain ⟨hJn, hKn⟩ := hw _ hnω hLn
  exact ⟨k, hkn, h1, ⟨p, hp, he, hnp⟩,
    fun hq ↦ (ZFSet.mem_sdiff.mp (hv _ hnp hKn)).2 (hu _ hnω hJn hq)⟩

end TopologyByExample.Forcing.TraceAut
