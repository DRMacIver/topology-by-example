/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Codes
public import TopologyByExample.Forcing.FilledTowers.Orbit.Forest.Active

/-!
# Assigning colours to nodes of the joined forest

Each negative entry of a code may present a node and a colour. Only
flags needed at the height of the node are retained. Comparable nodes
must never receive the same colour. An invalid code represents the empty
assignment. This gives an order on the same codes as for the `Q`-set
stages, with the same matching of codes under a change of flags.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit.Forest

open TransitiveModel

variable {V : Set ZFSet.{u}} {O C f E R W a b i j n d e p q : ZFSet.{u}}

/-- The entries in `d` mark the node `(a,i)` with colour `n`. -/
def Mark (O C f R d a i n : ZFSet.{u}) :=
  ∃ g ∈ C, ZFSet.pair g (apply f (ZFSet.pair i n)) ∈ d ∧ a = trim O C R i g

/-- All marks in `d` respect the colouring requirement. -/
def Safe (O C f R d : ZFSet.{u}) :=
  ∀ a ∈ C, ∀ i ∈ O, ∀ b ∈ C, ∀ j ∈ O, ∀ n ∈ ZFSet.omega,
    Mark O C f R d a i n → Mark O C f R d b j n → ¬ Below O C R a i b j

/-- A valid mark, taken into account in comparisons. -/
def Assign (O C f R d a i n : ZFSet.{u}) :=
  Safe O C f R d ∧ Mark O C f R d a i n

/-- Extension of assignments. -/
def Le (O C f R d e : ZFSet.{u}) :=
  ∀ a ∈ C, ∀ i ∈ O, ∀ n ∈ ZFSet.omega, Assign O C f R e a i n → Assign O C f R d a i n

/-- The stage uses the colouring order if all translates have admissible
values. Otherwise all codes are equivalent. -/
def Order (V : Set ZFSet.{u}) (O C f E R W : ZFSet.{u}) :=
  ∀ p ∈ O, ∀ q ∈ O, ZFSet.pair p q ∈ W ↔ Active V O C R →
    Le O C f R (neg E p) (neg E q)

theorem Le.refl (O C f R d : ZFSet.{u}) : Le O C f R d d := fun _ _ _ _ _ _ h ↦ h

theorem Le.trans {d' : ZFSet.{u}} (h : Le O C f R d e) (h' : Le O C f R e d') :
    Le O C f R d d' := fun a ha i hi n hn h₀ ↦ h _ ha _ hi _ hn (h' a ha i hi n hn h₀)

theorem Mark.union : Mark O C f R (d ∪ e) a i n ↔ Mark O C f R d a i n ∨ Mark O C f R e a i n := by
  constructor
  · rintro ⟨g, hg, h, rfl⟩
    exact (ZFSet.mem_union.mp h).imp (fun h ↦ ⟨g, hg, h, rfl⟩) fun h ↦ ⟨g, hg, h, rfl⟩
  rintro (⟨g, hg, h, rfl⟩ | ⟨g, hg, h, rfl⟩)
  exacts [⟨g, hg, ZFSet.mem_union.mpr (.inl h), rfl⟩,
    ⟨g, hg, ZFSet.mem_union.mpr (.inr h), rfl⟩]

theorem Order.pre (h : Order V O C f E R W) (ht : Table O C E) (hs : W ⊆ ZFSet.prod O O) :
    Hechler.IsPre O W := by
  refine ⟨hs, ht.zero, fun p hp ↦ (h p hp p hp).mpr (fun _ ↦ Le.refl _ _ _ _ _),
    fun p hp ↦ (h p hp _ ht.zero).mpr ?_, ?_⟩
  · rintro - _ - _ - _ - ⟨-, _, -, he, -⟩
    exact (ZFSet.notMem_empty _ (ht.second ▸ he)).elim
  intro p q r h₁ h₂
  obtain ⟨hp, hq⟩ := ZFSet.pair_mem_prod.mp (hs h₁)
  have hr := (ZFSet.pair_mem_prod.mp (hs h₂)).2
  exact (h p hp r hr).mpr fun ha ↦ ((h _ hp _ hq).mp h₁ ha).trans ((h _ hq _ hr).mp h₂ ha)

/-- Any two assignments which have no conflict across their marks have a
common extension. -/
theorem Order.join (h : Order V O C f E R W) (ht : Table O C E) (hp : p ∈ O) (hq : q ∈ O)
    (hn : ∀ a ∈ C, ∀ i ∈ O, ∀ b ∈ C, ∀ j ∈ O, ∀ n ∈ ZFSet.omega,
      Assign O C f R (neg E p) a i n → Assign O C f R (neg E q) b j n →
        ¬ Below O C R a i b j ∧ ¬ Below O C R b j a i) :
    ∃ r ∈ O, ZFSet.pair r p ∈ W ∧ ZFSet.pair r q ∈ W := by
  by_cases hs : Safe O C f R (neg E p)
  · by_cases ht' : Safe O C f R (neg E q)
    · obtain ⟨r, hr, -, he⟩ := ht.all _ _ (ht.left p hp)
        ((ht.right p hp).union (ht.right q hq))
      have hu : Safe O C f R (neg E r) := by
        rw [he]
        intro a ha i hi b hb j hj n hn' h₁ h₂
        rcases Mark.union.mp h₁ with h₁ | h₁ <;> rcases Mark.union.mp h₂ with h₂ | h₂
        exacts [hs a ha i hi b hb j hj n hn' h₁ h₂,
          (hn a ha i hi b hb j hj n hn' ⟨hs, h₁⟩ ⟨ht', h₂⟩).1,
          (hn b hb j hj a ha i hi n hn' ⟨hs, h₂⟩ ⟨ht', h₁⟩).2,
          ht' a ha i hi b hb j hj n hn' h₁ h₂]
      refine ⟨r, hr, (h _ hr _ hp).mpr fun _ _ _ _ _ _ _ h ↦ ⟨hu, ?_⟩,
        (h _ hr _ hq).mpr fun _ _ _ _ _ _ _ h ↦ ⟨hu, ?_⟩⟩
      · rw [he]
        exact Mark.union.mpr (.inl h.2)
      rw [he]
      exact Mark.union.mpr (.inr h.2)
    exact ⟨p, hp, (h _ hp _ hp).mpr fun _ ↦ Le.refl _ _ _ _ _,
      (h _ hp _ hq).mpr fun _ _ _ _ _ _ _ h ↦ (ht' h.1).elim⟩
  exact ⟨q, hq, (h _ hq _ hp).mpr fun _ _ _ _ _ _ _ h ↦ (hs h.1).elim,
    (h _ hq _ hq).mpr fun _ ↦ Le.refl _ _ _ _ _⟩

end TopologyByExample.Forcing.MixedTower.Orbit.Forest
