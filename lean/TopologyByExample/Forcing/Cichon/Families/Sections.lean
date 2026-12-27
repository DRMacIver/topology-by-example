/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Family
public import TopologyByExample.Forcing.Combinatorics.Axioms

/-!
# Reading a section as an internal function

A singleton family and a function from ω to ω give equivalent presentations
of an internal Baire real. Every section of an internal family is internal,
by separation on ω × ω.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open ZFSet

variable {N : Set ZFSet.{u}} {K T i g : ZFSet.{u}} {x : ℕ → ℕ}

theorem in_pairSep {P : ZFSet.{u} → ZFSet.{u} → Prop} {a b s t : ZFSet.{u}} :
    pair a b ∈ pairSep P s t ↔ a ∈ s ∧ b ∈ t ∧ P a b := by
  rw [mem_pairSep]
  constructor
  · rintro ⟨a', ha, b', hb, he, hp⟩
    obtain ⟨rfl, rfl⟩ := pair_inj.mp he
    exact ⟨ha, hb, hp⟩
  · exact fun h => ⟨a, h.1, b, h.2.1, rfl, h.2.2⟩

/-- The graph obtained by holding the first coordinate fixed. -/
def sectionGraph (T i : ZFSet.{u}) : ZFSet.{u} :=
  pairSep (fun n k => ∃ z ∈ dom T, z = pair i n ∧ pair z k ∈ T) omega omega

theorem sectionGraph_mem [TransitiveModel N] (hT : T ∈ N) (hi : i ∈ N) :
    sectionGraph T i ∈ N := by
  have ht := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  have h : Definable2 N (fun n k => ∃ z ∈ dom T, z = pair i n ∧ pair z k ∈ T) :=
    ((Delta0Pred.bex_const ht (dom_mem hT) ((Delta0Pred.isPair ht hn 1 2 0).and
      (Delta0Pred.pair_mem_const ht hn hT 0 3))).spec hi).toDefinable
  exact TransitiveModel.pairSep_mem h TransitiveModel.omega_mem TransitiveModel.omega_mem

theorem sectionGraph_iff (T i : ZFSet.{u}) (n k : ℕ) :
    pair (zfNat n) (zfNat k) ∈ sectionGraph T i ↔ entry i n k ∈ T := by
  rw [sectionGraph, in_pairSep]
  constructor
  · rintro ⟨_, _, z, _, rfl, h⟩
    exact h
  · exact fun h => ⟨zfNat_mem_omega _, zfNat_mem_omega _, _, mem_dom.mpr ⟨_, h⟩, rfl, h⟩

theorem sectionGraph_func (h : Reads T i x) : IsFunc omega omega (sectionGraph T i) := by
  have hs : sectionGraph T i ⊆ prod omega omega := by
    intro z hz
    obtain ⟨a, ha, b, hb, rfl, _⟩ := mem_pairSep.mp hz
    exact pair_mem_prod.mpr ⟨ha, hb⟩
  refine ⟨hs, fun a ha => ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp ha
  refine ⟨zfNat (x n), (sectionGraph_iff _ _ _ _).mpr ((h n _).mpr rfl), fun y hy => ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (pair_mem_prod.mp (hs hy)).2
  exact congrArg zfNat ((h n k).mp ((sectionGraph_iff _ _ _ _).mp hy)).symm

variable [TransitiveModel N]

theorem singleton_of_real (hg : g ∈ N)
    (h : ∀ n k, pair (zfNat n) (zfNat k) ∈ g ↔ x n = k) : Inside N x := by
  have ht := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  have h₀ := TransitiveModel.empty_mem N
  have hw : omega ∈ N := TransitiveModel.omega_mem
  let P (z k : ZFSet.{u}) := ∃ n ∈ omega, z = pair ∅ n ∧ pair n k ∈ g
  have hp : Definable2 N P :=
    ((Delta0Pred.bex_const ht hw ((Delta0Pred.isPair ht hn 1 0 2).and
      (Delta0Pred.pair_mem_const ht hn hg 0 3))).spec h₀).toDefinable
  let T := pairSep P (prod {∅} omega) omega
  have hT : T ∈ N := TransitiveModel.pairSep_mem hp
    (TransitiveModel.prod_mem (TransitiveModel.singleton_mem h₀) hw) hw
  have hr : Reads T ∅ x := by
    intro n k
    unfold T
    rw [entry, in_pairSep, ← h]
    constructor
    · rintro ⟨_, _, m, _, he, hm⟩
      obtain rfl := (pair_inj.mp he).2
      exact hm
    · exact fun he => ⟨pair_mem_prod.mpr ⟨mem_singleton.mpr rfl, zfNat_mem_omega _⟩,
        zfNat_mem_omega _, _, zfNat_mem_omega _, rfl, he⟩
  refine ⟨T, family_of_reads hT ?_ ?_, hr⟩
  · intro z hz
    obtain ⟨a, ha, b, hb, rfl, _⟩ := mem_pairSep.mp hz
    exact pair_mem_prod.mpr ⟨ha, hb⟩
  · intro i hi
    obtain rfl := mem_singleton.mp hi
    exact ⟨x, hr⟩

theorem inside_iff : Inside N x ↔
    ∃ g ∈ omegaFunsIn N, ∀ n k, pair (zfNat n) (zfNat k) ∈ g ↔ x n = k := by
  constructor
  · rintro ⟨T, hT, h⟩
    exact ⟨sectionGraph T ∅, mem_omegaFunsIn.mpr
      ⟨sectionGraph_mem hT.1 (TransitiveModel.empty_mem N), sectionGraph_func h⟩,
      fun n k => (sectionGraph_iff _ _ _ _).trans (h n k)⟩
  · rintro ⟨g, hg, h⟩
    exact singleton_of_real (mem_omegaFunsIn.mp hg).1 h

theorem Family.inside (h : Family N K T) (hi : i ∈ N) (hr : Reads T i x) : Inside N x :=
  singleton_of_real (sectionGraph_mem h.1 hi)
    fun n k => (sectionGraph_iff _ _ _ _).trans (hr n k)

end TopologyByExample.Forcing.Reflection
