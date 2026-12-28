/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Countable
import TopologyByExample.Forcing.Iteration.FiniteSupport.Generic
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Increasing unbounded families of functions

A family of relations between natural numbers is a set `B` of triples: the member with index `ξ`
consists of the pairs `(n, v)` with `(ξ, (n, v)) ∈ B`. If `B` comes from functions `f_ξ` then
`(n, v)` belongs to the member `ξ` if `v ≤ f_ξ n`.

* `CanjarIteration.Hits`: a relation meets a member of the family at arbitrarily large arguments.
* `CanjarIteration.Unbounded`: each total relation of the model hits some member.
* `CanjarIteration.Increasing`: the family increases modulo finite sets.
* `CanjarIteration.exists_uniform`: if countable sets of indices are bounded, then all late members
  are hit by countably many relations each of which hits some member.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CanjarIteration

open TransitiveModel

/-- The member `ξ` of the family is hit at arbitrarily large arguments by a relation. -/
def Hits (B ξ : ZFSet.{u}) (P : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, m ⊆ n ∧ ∃ v ∈ ZFSet.omega.{u},
    P n v ∧ ZFSet.pair ξ (ZFSet.pair n v) ∈ B

/-- No single relation of the model eventually escapes all the sections of `B`. -/
def Unbounded (N : Set ZFSet.{u}) (O B : ZFSet.{u}) : Prop :=
  ∀ D ∈ N, (∀ n ∈ ZFSet.omega, ∃ v ∈ ZFSet.omega, ZFSet.pair n v ∈ D) →
    ∃ ξ ∈ O, ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ⊆ n ∧ ∃ v ∈ ZFSet.omega,
      ZFSet.pair n v ∈ D ∧ ZFSet.pair ξ (ZFSet.pair n v) ∈ B

/-- The family increases modulo finite sets. -/
def Increasing (O B : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ O, ∀ η ∈ O, ξ ∈ η → ∃ m ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, m ⊆ n →
    ∀ v, ZFSet.pair ξ (ZFSet.pair n v) ∈ B → ZFSet.pair η (ZFSet.pair n v) ∈ B

/-- A relation which contains a hitting one is hitting. -/
theorem Hits.mono {B ξ : ZFSet.{u}} {P Q : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : Hits B ξ P) (hPQ : ∀ n ∈ ZFSet.omega.{u}, ∀ v ∈ ZFSet.omega.{u}, P n v → Q n v) :
    Hits B ξ Q := fun m hm ↦
  let ⟨n, hn, hmn, v, hv, hP, hB⟩ := h m hm
  ⟨n, hn, hmn, v, hv, hPQ n hn v hv hP, hB⟩

/-- Later members of the family are hit too. -/
theorem Hits.up {O B ξ η : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hB : Increasing O B) (hξ : ξ ∈ O) (hη : η ∈ O) (hlt : ξ ∈ η) (h : Hits B ξ P) :
    Hits B η P := by
  intro m hm
  obtain ⟨k, hk, hkB⟩ := hB ξ hξ η hη hlt
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨n, hn, hmn, v, hv, hP, h⟩ := h _ (zfNat_mem_omega (max a b))
  exact ⟨n, hn, fun x hx ↦ hmn (zfNat_subset_iff.mpr (le_max_left a b) hx), v, hv, hP,
    hkB n hn (fun x hx ↦ hmn (zfNat_subset_iff.mpr (le_max_right a b) hx)) v h⟩

/-- One member of the family is hit by countably many relations. -/
theorem exists_uniform {N : Set ZFSet.{u}} [TransitiveModel N] {O B S W : ZFSet.{u}}
    (hB : B ∈ N) (hO : O ∈ N)
    (hreg : ∀ K ∈ N, IsCountableIn N K → K ⊆ O → ∃ β ∈ O, K ⊆ β) (hinc : Increasing O B)
    (hS : S ∈ N) (hSc : IsCountableIn N S) (hW : W ∈ N) (h : ∀ γ ∈ S, ∃ ξ ∈ O,
      Hits B ξ fun n v ↦ ZFSet.pair γ (ZFSet.pair n v) ∈ W) :
    ∃ β ∈ O, ∀ η ∈ O, β ⊆ η → ∀ γ ∈ S,
      Hits B η fun n v ↦ ZFSet.pair γ (ZFSet.pair n v) ∈ W := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨β, hβ, hs⟩ := exists_bound_of_definable hO hω hreg hS hSc
    (R := fun γ ξ ↦ ξ ∈ O ∧ Hits B ξ fun n v ↦ ZFSet.pair γ (ZFSet.pair n v) ∈ W)
    (by unfold Hits; zfdef) fun γ hγ ↦ (h γ hγ).imp fun ξ hξ ↦ ⟨hξ.1, hξ⟩
  refine ⟨β, hβ, fun η hη hle γ hγ ↦ ?_⟩
  obtain ⟨ξ, hξ, hξO, h⟩ := hs γ hγ
  exact h.up hinc hξO hη (hle hξ)

end TopologyByExample.Forcing.CanjarIteration
