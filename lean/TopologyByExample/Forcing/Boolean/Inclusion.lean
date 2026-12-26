/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer006

/-!
# Constructing a forcing order from a definable relation

Use `ForcingPoset.ofRelation` for an arbitrary preordering on an internal
carrier with a specified weakest condition. For sets ordered by inclusion
and partial functions ordered by extension only the bound is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open TransitiveModel


variable {V : Set ZFSet.{u}} [TransitiveModel V] {A o p q : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

theorem mem_relation :
    ZFSet.pair p q ∈ ZFSet.pairSep R A A ↔ p ∈ A ∧ q ∈ A ∧ R p q := by
  rw [ZFSet.mem_pairSep]
  refine ⟨?_, fun ⟨hp, hq, h⟩ ↦ ⟨_, hp, _, hq, rfl, h⟩⟩
  rintro ⟨a, ha, b, hb, e, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
  exact ⟨ha, hb, h⟩

/-- Package a definable preorder, with stronger conditions on the left. -/
def ofRelation (ha : A ∈ V) (ho : o ∈ A) (hr : Definable2 V R)
    (refl : ∀ ⦃p⦄, p ∈ A → R p p)
    (step : ∀ ⦃p q r⦄, p ∈ A → q ∈ A → r ∈ A → R p q → R q r → R p r)
    (top : ∀ ⦃p⦄, p ∈ A → R p o) : ForcingPoset V where
  P := A
  one := o
  le := ZFSet.pairSep R A A
  P_mem := ha
  le_mem := pairSep_mem hr ha ha
  one_mem := trans ha ho
  one_mem_P := ho
  le_subset := by
    intro z hz
    obtain ⟨p, hp, q, hq, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩
  le_refl _ hp := mem_relation.mpr ⟨hp, hp, refl hp⟩
  le_trans := by
    intro p q r h k
    obtain ⟨hp, hq, hpq⟩ := mem_relation.mp h
    obtain ⟨-, hr, hqr⟩ := mem_relation.mp k
    exact mem_relation.mpr ⟨hp, hr, step hp hq hr hpq hqr⟩
  le_one _ hp := mem_relation.mpr ⟨hp, ho, top hp⟩

/-- Forcing by subsets of a fixed set. -/
def ofInclusion (ha : A ∈ V) (ho : o ∈ A) (h : ∀ ⦃p⦄, p ∈ A → p ⊆ o) : ForcingPoset V :=
  ofRelation (R := fun p q ↦ p ⊆ q) ha ho
    (Delta0Pred.subset TransitiveModel.trans TransitiveModel.nonempty 0 1).toDefinable
    (fun _ _ _ hp ↦ hp) (fun _ _ _ _ _ _ hp hq _ hx ↦ hq (hp hx)) h

theorem ofInclusion_le {ha : A ∈ V} {ho : o ∈ A} {h : ∀ ⦃p⦄, p ∈ A → p ⊆ o} :
    (ofInclusion ha ho h).Le p q ↔ p ∈ A ∧ q ∈ A ∧ p ⊆ q :=
  mem_relation

/-- Forcing by extensions of partial data, with the empty condition as top. -/
def ofExtension (ha : A ∈ V) (ho : ∅ ∈ A) : ForcingPoset V :=
  ofRelation (R := fun p q ↦ q ⊆ p) ha ho
    (Delta0Pred.subset TransitiveModel.trans TransitiveModel.nonempty 1 0).toDefinable
    (fun _ _ _ hp ↦ hp) (fun _ _ _ _ _ _ hp hq _ hx ↦ hp (hq hx)) (fun _ _ ↦ ZFSet.empty_subset _)

theorem ofExtension_le {ha : A ∈ V} {ho : ∅ ∈ A} :
    (ofExtension ha ho).Le p q ↔ p ∈ A ∧ q ∈ A ∧ q ⊆ p :=
  mem_relation

end TopologyByExample.Forcing.ForcingPoset
