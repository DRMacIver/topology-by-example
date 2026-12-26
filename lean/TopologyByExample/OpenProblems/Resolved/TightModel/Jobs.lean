/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Fuse

/-!
# Combining countably many independent requirements

Each family can have its own index set. A separate visit to the state
space is used for each demand.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S : System V}
  {θ K L h U p q a b t w : ZFSet.{u}}
  {W : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {X Y : ZFSet.{u} → Prop}

/-- A specification for the union obtained by visiting countably many tasks. -/
def Achievable (S : System V) (K h U : ZFSet.{u}) (X : ZFSet.{u} → Prop) : Prop :=
  ∃ W R, Tasks S K h U W R ∧ ∀ z, (∀ i ∈ W, Attains S K h U z (R i)) → X z

/-- Combine two schedules by using distinct tags for their tasks. -/
theorem Achievable.and (hX : Achievable S K h U X) (hY : Achievable S K h U Y) :
    Achievable S K h U (fun z ↦ X z ∧ Y z) := by
  obtain ⟨A, F, T, hx⟩ := hX
  obtain ⟨B, G, T', hy⟩ := hY
  have ha := T.mem
  have hb := T'.mem
  have h₀ : (∅ : ZFSet.{u}) ∈ V := empty_mem _
  have h₁ : ZFSet.omega.{u} ∈ V := omega_mem
  let W := ZFSet.prod A {∅} ∪ ZFSet.prod B {ZFSet.omega}
  let R (i p a : ZFSet.{u}) := (∃ j ∈ A, i = ZFSet.pair j ∅ ∧ F j p a) ∨
    ∃ j ∈ B, i = ZFSet.pair j ZFSet.omega ∧ G j p a
  have hw := prod_mem ha (singleton_mem h₀)
  have hw' := prod_mem hb (singleton_mem h₁)
  have hleft (j) (hj : j ∈ A) : ZFSet.pair j ∅ ∈ W :=
    ZFSet.mem_union.mpr (.inl (ZFSet.pair_mem_prod.mpr ⟨hj, ZFSet.mem_singleton.mpr rfl⟩))
  have hright (j) (hj : j ∈ B) : ZFSet.pair j ZFSet.omega ∈ W :=
    ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr ⟨hj, ZFSet.mem_singleton.mpr rfl⟩))
  obtain ⟨i, hi⟩ := T.start
  refine ⟨W, R, ⟨union_mem hw hw', isCountableIn_union hw hw'
    (isCountableIn_prod ha (singleton_mem h₀) T.count (isCountableIn_singleton h₀))
    (isCountableIn_prod hb (singleton_mem h₁) T'.count (isCountableIn_singleton h₁)),
    ⟨_, hleft i hi⟩, ?_, ?_⟩, ?_⟩
  · unfold R
    zfdef [T.formula, T'.formula]
  · intro w hn p hp a ha hpa
    rcases ZFSet.mem_union.mp hn with h | h
    · obtain ⟨j, hj, x, hx, rfl⟩ := ZFSet.mem_prod.mp h
      obtain rfl := ZFSet.mem_singleton.mp hx
      obtain ⟨q, hq, b, hb, hs, hu, hv, hr⟩ := T.advance j hj p hp a ha hpa
      exact ⟨q, hq, b, hb, hs, hu, hv, .inl ⟨j, hj, rfl, hr⟩⟩
    obtain ⟨j, hj, x, hx, rfl⟩ := ZFSet.mem_prod.mp h
    obtain rfl := ZFSet.mem_singleton.mp hx
    obtain ⟨q, hq, b, hb, hs, hu, hv, hr⟩ := T'.advance j hj p hp a ha hpa
    exact ⟨q, hq, b, hb, hs, hu, hv, .inr ⟨j, hj, rfl, hr⟩⟩
  intro z hz
  have hn : (∅ : ZFSet.{u}) ≠ ZFSet.omega := by
    intro he
    exact ZFSet.notMem_empty _ (he.symm ▸ ZFSet.omega_zero : (∅ : ZFSet.{u}) ∈ ∅)
  constructor
  · apply hx
    intro j hj x
    obtain ⟨p, hp, a, ha, hs, ht, hu, hr⟩ := hz _ (hleft j hj) x
    refine ⟨p, hp, a, ha, hs, ht, hu, ?_⟩
    rcases hr with ⟨k, -, he, h⟩ | ⟨k, -, he, -⟩
    · rwa [(ZFSet.pair_inj.mp he).1]
    exact (hn (ZFSet.pair_inj.mp he).2).elim
  apply hy
  intro j hj x
  obtain ⟨p, hp, a, ha, hs, ht, hu, hr⟩ := hz _ (hright j hj) x
  refine ⟨p, hp, a, ha, hs, ht, hu, ?_⟩
  rcases hr with ⟨k, -, he, -⟩ | ⟨k, -, he, h⟩
  · exact (hn (ZFSet.pair_inj.mp he).2.symm).elim
  rwa [(ZFSet.pair_inj.mp he).1]

/-- Apply the countable fusion theorem to an achievable specification. -/
theorem Frame.realize (B : Frame S θ K L h U) (hX : Achievable S K h U X)
    (hp : p ∈ side S K) :
    ∃ z ∈ V, IsCountableIn V z ∧ z ⊆ S.base ∧ p ⊆ z ∧ X z := by
  obtain ⟨W, R, T, hx⟩ := hX
  obtain ⟨z, hv, hc, hs, hz, ht⟩ := B.fuse T hp
  exact ⟨z, hv, hc, hs, hz, hx z ht⟩

end TopologyByExample.Forcing.TreePromises
