/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.TailName
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Model.Elements

/-!
# Generating a symmetric family of promises

The intersection of the closed tables of names and conditions generates
the family. The orbit rule is applied below one condition which guarantees
the presence of all the relevant translates in the prefix generic.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Promises

open Forcing Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  (A : Symmetries P) {B C p q r σ τ : ZFSet.{u}}

/-- Ambient bound for the table. -/
def bound (P : ForcingPoset V) := ZFSet.prod (pool P) P.P

theorem bound_mem (P : ForcingPoset V) : bound P ∈ V := prod_mem (pool_mem P) P.P_mem

private theorem def_union (V : Set ZFSet.{u}) [TransitiveModel V] :
    Definable3 V fun σ τ μ ↦ μ = σ ∪ τ := by
  have h : Definable3 V fun σ τ μ ↦ ∀ x ∈ V, x ∈ μ ↔ x ∈ σ ∨ x ∈ τ := by zfdef
  refine h.of_iff fun ρ hρ ↦ ?_
  exact (forall₂_congr fun _ _ ↦ iff_congr Iff.rfl ZFSet.mem_union.symm).trans
    (eq_iff_forall_mem (hρ 2) (union_mem (hρ 0) (hρ 1))).symm

/-- Closure under simultaneous unions, the full action, and the orbit operation. -/
def Closed (B C : ZFSet.{u}) : Prop :=
  B ⊆ C ∧
  (∀ σ ∈ pool P, ∀ τ ∈ pool P, ∀ p ∈ P.P, ∀ q ∈ P.P, ∀ r ∈ P.P,
    ZFSet.pair σ p ∈ C → ZFSet.pair τ q ∈ C → P.Le r p → P.Le r q →
      ∀ μ ∈ pool P, μ = σ ∪ τ → ZFSet.pair μ r ∈ C) ∧
  (∀ σ ∈ pool P, ∀ p ∈ P.P, ∀ j ∈ ZFSet.omega, ∀ τ ∈ pool P,
    Translate.Rel P (apply A.code j) σ τ →
      (ZFSet.pair σ p ∈ C ↔ ZFSet.pair τ (apply (apply A.code j) p) ∈ C)) ∧
  ∀ σ ∈ pool P, ∀ p ∈ P.P, ∀ r ∈ P.P, ∀ m ∈ ZFSet.omega, ZFSet.pair σ p ∈ C → P.Le r p →
    (∀ j ∈ ZFSet.omega, m ∈ j → P.Le r (apply (apply A.code j) p)) →
    ∀ τ ∈ pool P, τ = tail A σ m → ZFSet.pair τ r ∈ C

theorem def_closed (hB : B ∈ V) : Definable1 V (Closed A B) := by
  have hP := P.P_mem
  have hc := A.mem
  have hw : ZFSet.omega ∈ V := omega_mem
  have ht := pool_mem P
  unfold Closed
  zfdef [def_union V, Translate.def_rel P, def_tail A, definable_le P]

/-- The least table satisfying the rules. -/
def generated (B : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∀ C ∈ V, Closed A B C → z ∈ C) (bound P)

theorem generated_mem (hB : B ∈ V) : generated A B ∈ V :=
  sep_mem_of_definable (by zfdef [def_closed A hB]) (bound_mem P)

theorem generated_name (B : ZFSet.{u}) : IsName P.P (generated A B) := by
  refine isName_iff.2 fun z hz ↦ ?_
  obtain ⟨σ, hs, p, hp, rfl⟩ := ZFSet.mem_prod.1 (ZFSet.sep_subset hz)
  exact ⟨σ, p, rfl, hp, name hs⟩

theorem mem_generated : ZFSet.pair σ p ∈ generated A B ↔
    (σ ∈ pool P ∧ p ∈ P.P) ∧ ∀ C ∈ V, Closed A B C → ZFSet.pair σ p ∈ C := by
  rw [generated, ZFSet.mem_sep, bound, ZFSet.pair_mem_prod]

theorem seeds (h : B ⊆ bound P) : B ⊆ generated A B :=
  fun _ hz ↦ ZFSet.mem_sep.2 ⟨h hz, fun _ _ hc ↦ hc.1 hz⟩

