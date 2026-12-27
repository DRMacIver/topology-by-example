/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Reach
public import TopologyByExample.Forcing.Capture.Frame.Base.Stored
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.MartinAxiom.Hechler
public import TopologyByExample.Forcing.MartinAxiom.SouslinTrees
public import TopologyByExample.Forcing.MartinAxiom.Towers
public import TopologyByExample.Forcing.MartinAxiom.Unions
import TopologyByExample.Forcing.Cardinals.Finite

/-!
# Families of finite sets in a transitive model

All finite subsets of a set in a transitive model are present in the model.
A countable supply of elements thus gives a countable supply of finite sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S B : ZFSet.{u}}

variable {A t : ZFSet.{u}}

/-- The set of all finite subsets. -/
def pool (A : ZFSet.{u}) := ZFSet.sep (fun t ↦ {x | x ∈ t}.Finite) A.powerset

theorem mem_pool : t ∈ pool A ↔ Small A t := by
  rw [pool, ZFSet.mem_sep, ZFSet.mem_powerset, and_comm]
  rfl

theorem pool_mem (ha : A ∈ V) : pool A ∈ V := by
  have he : pool A = ZFSet.sep (IsFiniteIn V) (powersetIn V A) := by
    ext t
    rw [mem_pool, ZFSet.mem_sep, mem_powersetIn ha]
    constructor
    · intro h
      obtain ⟨s, hs, he⟩ := finite_mem (V := V) h.1 (fun _ hx ↦ trans ha (h.2 hx))
      have ht : t ∈ V := (show s = t from ZFSet.ext he) ▸ hs
      exact ⟨⟨ht, h.2⟩, isFiniteIn_of_finite ht h.1⟩
    · exact fun h ↦ ⟨IsFiniteIn.finite h.2, h.1.2⟩
  rw [he]
  exact sep_mem_of_definable definable1_isFiniteIn (powersetIn_mem ha)

/-- A finite subset is coded by a finite sequence of elements. -/
theorem pool_le (ha : A ∈ V) : HasInjectionIn V (pool A) (finSeqs A) := by
  let R (t s : ZFSet.{u}) := ∀ x ∈ A, x ∈ t ↔ ∃ i ∈ ZFSet.omega, ZFSet.pair i x ∈ s
  have hω := omega_mem (M := V)
  have hr : Definable2 V R := by unfold R; zfdef
  have hp := pool_mem ha
  have he (t) (ht : t ∈ pool A) : ∃ s ∈ finSeqs A, R t s := by
    have h := mem_pool.mp ht
    obtain ⟨n, s, _, _, hf, hs⟩ := isFiniteIn_of_finite (trans hp ht) h.1
    refine ⟨s, mem_finSeqs.mpr ⟨_, zfNat_mem_omega n, ?_, hf.2⟩, fun x _ ↦ ?_⟩
    · intro z hz
      obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hi, h.2 hx⟩
    · refine ⟨fun hx ↦ ?_, fun ⟨i, _, hi⟩ ↦ (ZFSet.pair_mem_prod.mp (hf.1 hi)).2⟩
      obtain ⟨i, hi, hix⟩ := hs x hx
      exact ⟨i, isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi, hix⟩
  obtain ⟨f, hf, hff, hfr⟩ := exists_selector_of_definable hp (finSeqs_mem_of_mem ha) hr he
  refine ⟨f, hf, hff, ?_⟩
  intro a ha b hb s _ has hbs
  have h₁ := hfr a ha
  have h₂ := hfr b hb
  rw [apply_eq_of_mem (isFunction_of_isFunc hff) has] at h₁
  rw [apply_eq_of_mem (isFunction_of_isFunc hff) hbs] at h₂
  ext x
  by_cases hx : x ∈ A
  · exact (h₁ x hx).trans (h₂ x hx).symm
  exact iff_of_false (fun h ↦ hx ((mem_pool.mp ha).2 h)) (fun h ↦ hx ((mem_pool.mp hb).2 h))

theorem pool_countable (ha : A ∈ V) (hc : IsCountableIn V A) : IsCountableIn V (pool A) :=
  hasInjectionIn_trans (pool_mem ha) (finSeqs_mem_of_mem ha) omega_mem (pool_le ha)
    (hasInjectionIn_trans (finSeqs_mem_of_mem ha) (finSeqs_mem_of_mem omega_mem) omega_mem
      (hasInjectionIn_finSeqs_map ha omega_mem hc) isCountableIn_finSeqs_omega)

/-- A set of finite configurations is a test whenever the elements may be chosen
from a fixed internal countable set of configurations. -/
theorem pool_test (hs : Stored V S B) (h : Algebra S B) (ha : A ∈ V)
    (hc : IsCountableIn V A) (hsub : A ⊆ S) : pool A ∈ B := by
  refine hs.countable h (pool_mem ha) (pool_countable ha hc) fun t ht ↦ ?_
  have hp := mem_pool.mp ht
  exact h.finite hp.1 fun _ hz ↦ hsub (hp.2 hz)

end TopologyByExample.Forcing.CaptureSmall
