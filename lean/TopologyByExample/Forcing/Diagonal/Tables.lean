/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Action
public import TopologyByExample.Forcing.Model.Naturals
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Boolean.Expressions
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Forces.Truth

/-!
# Reading one bit from each translated filter

For every subset of the natural numbers in a generic extension one can choose a
ground relation between integers and conditions. To transform that subset, read
row `n` from the filter moved by the singleton `{n}`. Equivalently one can read
a different ground relation from the original filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Diagonal

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {G : Set ZFSet.{u}} {R S A X H n x : ZFSet.{u}}

local notation "ω₀" => ZFSet.omega

/-- A relation evaluated by meeting the rows with a filter. -/
@[expose] def read (H R : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun n ↦ ∃ p ∈ H, ZFSet.pair n p ∈ R) ω₀

theorem read_mem (hh : H ∈ V) (hr : R ∈ V) : read H R ∈ V :=
  sep_mem_of_definable (by zfdef) omega_mem

theorem mem_read (hG : IsGeneric P G) (hn : n ∈ ω₀) :
    n ∈ read (genericSet P G) R ↔ ∃ p ∈ G, ZFSet.pair n p ∈ R := by
  simp only [read, ZFSet.mem_sep, hn, true_and, mem_genericSet hG.subset]

/-- All the ground tables, with no antichain restriction. -/
@[expose] def tables (P : ForcingPoset V) := powersetIn V (ZFSet.prod ω₀ P.P)

theorem tables_mem : tables P ∈ V :=
  powersetIn_mem (prod_mem omega_mem P.P_mem)

theorem mem_tables : R ∈ tables P ↔ R ∈ V ∧ R ⊆ ZFSet.prod ω₀ P.P :=
  mem_powersetIn (prod_mem omega_mem P.P_mem)

theorem pairSep_mem_tables {B : ZFSet.{u} → ZFSet.{u} → Prop} (h : Definable2 V B) :
    ZFSet.pairSep B ω₀ P.P ∈ tables P := by
  refine mem_tables.mpr ⟨pairSep_mem h omega_mem P.P_mem, fun z hz ↦ ?_⟩
  obtain ⟨i, hi, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hi, hp⟩

theorem exists_table (hG : IsGeneric P G) (hx : x ∈ genericExtension V P.P G) (hs : x ⊆ ω₀) :
    ∃ R ∈ tables P, read (genericSet P G) R = x := by
  obtain ⟨τ, ht, hτ, rfl⟩ := hx
  let B n p := ∃ σ ∈ V, σ = check P.one n ∧ ForcesMem P p σ τ
  have hb : Definable2 V B := by
    unfold B
    zfdef [definable2_check P.one_mem, definable3_forcesMem P]
  refine ⟨_, pairSep_mem_tables hb, ZFSet.ext fun n ↦ ?_⟩
  by_cases hn : n ∈ ω₀
  · have hc := check_mem P.one_mem (trans omega_mem hn)
    have hv := truth_mem hG hc ht (isName_check P.one_mem_P n) hτ
    rw [val_check hG.one_mem] at hv
    rw [mem_read hG hn, hv]
    refine exists_congr fun p ↦ and_congr_right fun hp ↦ ⟨?_, ?_⟩
    · intro h
      obtain ⟨_, -, rfl, hf⟩ := (pair_mem_pairSep.mp h).2.2
      exact hf
    exact fun h ↦ pair_mem_pairSep.mpr ⟨hn, hG.subset hp, _, hc, rfl, h⟩
  exact iff_of_false (fun h ↦ hn (ZFSet.sep_subset h)) (fun h ↦ hn (hs h))

/-- Pull row `n` back by the flip at `n`. -/
@[expose] def twist (X A R : ZFSet.{u}) :=
  ZFSet.pairSep (fun n p ↦ ZFSet.pair n (apply (apply A {n}) p) ∈ R) ω₀ X

theorem twist_mem (ha : A ∈ V) (hr : R ∈ V) : twist P.P A R ∈ tables P :=
  pairSep_mem_tables (by zfdef)

theorem mem_twist (a : Orbit.Action P ω₀ A) (hG : IsGeneric P G) (hn : n ∈ ω₀) :
    n ∈ read (genericSet P G) (twist P.P A R) ↔
      n ∈ read (genericSet P (Orbit.move P A {n} G)) R := by
  have h := singleton_mem_finSubsetsIn a.indices hn
  rw [mem_read hG hn, mem_read (a.generic h hG) hn]
  constructor
  · rintro ⟨p, hp, hr⟩
    exact ⟨_, (a.back h (hG.subset hp)).mpr hp, (pair_mem_pairSep.mp hr).2.2⟩
  rintro ⟨p, hp, hr⟩
  exact ⟨_, hp.2, pair_mem_pairSep.mpr ⟨hn, a.point _ h p hp.1,
    by rwa [a.twice h hp.1]⟩⟩

theorem twice (a : Orbit.Action P ω₀ A) (hG : IsGeneric P G) (R : ZFSet.{u}) :
    read (genericSet P G) (twist P.P A (twist P.P A R)) = read (genericSet P G) R := by
  refine ZFSet.ext fun n ↦ ?_
  by_cases hn : n ∈ ω₀
  · have h := singleton_mem_finSubsetsIn a.indices hn
    rw [mem_twist a hG hn, mem_twist a (a.generic h hG) hn, a.move_mul h h, Orbit.add_self,
      a.move_empty hG]
  exact iff_of_false (fun h ↦ hn (ZFSet.sep_subset h)) (fun h ↦ hn (ZFSet.sep_subset h))

end TopologyByExample.Forcing.Diagonal
