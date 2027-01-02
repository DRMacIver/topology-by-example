/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Stable
public import TopologyByExample.Forcing.Names.Pools
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Model.Elements

/-!
# Ground names for unions of translates

Promise names are relations between nice names for subsets of ω × 2
and conditions. For an arbitrary sequence of ground-coded automorphisms
the union of the name and all sufficiently late translates is another
name of the same kind.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Promises

open Forcing Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {σ τ m z : ZFSet.{u}}

/-- Nice names for subsets of the binary graph domain. -/
def points (P : ForcingPoset V) := subCheckPool P (ZFSet.prod ZFSet.omega (zfNat 2))

theorem points_mem (P : ForcingPoset V) : points P ∈ V :=
  subCheckPool_mem P (prod_mem omega_mem zfNat_two_mem)

theorem point_name (hσ : σ ∈ points P) : IsName P.P σ :=
  isName_of_mem_subCheckPool P (prod_mem omega_mem zfNat_two_mem) hσ

theorem move_point (π : PosetAutomorphism P) (hσ : σ ∈ points P) : π.autName σ ∈ points P := by
  have hb := prod_mem (dom_mem (check_mem P.one_mem (prod_mem omega_mem zfNat_two_mem))) P.P_mem
  obtain ⟨hm, hs⟩ := (mem_powersetIn hb).1 hσ
  refine (mem_powersetIn hb).2 ⟨π.autName_mem hm, fun z hz ↦ ?_⟩
  obtain ⟨τ, p, h, hp, rfl⟩ := π.toCompleteEmbedding.mem_mapName.1 hz
  have ht := (ZFSet.pair_mem_prod.1 (hs h)).1
  obtain ⟨a, _, rfl⟩ := mem_dom_check_iff.1 ht
  refine ZFSet.pair_mem_prod.2 ⟨?_, π.apply_mem_P hp⟩
  change π.autName (check P.one a) ∈ dom _
  rwa [π.autName_check]

/-- Relations of nice point names and conditions. -/
def pool (P : ForcingPoset V) := powersetIn V (ZFSet.prod (points P) P.P)

theorem pool_mem (P : ForcingPoset V) : pool P ∈ V :=
  powersetIn_mem (prod_mem (points_mem P) P.P_mem)

theorem mem_pool : σ ∈ pool P ↔ σ ∈ V ∧ σ ⊆ ZFSet.prod (points P) P.P :=
  mem_powersetIn (prod_mem (points_mem P) P.P_mem)

theorem name (hσ : σ ∈ pool P) : IsName P.P σ := by
  refine isName_iff.2 fun z hz ↦ ?_
  obtain ⟨τ, ht, p, hp, rfl⟩ := ZFSet.mem_prod.1 ((mem_pool.1 hσ).2 hz)
  exact ⟨τ, p, rfl, hp, point_name ht⟩

theorem move (π : PosetAutomorphism P) (hσ : σ ∈ pool P) : π.autName σ ∈ pool P := by
  obtain ⟨hm, hs⟩ := mem_pool.1 hσ
  refine mem_pool.2 ⟨π.autName_mem hm, fun z hz ↦ ?_⟩
  obtain ⟨τ, p, h, hp, rfl⟩ := π.toCompleteEmbedding.mem_mapName.1 hz
  exact ZFSet.pair_mem_prod.2 ⟨move_point π (ZFSet.pair_mem_prod.1 (hs h)).1, π.apply_mem_P hp⟩

theorem union (hσ : σ ∈ pool P) (hτ : τ ∈ pool P) : σ ∪ τ ∈ pool P :=
  let ⟨hs, hs'⟩ := mem_pool.1 hσ
  let ⟨ht, ht'⟩ := mem_pool.1 hτ
  mem_pool.2 ⟨union_mem hs ht, fun _ h ↦ (ZFSet.mem_union.1 h).elim (hs' ·) (ht' ·)⟩

theorem val_union (G : Set ZFSet.{u}) (σ τ : ZFSet.{u}) : val G (σ ∪ τ) = val G σ ∪ val G τ := by
  ext z
  rw [ZFSet.mem_union, mem_val, mem_val, mem_val]
  constructor
  · rintro ⟨x, p, h, hp, hx⟩
    rcases ZFSet.mem_union.1 h with h | h
    · exact Or.inl ⟨x, p, h, hp, hx⟩
    exact Or.inr ⟨x, p, h, hp, hx⟩
  rintro (⟨x, p, h, hp, hx⟩ | ⟨x, p, h, hp, hx⟩)
  · exact ⟨x, p, ZFSet.mem_union.2 (Or.inl h), hp, hx⟩
  exact ⟨x, p, ZFSet.mem_union.2 (Or.inr h), hp, hx⟩

