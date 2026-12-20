/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Fault

/-!
# Coding finite families and threshold functions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerApprox

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {U V B l m : ZFSet.{u}}

/-- Encode a nonempty finite family by the rows of one relation, and a
threshold function by its graph. A fault implies failure of approximation. -/
theorem exists_code (hb : B ∈ N) (_hsub : B ⊆ powersetIn N ZFSet.omega)
    (hne : B ≠ ∅) (hfin : IsFiniteIn N B) (hm : m ∈ omegaFunsIn N) :
    ∃ U ∈ N, ∃ V ∈ N, ∃ l ∈ ZFSet.omega, l ≠ ∅ ∧
      U ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧ V ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧
      ∀ i ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ∀ z, Fault U V l i k z →
        apply m k ∈ i ∧ ¬ ∃ y ∈ B, ∀ j ∈ k, (j ∈ z ↔ j ∈ y) := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨n, e, he, -, hf, hs⟩ := hfin
  let l := zfNat.{u} n
  have hl : l ∈ ZFSet.omega := zfNat_mem_omega _
  have hl0 : l ≠ ∅ := by
    obtain ⟨y, hy⟩ := (ZFSet.eq_empty_or_nonempty B).resolve_left hne
    obtain ⟨a, ha, -⟩ := hs y hy
    exact fun h ↦ ZFSet.notMem_empty a (h ▸ (show a ∈ l from ha))
  let P (a j) := ∃ y ∈ B, ZFSet.pair a y ∈ e ∧ j ∈ y
  have hP : Definable2 N P := DefinablePred.bex_const trans hb
    (((Delta0Pred.pair_mem_const trans nonempty he 1 0).and
      (Delta0Pred.mem nonempty 2 0)).toDefinable)
  let U := ZFSet.pairSep P l ZFSet.omega
  have hu : U ∈ N := pairSep_mem hP (trans hw hl) hw
  obtain ⟨hm, hmf⟩ := mem_omegaFunsIn.mp hm
  refine ⟨U, hu, m, hm, l, hl, hl0, ?_, hmf.1, fun i _ k hk z h ↦ ?_⟩
  · intro t ht
    obtain ⟨a, ha, j, hj, rfl, -⟩ := ZFSet.mem_pairSep.mp ht
    exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hl ha, hj⟩
  constructor
  · rcases h.1 with ⟨b, hb, hkb⟩ | hd
    · rwa [apply_eq_of_mem (isFunction_of_isFunc hmf) hkb]
    exact (hd _ (apply_mem_codomain hmf hk) (pair_apply_mem (isFunction_of_isFunc hmf)
      ((dom_eq_of_isFunc hmf).symm ▸ hk))).elim
  rintro ⟨y, hy, hyz⟩
  obtain ⟨a, ha, hay⟩ := hs y hy
  refine h.2 ⟨a, ha, fun j hj ↦ (hyz j hj).trans ?_⟩
  constructor
  · exact fun h ↦ ZFSet.mem_pairSep.mpr
      ⟨a, ha, j, isOrdinal_omega.isTransitive _ hk hj, rfl, y, hy, hay, h⟩
  intro h
  obtain ⟨a', _, j', _, heq, y', _, hay', hj'⟩ := ZFSet.mem_pairSep.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  rwa [(isFunction_of_isFunc hf).2 _ _ _ hay hay']

end TopologyByExample.Forcing.MillerApprox
