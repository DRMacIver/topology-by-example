/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Fusion

/-!
# Countable families of requirements for paired masters

We use the states from the promise forcing of Eisworth, Nyikos and Shelah
as formalized in CccIncidence.Caps. A requirement may involve an individual
node of a second countable tree level. We allow any countable family
of sets of states that can be reached from every state.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S : System V}
  {θ K L h U p q a b t w : ZFSet.{u}}

/-- Each state consists of a condition in the first model and a set
bounding all future entries on both sides. -/
structure Frame (S : System V) (θ K L h U : ZFSet.{u}) : Prop where
  /-- The elementary models and their isomorphism. -/
  iso : IsoPair V θ K L h
  /-- Membership of the forcing in the first model. -/
  left : S.poset.P ∈ K
  /-- Invariance of the forcing. -/
  fixed : apply h S.poset.P = S.poset.P
  /-- The family of bounds belongs to the ground model. -/
  mem : U ∈ V
  /-- The initial bound permits every possible entry in the models. -/
  top : K ∪ L ∈ U

namespace Frame

variable (B : Frame S θ K L h U)

include B

/-- The left part of the forcing is a ground set. -/
theorem side_mem : side S K ∈ V := inter_mem B.iso.left.1 S.poset.P_mem

/-- The two models contain all the entries in a paired condition. -/
theorem within (hp : p ∈ side S K) : both h p ⊆ K ∪ L := by
  obtain ⟨hk, hc⟩ := ZFSet.mem_inter.mp hp
  have hc' : apply h p ∈ S.poset.P := B.fixed ▸ (B.iso.mem_iff hk B.left).mp hc
  have hl := B.iso.model₁.countable_subset hk (S.mem_conds.mp hc).2.2.1
  have hr := B.iso.model₂.countable_subset (B.iso.image hk) (S.mem_conds.mp hc').2.2.1
  intro x hx
  exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hx).imp (fun h ↦ hl h) (fun h ↦ hr h))

/-- The states of the recursion belong to the ground model. -/
theorem states_mem : states S K L h U ∈ V := by
  have hl := B.iso.right.1
  have hh := B.iso.map_mem
  have hs := B.side_mem
  have hu := B.mem
  exact sep_mem_of_definable (by zfdef) (prod_mem hs hu)

/-- The two components of a state. -/
theorem unpack (hw : w ∈ states S K L h U) :
    ∃ p ∈ side S K, ∃ a ∈ U, w = ZFSet.pair p a ∧ both h p ⊆ a := by
  obtain ⟨-, p, hp, a, ha, he, hs, y, -, hy, ht⟩ := ZFSet.mem_sep.mp hw
  rw [← (B.iso.pair_mem_iff.mp hy).2] at ht
  exact ⟨p, hp, a, ha, he, fun _ hx ↦ (ZFSet.mem_union.mp hx).elim (fun h ↦ hs h) (fun h ↦ ht h)⟩

/-- Form a state. -/
theorem pack (hp : p ∈ side S K) (ha : a ∈ U) (hs : both h p ⊆ a) :
    ZFSet.pair p a ∈ states S K L h U := by
  have hk := (ZFSet.mem_inter.mp hp).1
  refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ha⟩, _, hp, _, ha, rfl,
    ?_, _, B.iso.image hk, B.iso.pair_mem hk, ?_⟩
  · exact fun _ ht ↦ hs (ZFSet.mem_union.mpr (.inl ht))
  · exact fun _ ht ↦ hs (ZFSet.mem_union.mpr (.inr ht))

/-- The entries on both sides grow along extensions. -/
theorem grow (hp : p ∈ side S K) (hq : q ∈ side S K) (hs : p ⊆ q) : both h p ⊆ both h q := by
  obtain ⟨hk, hc⟩ := ZFSet.mem_inter.mp hp
  obtain ⟨hl, hd⟩ := ZFSet.mem_inter.mp hq
  intro x hx
  apply ZFSet.mem_union.mpr
  rcases ZFSet.mem_union.mp hx with hx | hx
  · exact .inl (hs hx)
  obtain ⟨y, hy, rfl⟩ := (B.iso.mem_image hk (S.mem_conds.mp hc).2.2.1).mp hx
  exact .inr ((B.iso.mem_image hl (S.mem_conds.mp hd).2.2.1).mpr ⟨y, hs hy, rfl⟩)

end Frame

end TopologyByExample.Forcing.TreePromises