variable (A : Symmetries P)

/-- Membership before imposing the ambient bound. -/
def Entry (σ m z : ZFSet.{u}) : Prop := z ∈ σ ∨ ∃ j ∈ ZFSet.omega, m ∈ j ∧
  ∃ τ ∈ pool P, Translate.Rel P (apply A.code j) σ τ ∧ z ∈ τ

theorem def_entry : Definable3 V (Entry A) := by
  have hω : ZFSet.omega ∈ V := omega_mem
  have hb := pool_mem P
  have hc := A.mem
  unfold Entry
  zfdef [Translate.def_rel P]

/-- The union of a name with all translates strictly after m. -/
def tail (σ m : ZFSet.{u}) := ZFSet.sep (Entry A σ m) (ZFSet.prod (points P) P.P)

theorem tail_mem (hσ : σ ∈ V) (hm : m ∈ V) : tail A σ m ∈ pool P := by
  exact mem_pool.2 ⟨sep_mem_of_definable (by zfdef [def_entry A])
    (prod_mem (points_mem P) P.P_mem), ZFSet.sep_subset⟩

theorem def_tail : Definable3 V fun σ m τ ↦ τ = tail A σ m := by
  let B := ZFSet.prod (points P) P.P
  have hB : B ∈ V := prod_mem (points_mem P) P.P_mem
  have h : Definable3 V fun σ m τ ↦ ∀ z ∈ V, z ∈ τ ↔ z ∈ B ∧ Entry A σ m z := by
    zfdef [def_entry A]
  refine h.of_iff fun ρ hρ ↦ ?_
  exact (forall₂_congr fun _ _ ↦ iff_congr Iff.rfl ZFSet.mem_sep.symm).trans
    (eq_iff_forall_mem (hρ 2) (trans (pool_mem P) (tail_mem A (hρ 0) (hρ 1)))).symm

theorem mem_tail (hσ : σ ∈ pool P) (k : ℕ) : z ∈ tail A σ (zfNat k) ↔
    z ∈ σ ∨ ∃ n > k, z ∈ (A.move n).autName σ := by
  rw [tail, ZFSet.mem_sep]
  constructor
  · rintro ⟨_, h | ⟨j, hj, hk, τ, ht, he, hz⟩⟩
    · exact Or.inl h
    obtain ⟨n, rfl⟩ := mem_omega_iff.1 hj
    rw [A.at_nat] at he
    have ht' : τ = (A.move n).autName σ :=
      Translate.unique (A.move n).toCompleteEmbedding (trans (pool_mem P) hσ)
        (trans (pool_mem P) ht) he
    exact Or.inr ⟨n, zfNat_mem_iff.1 hk, ht' ▸ hz⟩
  rintro (h | ⟨n, hn, h⟩)
  · exact ⟨(mem_pool.1 hσ).2 h, Or.inl h⟩
  have ht := move (A.move n) hσ
  refine ⟨(mem_pool.1 ht).2 h, Or.inr ⟨_, zfNat_mem_omega n, zfNat_mem_iff.2 hn, _, ht, ?_, h⟩⟩
  rw [A.at_nat]
  exact Translate.exists_rel (A.move n).toCompleteEmbedding (trans (pool_mem P) hσ)

theorem val_tail (G : Set ZFSet.{u}) (hσ : σ ∈ pool P) (k : ℕ) (x : ZFSet.{u}) :
    x ∈ val G (tail A σ (zfNat k)) ↔ x ∈ val G σ ∨ ∃ n > k, x ∈ A.orbit G σ n := by
  constructor
  · intro hx
    obtain ⟨τ, p, hp, hg, rfl⟩ := mem_val.1 hx
    rcases (mem_tail A hσ k).1 hp with h | ⟨n, hn, h⟩
    · exact Or.inl (mem_val.2 ⟨τ, p, h, hg, rfl⟩)
    exact Or.inr ⟨n, hn, mem_val.2 ⟨τ, p, h, hg, rfl⟩⟩
  rintro (h | ⟨n, hn, h⟩)
  · obtain ⟨τ, p, hp, hg, rfl⟩ := mem_val.1 h
    exact mem_val.2 ⟨τ, p, (mem_tail A hσ k).2 (Or.inl hp), hg, rfl⟩
  obtain ⟨τ, p, hp, hg, rfl⟩ := mem_val.1 h
  exact mem_val.2 ⟨τ, p, (mem_tail A hσ k).2 (Or.inr ⟨n, hn, hp⟩), hg, rfl⟩

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Promises
