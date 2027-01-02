/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.Lifts
public import TopologyByExample.Forcing.BorelConjecture.CodedFunctions

/-!
# Eventual statements about the natural numbers of a transitive model

The filter `atOmega` lets the usual filter calculus handle finite exceptions inside
arguments about coded functions. Its eventual quantifier is equivalent to a bounded
formula on ω, suitable for separation and recursion in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open Filter TransitiveModel

/-- The tail filter on the coded natural numbers, the same in all transitive models. -/
@[expose] noncomputable def atOmega : Filter ZFSet.{u} := map zfNat atTop

instance : (atOmega.{u}).NeBot := by unfold atOmega; infer_instance

variable {P : ZFSet.{u} → Prop} {k p : ZFSet.{u}}

/-- Translate a filter statement to quantification over sets. -/
theorem eventually_atOmega : (∀ᶠ i in atOmega, P i) ↔
    ∃ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, k ∈ i → P i :=
  RandomAutomorphisms.eventually_iff_omega.symm

/-- An unbounded set of coded natural numbers meets every tail. -/
theorem frequently_atOmega : (∃ᶠ i in atOmega, P i) ↔
    ∀ k ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, k ∈ i ∧ P i := by
  change (¬ ∀ᶠ i in atOmega, ¬ P i) ↔ _
  rw [eventually_atOmega]
  push Not
  rfl

/-- The filter is concentrated on the natural numbers. -/
theorem eventually_mem_omega : ∀ᶠ i in atOmega.{u}, i ∈ ZFSet.omega :=
  eventually_atOmega.mpr ⟨∅, ZFSet.omega_zero, fun _ hi _ ↦ hi⟩

/-- Every fixed member of ω is eventually exceeded. -/
theorem eventually_above (hk : k ∈ ZFSet.omega) : ∀ᶠ i in atOmega, k ∈ i :=
  eventually_atOmega.mpr ⟨k, hk, fun _ _ h ↦ h⟩

/-- A function on ω preserves eventual statements if it eventually exceeds each bound. -/
theorem tendsto_atOmega (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega p)
    (h : ∀ k ∈ ZFSet.omega, ∀ᶠ n in atOmega, k ∈ apply p n) :
    Tendsto (apply p) atOmega atOmega := by
  refine tendsto_iff_forall_eventually_mem.mpr fun s hs ↦ ?_
  obtain ⟨k, hk, hs'⟩ := eventually_atOmega.mp hs
  filter_upwards [eventually_mem_omega, h k hk] with n hn hkn
  exact hs' _ (apply_mem_codomain hf hn) hkn

/-- A permutation of the coded natural numbers of order dividing two. -/
@[expose] def Involution (p : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, apply p (apply p n) = n

/-- Involutions preserve the tail filter. -/
theorem Involution.tendsto {M : Set ZFSet.{u}} [TransitiveModel M]
    (h : Involution p) (hp : p ∈ omegaFunsIn M) : Tendsto (apply p) atOmega atOmega := by
  obtain ⟨f, rfl, -⟩ := BorelIn.exists_code_in hp
  have hinv : Function.Involutive f := by
    intro i
    have he := h _ (zfNat_mem_omega i)
    rwa [BorelIn.apply_code, BorelIn.apply_code, zfNat_injective.eq_iff] at he
  have ht : Tendsto f atTop atTop := by
    rw [← Nat.cofinite_eq_atTop]
    exact hinv.injective.tendsto_cofinite
  refine tendsto_iff_forall_eventually_mem.mpr fun s hs ↦ ?_
  change ∀ᶠ n : ℕ in atTop, apply (BorelIn.code f) (zfNat n) ∈ s
  simp only [BorelIn.apply_code]
  exact ht.eventually (show ∀ᶠ n : ℕ in atTop, zfNat n ∈ s from hs)

end TopologyByExample.Forcing.Internal
