/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalQ.Labels

/-!
# Moving finitely many promises at once

Transport a finite set of promises by moving its row numbers and leaving the second
components untouched. Moving both kinds of promise together preserves the absence of conflicts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiagonalQ

open TransitiveModel FSFrame

local notation "ω" => ZFSet.omega

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Γ π g h X A B C e i j l : ZFSet.{u}}

/-- The relation obtained by changing the row of every promise. -/
@[expose] def Shift (π g X A B : ZFSet.{u}) : Prop :=
  ∀ k ∈ ω, ∀ x ∈ X, ZFSet.pair k x ∈ A ↔ ZFSet.pair (apply (apply π g) k) x ∈ B

theorem Shift.unique (hp : Perm ω Γ π) (hg : g ∈ Γ) (hX : X ∈ V)
    (hb : B ∈ finSubsetsIn V (ZFSet.prod ω X)) (hc : C ∈ finSubsetsIn V (ZFSet.prod ω X))
    (hs : Shift π g X A B) (ht : Shift π g X A C) : B = C := by
  have aux (z) (hz : z ∈ ZFSet.prod ω X) : z ∈ B ↔ z ∈ C := by
    obtain ⟨k, hk, x, hx, rfl⟩ := ZFSet.mem_prod.mp hz
    have e := (hs _ (hp.mem hg hk) _ hx).symm.trans (ht _ (hp.mem hg hk) _ hx)
    rwa [hp.twice hg hk] at e
  have hm := mem_finSubsetsIn_iff (M := V) (prod_mem omega_mem hX) (F := B)
  exact ZFSet.ext fun z ↦ ⟨fun hz ↦ (aux z ((hm.mp hb).1 hz)).mp hz,
    fun hz ↦ (aux z (((mem_finSubsetsIn_iff (prod_mem omega_mem hX)).mp hc).1 hz)).mpr hz⟩

theorem Shift.mul (hp : Perm ω Γ π) (hg : g ∈ Γ) (hh : h ∈ Γ) (hs : Shift π h X A B)
    (ht : Shift π g X B C) : Shift π (Orbit.add g h) X A C := by
  intro k hk x hx
  rw [hs _ hk _ hx, ht _ (hp.mem hh hk) _ hx, hp.mul _ hg _ hh _ hk]

theorem Shift.fixed (hp : Perm ω Γ π) (hg : g ∈ Γ) (H : ∀ z ∈ A,
    apply (apply π g) (pairFst z) = pairFst z) : Shift π g X A A := by
  intro k hk x _
  constructor
  · intro hz
    have he := H _ hz
    rw [pairFst_pair] at he
    rwa [he]
  · intro hz
    have he := H _ hz
    rw [pairFst_pair, hp.twice hg hk] at he
    rwa [← he] at hz

theorem exists_shift (hp : Perm ω Γ π) (hg : g ∈ Γ) (hX : X ∈ V)
    (ha : A ∈ finSubsetsIn V (ZFSet.prod ω X)) :
    ∃ B ∈ finSubsetsIn V (ZFSet.prod ω X), Shift π g X A B := by
  have hprod := prod_mem omega_mem hX
  obtain ⟨has, haf⟩ := (mem_finSubsetsIn_iff hprod).mp ha
  obtain ⟨B, hb, h⟩ := exists_mem_finSubsetsIn hprod (haf.image fun z ↦
    ZFSet.pair (apply (apply π g) (pairFst z)) (pairSnd z)) fun z hz ↦ by
    obtain ⟨t, ht, rfl⟩ := hz
    obtain ⟨k, hk, x, hx, rfl⟩ := ZFSet.mem_prod.mp (has ht)
    simp only [pairFst_pair, pairSnd_pair]
    exact ZFSet.pair_mem_prod.mpr ⟨hp.mem hg hk, hx⟩
  refine ⟨B, hb, fun k hk x _ ↦ ?_⟩
  rw [h]
  constructor
  · exact fun hz ↦ ⟨_, hz, by simp only [pairFst_pair, pairSnd_pair]⟩
  · rintro ⟨t, ht, he⟩
    obtain ⟨l, hl, y, hy, rfl⟩ := ZFSet.mem_prod.mp (has ht)
    simp only [pairFst_pair, pairSnd_pair] at he
    obtain ⟨hk₁, rfl⟩ := ZFSet.pair_inj.mp he
    have hk' := congrArg (apply (apply π g)) hk₁
    rw [hp.twice hg hl, hp.twice hg hk] at hk'
    rwa [← hk']

/-- Both coordinates of a label undergo the same change of rows. -/
@[expose] def Moves (X e π g i j : ZFSet.{u}) : Prop :=
  Shift π g rndBinSeqs (pos e i) (pos e j) ∧ Shift π g X (neg e i) (neg e j)

theorem Moves.unique (he : Labels V X e) (hp : Perm ω Γ π) (hg : g ∈ Γ)
    (hj : j ∈ aleph1In V) (hl : l ∈ aleph1In V) (hs : Moves X e π g i j)
    (ht : Moves X e π g i l) : j = l := by
  apply he.bij.1.apply_inj hj hl
  rw [he.code hj, he.code hl, hs.1.unique hp hg rndBinSeqs_mem (he.parts hj).1
    (he.parts hl).1 ht.1, hs.2.unique hp hg he.points (he.parts hj).2.1 (he.parts hl).2.1 ht.2]

theorem exists_moves (he : Labels V X e) (hp : Perm ω Γ π) (hg : g ∈ Γ)
    (hi : i ∈ aleph1In V) : ∃ j ∈ aleph1In V, Moves X e π g i j := by
  obtain ⟨ha, hE, hn⟩ := he.parts hi
  obtain ⟨a, ha', hs⟩ := exists_shift hp hg rndBinSeqs_mem ha
  obtain ⟨E, hE', ht⟩ := exists_shift hp hg he.points hE
  have hc : NoConflict a E := by
    intro k hk t ht' hkt x hkx
    have hx := (ZFSet.pair_mem_prod.mp
      (((mem_finSubsetsIn_iff (prod_mem omega_mem he.points)).mp hE').1 hkx)).2
    have h1 := hs _ (hp.mem hg hk) _ ht'
    have h2 := ht _ (hp.mem hg hk) _ hx
    rw [hp.twice hg hk] at h1 h2
    exact hn _ (hp.mem hg hk) _ ht' (h1.mpr hkt) _ (h2.mpr hkx)
  obtain ⟨j, hj, hj₁, hj₂⟩ := he.realize ha' hE' hc
  exact ⟨j, hj, by rw [Moves, hj₁, hj₂]; exact ⟨hs, ht⟩⟩

end TopologyByExample.Forcing.DiagonalQ
