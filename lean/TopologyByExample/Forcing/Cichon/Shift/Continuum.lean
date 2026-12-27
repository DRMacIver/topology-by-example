/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Collapse.Aleph
public import TopologyByExample.Forcing.Cichon.Families.Continuum

/-!
# The ground continuum and its successors

The collapse of the ambient powerset contains exactly the subsets
of the naturals in the ground model. The same comparison identifies
each of the finite cardinal successors of the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet Filter Cardinal

namespace Hull

variable (s : Hull.{u}) {x y : ZFSet.{u}}

theorem subset_iff (hx : x ∈ s.carrier) (hy : y ∈ s.carrier) :
    s.π x ⊆ s.π y ↔ x ⊆ y :=
  s.delta (PureDelta0.subset 0 1) (envCons x fun _ => y)
    (by rintro (_ | n) <;> [exact hx; exact hy])

theorem powerset (hx : x ∈ s.carrier) :
    s.π (ZFSet.powerset x) = TransitiveModel.powersetIn s.model.carrier (s.π x) := by
  ext y
  rw [s.mem, TransitiveModel.mem_powersetIn (s.mem_model hx)]
  constructor
  · rintro ⟨a, ha, he, rfl⟩
    exact ⟨s.mem_model ha, (s.subset_iff ha hx).mpr (mem_powerset.mp he)⟩
  · rintro ⟨⟨a, ha, rfl⟩, he⟩
    exact ⟨a, ha, mem_powerset.mpr ((s.subset_iff ha hx).mp he), rfl⟩

theorem continuum (hc : (𝔠 : Cardinal.{u}).ord.toZFSet ∈ s.carrier)
    (hp : ZFSet.powerset ZFSet.omega ∈ s.carrier) :
    ContinuumIn s.model.carrier (s.size 𝔠) := by
  have he : s.π (ZFSet.powerset ZFSet.omega) =
      TransitiveModel.powersetIn s.model.carrier ZFSet.omega := by
    rw [s.powerset s.omega_mem, s.omega]
  refine ⟨s.mem_model hc, s.cardinal hc, ?_, ?_⟩
  · rw [← he, size, s.injection_iff hc hp, hasInjectionIn_univ_iff, card_powerset_omega,
      Ordinal.card_toZFSet, card_ord]
  · rw [← he, size, s.injection_iff hp hc, hasInjectionIn_univ_iff, card_powerset_omega,
      Ordinal.card_toZFSet, card_ord]

theorem successor {κ : Cardinal.{u}} (h : κ.ord.toZFSet ∈ s.carrier)
    (h' : (Order.succ κ).ord.toZFSet ∈ s.carrier) :
    s.size (Order.succ κ) = cardSuccIn s.model.carrier (s.size κ) := by
  have he : cardSuccIn Set.univ κ.ord.toZFSet = (Order.succ κ).ord.toZFSet := by
    rw [cardSuccIn_univ, Ordinal.card_toZFSet, card_ord]
  rw [size, size, ← he, s.cardSucc h (he.symm ▸ h')]

end Hull

theorem eventually_continuum :
    ∀ᶠ s in hulls.{u}, (𝔠 : Cardinal.{u}).ord.toZFSet ∈ s.carrier ∧
      ContinuumIn s.model.carrier (s.size 𝔠) ∧ omega ∈ s.size 𝔠 := by
  filter_upwards [eventually_mem (𝔠 : Cardinal.{u}).ord.toZFSet,
    eventually_mem (ZFSet.powerset (omega : ZFSet.{u}))] with s hc hp
  refine ⟨hc, s.continuum hc hp, ?_⟩
  rw [← s.omega, Hull.size, s.mem_iff s.omega_mem, ← alephNatIn_zero (M := Set.univ),
    alephNatIn_univ, Ordinal.toZFSet_mem_toZFSet_iff, lt_ord, Ordinal.card_omega,
    Nat.cast_zero, aleph_zero]
  exact aleph0_lt_continuum

theorem eventually_successors (κ : Cardinal.{u}) :
    ∀ᶠ s in hulls.{u}, ∀ n : ℕ, s.size (Order.succ^[n] κ) =
      (cardSuccIn s.model.carrier)^[n] (s.size κ) := by
  filter_upwards [eventually_countable_forall.mpr fun n : ℕ =>
    eventually_mem (Order.succ^[n] κ).ord.toZFSet] with s hs n
  induction n with
  | zero => rfl
  | succ n ih =>
    have hh := hs (n + 1)
    rw [Function.iterate_succ_apply'] at hh
    rw [Function.iterate_succ_apply', s.successor (hs n) hh, ih, Function.iterate_succ_apply']

end TopologyByExample.Forcing.Reflection
