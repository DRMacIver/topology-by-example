/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Conditions
public import TopologyByExample.Forcing.TreePoset.Fusion

/-!
# Simultaneous bounds on two isomorphic conditions

The common fusion argument for the two forcings of Eisworth, Nyikos and
Shelah uses sets bounding the future entries on both sides. A bound can
be reduced to protect one entry and still permits dense extensions.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S : System V} {θ K L h U p q a b t w : ZFSet.{u}}

/-- The conditions on one side of an isomorphism. -/
def side (S : System V) (K : ZFSet.{u}) := K ∩ S.poset.P

/-- The combined entries of a condition and its image. -/
def both (h p : ZFSet.{u}) := p ∪ apply h p

/-- Membership in the combined set expressed by a bounded formula. -/
def Entry (L h t p : ZFSet.{u}) : Prop :=
  t ∈ p ∨ ∃ y ∈ L, ZFSet.pair p y ∈ h ∧ t ∈ y

/-- The pair of submodels together with a supply of bounds on future entries. -/
structure Bounds (S : System V) (θ K L h U : ZFSet.{u}) : Prop where
  /-- The given isomorphism. -/
  iso : IsoPair V θ K L h
  /-- Both submodels work with this forcing. -/
  left : S.poset.P ∈ K
  /-- The map preserves the set of conditions. -/
  fixed : apply h S.poset.P = S.poset.P
  /-- The bounds are an internal family. -/
  mem : U ∈ V
  /-- Initially there are no restrictions. -/
  top : K ∪ L ∈ U
  /-- Any single entry can be protected by shrinking the current bound. -/
  shrink : ∀ p ∈ side S K, ∀ a ∈ U, both h p ⊆ a → ∀ t ∈ both h p,
    ∃ b ∈ U, b ⊆ a ∧ both h p ⊆ b ∧ S.test t b
  /-- Dense extension respecting a given bound on both sides. -/
  extend : ∀ p ∈ side S K, ∀ b ∈ U, both h p ⊆ b → ∀ D ∈ K, D ⊆ S.poset.P →
    S.poset.IsDense D → ∃ q ∈ side S K, p ⊆ q ∧ both h q ⊆ b ∧ q ∈ D

namespace Bounds

variable (B : Bounds S θ K L h U)

include B

/-- The side belongs to the ground model. -/
theorem side_mem : side S K ∈ V := inter_mem B.iso.left.1 S.poset.P_mem

/-- The image of a condition is a condition. -/
theorem image (hp : p ∈ side S K) : apply h p ∈ S.poset.P := by
  obtain ⟨hk, hc⟩ := ZFSet.mem_inter.mp hp
  exact B.fixed ▸ (B.iso.mem_iff hk B.left).mp hc

/-- Both conditions are countable and hence entirely contained in the two models. -/
theorem within (hp : p ∈ side S K) : both h p ⊆ K ∪ L := by
  obtain ⟨hk, hc⟩ := ZFSet.mem_inter.mp hp
  have h₁ := B.iso.model₁.countable_subset hk (S.mem_conds.mp hc).2.2.1
  have h₂ := B.iso.model₂.countable_subset (B.iso.image hk) (S.mem_conds.mp (B.image hp)).2.2.1
  exact fun _ ht ↦ ZFSet.mem_union.mpr ((ZFSet.mem_union.mp ht).imp (fun h ↦ h₁ h) (fun h ↦ h₂ h))

/-- Combined entries are possible entries. -/
theorem subset_base (hp : p ∈ side S K) : both h p ⊆ S.base := by
  have h₁ := (S.mem_conds.mp (ZFSet.mem_inter.mp hp).2).2.1
  have h₂ := (S.mem_conds.mp (B.image hp)).2.1
  exact fun _ ht ↦ (ZFSet.mem_union.mp ht).elim (fun h ↦ h₁ h) (fun h ↦ h₂ h)

/-- Combined entries grow with the left condition. -/
theorem both_mono (hp : p ∈ side S K) (hq : q ∈ side S K) (hs : p ⊆ q) :
    both h p ⊆ both h q := by
  obtain ⟨hk, hc⟩ := ZFSet.mem_inter.mp hp
  obtain ⟨hl, hd⟩ := ZFSet.mem_inter.mp hq
  intro x hx
  apply ZFSet.mem_union.mpr
  rcases ZFSet.mem_union.mp hx with hx | hx
  · exact .inl (hs hx)
  obtain ⟨y, hy, rfl⟩ := (B.iso.mem_image hk (S.mem_conds.mp hc).2.2.1).mp hx
  exact .inr ((B.iso.mem_image hl (S.mem_conds.mp hd).2.2.1).mpr ⟨y, hs hy, rfl⟩)

/-- Correctness of the bounded formula. -/
theorem entry_iff (hp : p ∈ side S K) : Entry L h t p ↔ t ∈ both h p := by
  have hk := (ZFSet.mem_inter.mp hp).1
  rw [both, ZFSet.mem_union]
  refine or_congr Iff.rfl ⟨?_, fun ht ↦ ⟨_, B.iso.image hk, B.iso.pair_mem hk, ht⟩⟩
  rintro ⟨y, -, he, ht⟩
  exact (B.iso.pair_mem_iff.mp he).2.symm ▸ ht

/-- Definability of the combined membership test. -/
theorem def_entry : Definable2 V (Entry L h) := by
  have hl := B.iso.right.1
  have hh := B.iso.map_mem
  unfold Entry
  zfdef

end Bounds

/-- A state is a left condition and a bound containing both it and its image. -/
def states (S : System V) (K L h U : ZFSet.{u}) :=
  ZFSet.sep (fun s ↦ ∃ p ∈ side S K, ∃ a ∈ U, s = ZFSet.pair p a ∧ p ⊆ a ∧
    ∃ y ∈ L, ZFSet.pair p y ∈ h ∧ y ⊆ a) (ZFSet.prod (side S K) U)

namespace Bounds

variable (B : Bounds S θ K L h U)

include B

/-- Internal set of states. -/
theorem states_mem : states S K L h U ∈ V := by
  have hl := B.iso.right.1
  have hh := B.iso.map_mem
  have hs := B.side_mem
  have hu := B.mem
  exact sep_mem_of_definable (by zfdef) (prod_mem hs hu)

/-- Extract the condition and bound from a state. -/
theorem unpack (hs : w ∈ states S K L h U) :
    ∃ p ∈ side S K, ∃ a ∈ U, w = ZFSet.pair p a ∧ both h p ⊆ a := by
  obtain ⟨-, p, hp, a, ha, he, hs, y, -, hy, ht⟩ := ZFSet.mem_sep.mp hs
  rw [← (B.iso.pair_mem_iff.mp hy).2] at ht
  exact ⟨p, hp, a, ha, he, fun _ hx ↦
    (ZFSet.mem_union.mp hx).elim (fun h ↦ hs h) (fun h ↦ ht h)⟩

/-- Build a state from an admissible pair. -/
theorem pack (hp : p ∈ side S K) (ha : a ∈ U) (hs : both h p ⊆ a) :
    ZFSet.pair p a ∈ states S K L h U := by
  have hk := (ZFSet.mem_inter.mp hp).1
  exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ha⟩, _, hp, _, ha, rfl,
    fun _ ht ↦ hs (ZFSet.mem_union.mpr (.inl ht)), _, B.iso.image hk, B.iso.pair_mem hk,
    fun _ ht ↦ hs (ZFSet.mem_union.mpr (.inr ht))⟩

end Bounds

end TopologyByExample.Forcing.ENS
