/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Forcing.TowerQSet.Poset
public import TopologyByExample.Forcing.TowerQSet.Narrow
import all TopologyByExample.Forcing.HechlerIteration.Ground
import all TopologyByExample.Forcing.HechlerQSet.Poset

/-!
# The growth sets in Dow's forcing

In the single-step version of Dow's forcing (*On compact separable radial spaces*, 1997),
each forbidden set meets every growth set in only finitely many points. We use the
finite-sequence presentation of HechlerQSet and the copy lemmas of TowerQSet.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Dow

open TransitiveModel Hechler Avoid

variable {N : Set ZFSet.{u}} [TransitiveModel N] {O B φ ψ : ZFSet.{u}}

/-- At every node the forbidden values are almost disjoint from every growth set. -/
@[expose] def Sparse (p w O B φ : ZFSet.{u}) : Prop :=
  ∀ t ∈ p, ∀ i ∈ O, ¬ ∀ m ∈ w, ∃ k ∈ w, m ∈ k ∧ ZFSet.pair i k ∈ B ∧ ZFSet.pair t k ∈ φ

/-- A bounded definition for the assignments. -/
theorem delta_sparse (p w O B φ : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Sparse (ρ p) (ρ w) (ρ O) (ρ B) (ρ φ)) :=
  PureDelta0.ball p (PureDelta0.ball (O + 1) (delta0_often (w + 2)
    ((PureDelta0.pair_mem 2 0 (B + 4)).and (PureDelta0.pair_mem 3 0 (φ + 4)))).not)

/-- The assignments for the family coded by the sections of `B`. -/
@[expose] noncomputable def blocks (N : Set ZFSet.{u}) [TransitiveModel N] (O B : ZFSet.{u}) :=
  ZFSet.sep (Sparse FS ZFSet.omega O B) (powersetIn N (ZFSet.prod FS ZFSet.omega))

/-- The assignments form a set of the model. -/
theorem blocks_mem (hO : O ∈ N) (hB : B ∈ N) : blocks N O B ∈ N :=
  sep_mem_of_definable (((delta_sparse 1 2 3 4 0).toDefinable1 (M := N)
    [FS, ZFSet.omega, O, B] (by simp [FS_mem, omega_mem, hO, hB])).of_iff fun _ _ ↦ Iff.rfl)
      (powersetIn_mem (prod_mem FS_mem omega_mem))

/-- Membership in the set of assignments. -/
theorem mem_blocks : φ ∈ blocks N O B ↔ φ ∈ N ∧ φ ⊆ ZFSet.prod FS ZFSet.omega ∧
    ∀ t ∈ FS.{u}, ∀ i ∈ O, ¬ Often fun k ↦ ZFSet.pair i k ∈ B ∧ ZFSet.pair t k ∈ φ := by
  rw [blocks, ZFSet.mem_sep, mem_powersetIn (prod_mem FS_mem omega_mem), and_assoc]
  rfl

/-- The empty assignment is allowed. -/
theorem empty_blocks : ∅ ∈ blocks N O B :=
  mem_blocks.mpr ⟨empty_mem N, ZFSet.empty_subset _, fun _ _ _ _ h ↦
    let ⟨_, _, _, _, h⟩ := h _ ZFSet.omega_zero
    ZFSet.notMem_empty _ h⟩

/-- Two assignments can be combined at the same stem. -/
theorem union_blocks (hφ : φ ∈ blocks N O B) (hψ : ψ ∈ blocks N O B) :
    φ ∪ ψ ∈ blocks N O B := by
  obtain ⟨hφN, hs, h⟩ := mem_blocks.mp hφ
  obtain ⟨hψN, hs', h'⟩ := mem_blocks.mp hψ
  refine mem_blocks.mpr ⟨union_mem hφN hψN, fun z hz ↦
    (ZFSet.mem_union.mp hz).elim (hs ·) (hs' ·), fun t ht i hi ho ↦ ?_⟩
  exact (often_or (ho.mono fun _ _ hk ↦
    (ZFSet.mem_union.mp hk.2).imp (And.intro hk.1) (And.intro hk.1))).elim
    (h t ht i hi) (h' t ht i hi)

/-- Every earlier growth set lies almost entirely in each later test set. -/
@[expose] def Traces (O B A : ZFSet.{u}) : Prop :=
  ∀ i ∈ O, ∀ j ∈ O, i ∈ j → ¬ Often fun k ↦ ZFSet.pair i k ∈ B ∧ ZFSet.pair j k ∉ A

end TopologyByExample.Forcing.Dow
