/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Preservation.Agreement
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Extensions preserving the reals

Separate the comparison from applications to particular forcing notions.
A short-sequence comparison implies all three fields in ZF.

The original proofs come from `JointProfiles.Keep` and `UltrafilterTower.PPointTower`,
written by Claude (Anthropic's AI model) under the direction of David R. MacIver.
This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The model `N` contains `M`, with the same functions from `ω` to `ω` and the same `ω₁`. -/
structure SameReals (M N : Set ZFSet.{u}) [TransitiveZF M] [TransitiveZF N] : Prop where
  subset : M ⊆ N
  funs : omegaFunsIn N = omegaFunsIn M
  aleph1 : aleph1In N = aleph1In M

section

variable {M N K : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N] [TransitiveZF K]

theorem SameReals.trans (h : SameReals M N) (k : SameReals N K) : SameReals M K :=
  ⟨h.subset.trans k.subset, k.funs.trans h.funs, k.aleph1.trans h.aleph1⟩

/-- An extension with the same functions from `ω` to `ω` has the same subsets of `ω`. -/
theorem SameReals.mem_of_subset (h : SameReals M N) {X : ZFSet.{u}} (hX : X ∈ N)
    (hXω : X ⊆ ZFSet.omega) : X ∈ M := by
  have h1 : insert ∅ (∅ : ZFSet.{u}) ∈ ZFSet.omega := ZFSet.omega_succ ZFSet.omega_zero
  have hw : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  have hw' : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1N := TransitiveModel.trans hw h1
  have h1M := TransitiveModel.trans hw' h1
  have h0N := TransitiveModel.trans hw ZFSet.omega_zero
  let f := ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega, (n ∈ X ∧ z = ZFSet.pair n (insert ∅ ∅)) ∨
    (n ∉ X ∧ z = ZFSet.pair n ∅)) (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hf : f ∈ omegaFunsIn N := by
    refine mem_omegaFunsIn.mpr ⟨sep_mem_of_definable (by zfdef) (TransitiveModel.prod_mem hw hw),
      ZFSet.sep_subset, fun n hn ↦ ?_⟩
    by_cases hnX : n ∈ X
    · refine ⟨insert ∅ ∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, h1⟩, n, hn,
        .inl ⟨hnX, rfl⟩⟩, fun y hy ↦ ?_⟩
      obtain ⟨-, m, -, ⟨-, hz⟩ | ⟨hm, hz⟩⟩ := ZFSet.mem_sep.mp hy
      · exact (ZFSet.pair_inj.mp hz).2
      · exact (hm ((ZFSet.pair_inj.mp hz).1 ▸ hnX)).elim
    · refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.omega_zero⟩, n, hn,
        .inr ⟨hnX, rfl⟩⟩, fun y hy ↦ ?_⟩
      obtain ⟨-, m, -, ⟨hm, hz⟩ | ⟨-, hz⟩⟩ := ZFSet.mem_sep.mp hy
      · exact (hnX ((ZFSet.pair_inj.mp hz).1 ▸ hm)).elim
      · exact (ZFSet.pair_inj.mp hz).2
  have hfM : f ∈ M := (mem_omegaFunsIn.mp (h.funs ▸ hf)).1
  have he : X = ZFSet.sep (fun n ↦ ZFSet.pair n (insert ∅ ∅) ∈ f) ZFSet.omega := by
    ext n
    refine ⟨fun hn ↦ ZFSet.mem_sep.mpr ⟨hXω hn, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hXω hn, h1⟩, n, hXω hn, .inl ⟨hn, rfl⟩⟩⟩, fun hn ↦ ?_⟩
    obtain ⟨-, m, -, ⟨hm, hz⟩ | ⟨-, hz⟩⟩ := ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hn).2
    · exact (ZFSet.pair_inj.mp hz).1.symm ▸ hm
    · have hs := ZFSet.mem_insert (∅ : ZFSet.{u}) ∅
      rw [(ZFSet.pair_inj.mp hz).2] at hs
      exact (ZFSet.notMem_empty ∅ hs).elim
  rw [he]
  exact sep_mem_of_definable (by zfdef) hw'

theorem Agreement.sameReals (e : Agreement M N) : SameReals M N :=
  ⟨e.subset, e.naturals.functions omega_mem, e.aleph1⟩

end

end TopologyByExample.Forcing