theorem merge (hs : ZFSet.pair σ p ∈ generated A B)
    (ht : ZFSet.pair τ q ∈ generated A B) (hp : P.Le r p) (hq : P.Le r q) :
    ZFSet.pair (σ ∪ τ) r ∈ generated A B := by
  obtain ⟨⟨hσ, hpp⟩, hs⟩ := (mem_generated A).1 hs
  obtain ⟨⟨hτ, hqq⟩, ht⟩ := (mem_generated A).1 ht
  have hu := union hσ hτ
  refine (mem_generated A).2 ⟨⟨hu, hp.mem_left⟩, fun C hC hc ↦ ?_⟩
  exact hc.2.1 σ hσ τ hτ p hpp q hqq r hp.mem_left (hs C hC hc) (ht C hC hc) hp hq _ hu rfl

theorem translate_iff (hσ : σ ∈ pool P) (hp : p ∈ P.P) (n : ℕ) :
    ZFSet.pair σ p ∈ generated A B ↔
      ZFSet.pair ((A.move n).autName σ) (apply (A.move n).fn p) ∈ generated A B := by
  have ht := move (A.move n) hσ
  rw [mem_generated, mem_generated, and_iff_right (show σ ∈ pool P ∧ p ∈ P.P from ⟨hσ, hp⟩),
    and_iff_right (And.intro ht ((A.move n).apply_mem_P hp))]
  refine forall_congr' fun C ↦ forall_congr' fun _ ↦ forall_congr' fun hc ↦ ?_
  have he := hc.2.2.1 σ hσ p hp _ (zfNat_mem_omega n) _ ht
  rw [A.at_nat] at he
  exact he (Translate.exists_rel (A.move n).toCompleteEmbedding (trans (pool_mem P) hσ))

theorem add_tail (hs : ZFSet.pair σ p ∈ generated A B) (hp : P.Le r p)
    (k : ℕ) (he : ∀ n > k, P.Le r (apply (A.move n).fn p)) :
    ZFSet.pair (tail A σ (zfNat k)) r ∈ generated A B := by
  obtain ⟨⟨hσ, hpp⟩, hs⟩ := (mem_generated A).1 hs
  have ht := tail_mem A (trans (pool_mem P) hσ) (zfNat_mem k)
  refine (mem_generated A).2 ⟨⟨ht, hp.mem_left⟩, fun C hC hc ↦ ?_⟩
  refine hc.2.2.2 σ hσ p hpp r hp.mem_left _ (zfNat_mem_omega k) (hs C hC hc) hp ?_ _ ht rfl
  intro j hj hkj
  obtain ⟨n, rfl⟩ := mem_omega_iff.1 hj
  rw [A.at_nat]
  exact he n (zfNat_mem_iff.1 hkj)

theorem invariant (B : ZFSet.{u}) (n : ℕ) : (A.move n).autName (generated A B) = generated A B := by
  let π := A.move n
  ext z
  rw [PosetAutomorphism.autName, CompleteEmbedding.mem_mapName]
  constructor
  · rintro ⟨σ, p, h, hp, rfl⟩
    exact (translate_iff A ((mem_generated A).1 h).1.1 hp n).1 h
  intro hz
  obtain ⟨σ, hσ, p, hp, rfl⟩ := ZFSet.mem_prod.1 (ZFSet.sep_subset hz)
  have he := translate_iff (B := B) A (move π.symm hσ) (π.symm.apply_mem_P hp) n
  have h1 : (A.move n).autName (π.symm.autName σ) = σ := π.autName_autName_symm (name hσ)
  have h2 : apply (A.move n).fn (apply π.symm.fn p) = p := π.apply_apply_symm hp
  rw [h1, h2] at he
  exact ⟨_, _, he.2 hz, π.symm.apply_mem_P hp, by
    change _ = ZFSet.pair (π.autName _) (apply π.fn _)
    rw [π.autName_autName_symm (name hσ), π.apply_apply_symm hp]⟩

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Promises
