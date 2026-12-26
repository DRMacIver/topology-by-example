/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Requests

/-!
# Product requests from an elementary submodel

The uniform bound on failures and the successful extensions are chosen
inside the model. The finite omission used for a row can be chosen
after the height bound is known.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open PPointLimit PartitionTight PartitionForcing

/-- A bounded formula using only parameters from K. -/
def Internal (K : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ {s t}, BTerm K s → BTerm K t → BDef K (fun ρ ↦ R (s ρ) (t ρ))

/-- A bound on the length is expressed by quantifying inside the graph. -/
theorem dom_test {α x : ZFSet.{u}} : α ⊆ dom x ↔
    ∀ i ∈ α, ∃ p ∈ x, ∃ a ∈ p, ∃ y ∈ a, ZFSet.pair i y ∈ x := by
  constructor
  · intro h i hi
    obtain ⟨y, hy⟩ := mem_dom.mp (h hi)
    exact ⟨_, hy, _, ZFSet.mem_pair.mpr (.inr rfl), y, ZFSet.mem_pair.mpr (.inr rfl), hy⟩
  intro h i hi
  obtain ⟨_, -, _, -, y, hy⟩ := h _ hi
  exact mem_dom.mpr ⟨y, hy.2⟩

namespace Table

variable (D : Table V) {p q t a b z f u x y d g v r i : ZFSet.{u}}

variable {K θ E : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The parameters needed to apply bounded elementarity. -/
structure Present (K : ZFSet.{u}) : Prop where
  /-- The partial order. -/
  poset : D.forcing.poset.P ∈ K
  /-- The fixed tree. -/
  tree : D.T ∈ K
  /-- The ambient set of possible forbidden sets. -/
  sets : D.toScheme.sets ∈ K
  /-- The pattern and row table. -/
  rules : D.rules ∈ K

/-- Reflect the height bound. -/
theorem below (ht : IsBinarySouslinTreeIn V D.T) (H : Model V θ K) (h : D.Present K)
    (hu : u ∈ D.U) (huk : u ∈ K) (hp : p ∈ side D.forcing K)
    (hr : D.Request R) (hi : Internal K R) :
    ∃ α ∈ Model.height V K, ∀ d ∈ D.T, α ⊆ dom d → ∀ z ∈ D.toScheme.sets,
      ZFSet.pair u (ZFSet.pair d z) ∈ D.rules → D.Good R p d z := by
  obtain ⟨hk, hc⟩ := ZFSet.mem_inter.mp hp
  have ho := H.aleph1 hk
  have hn : ∃ x, x ∈ K := ⟨p, hk⟩
  let B (α : ZFSet.{u}) := ∀ d ∈ D.T, α ⊆ dom d → ∀ z ∈ D.toScheme.sets,
    ZFSet.pair u (ZFSet.pair d z) ∈ D.rules → D.Good R p d z
  have hd : BDef K (fun ρ ↦ B (ρ 0)) := by
    have h₁ := h.poset
    have h₂ := h.tree
    have h₃ := h.sets
    have h₄ := h.rules
    have hl := hi (BTerm.var hn 2) (BTerm.var hn 0)
    unfold B Good Avoid
    simp only [dom_test]
    change BDef K (fun ρ ↦ ∀ d ∈ D.T,
      (∀ i ∈ ρ 0, ∃ p ∈ d, ∃ a ∈ p, ∃ y ∈ a, ZFSet.pair i y ∈ d) →
      ∀ z ∈ D.toScheme.sets, ZFSet.pair u (ZFSet.pair d z) ∈ D.rules →
        ∃ q ∈ D.forcing.poset.P, (∀ x ∈ p, x ∈ q) ∧
          (∀ t ∈ q, t ∈ z → t ∈ p) ∧ R d q)
    bdef hn [hl]
  obtain ⟨α, hα, hαo, h⟩ := pick_bounded H ho (R := B) hd (D.good_above ht hr hu hc)
  exact ⟨α, ZFSet.mem_inter.mpr ⟨hα, hαo⟩, h⟩

/-- Reflect the solution of an individual row. -/
theorem solve (H : Model V θ K) (h : D.Present K) (hp : p ∈ side D.forcing K)
    (hd : d ∈ K) (hz : z ∈ K) (hi : Internal K R) (hg : D.Good R p d z) :
    ∃ q ∈ side D.forcing K, p ⊆ q ∧ Avoid p q z ∧ R d q := by
  have hk := (ZFSet.mem_inter.mp hp).1
  have hn : ∃ x, x ∈ K := ⟨p, hk⟩
  have hr := hi (BTerm.const hd) (BTerm.var hn 0)
  obtain ⟨q, hq, hc, hs, ha⟩ := pick_bounded H h.poset
    (R := fun q ↦ (∀ x ∈ p, x ∈ q) ∧ (∀ t ∈ q, t ∈ z → t ∈ p) ∧ R d q)
    (by bdef hn [hr]) hg
  exact ⟨q, ZFSet.mem_inter.mpr ⟨hq, hc⟩, hs, ha⟩

/-- Dense requests with internal parameters are bounded formulas. -/
theorem internal_dense (he : E ∈ K) : Internal K (fun _ q ↦ q ∈ E) :=
  fun _ h ↦ BDef.mem h (BTerm.const he)

/-- A marking gives a bounded formula over the same submodel. -/
theorem internal_mark (h : D.Present K) (hp : p ∈ K) (he : E ∈ K) :
    Internal K (MarkAt D.forcing p E) := by
  intro s t hs ht
  have hn : ∃ x, x ∈ K := ⟨p, hp⟩
  have hP := h.poset
  refine BDef.ball (BTerm.const hP) ?_
  refine BDef.imp ?_ (BDef.imp ?_ ?_)
  · change BDef K (fun ρ ↦ ∀ x ∈ p, x ∈ ρ 0)
    bdef hn
  · change BDef K (fun ρ ↦ ∀ x ∈ t (fun i ↦ ρ (i + 1)), x ∈ ρ 0)
    bdef hn [ht.shift]
  · bdef hn [hs.shift]

end Table

end TopologyByExample.Forcing.TreePromises
