/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TallLevels.ChainCondition
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.Model.Countable

/-!
# The tall order in the forcing extension

In the union of the generic filter all points occur, and above
every ordinal sufficiently high points have predecessors beyond
it avoiding any finite list of prescribed proper lower ideals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TallOrder

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The desired order on an indexing ordinal K. -/
def InModel (M : Set ZFSet.{u}) (K : ZFSet.{u}) : Prop :=
  ∃ p ∈ M, Shape K p ∧ dom p = K ∧
    ∀ a ∈ K, ∃ δ ∈ K, ∀ y ∈ K, δ ⊆ y → ∀ F ∈ M, F ⊆ y → IsFiniteIn M F →
      ∃ z ∈ y, a ∈ z ∧ Rel p z y ∧ ∀ t ∈ F, ¬ Rel p z t

theorem Params.generic_order (X : CTM.{u}) (c : Params X.carrier) {G : Set ZFSet.{u}}
    (hg : IsGeneric c.poset G) : InModel (X.extend c.poset hg).carrier c.K := by
  let N := (X.extend c.poset hg).carrier
  have : TransitiveModel N := (X.extend c.poset hg).model
  let U := genericSet c.poset G
  have hm : U ∈ N := genericSet_mem_genericExtension c.poset hg.toIsFilter
  have mem (p) : p ∈ U ↔ p ∈ G := mem_genericSet hg.subset
  have hs : ∀ p ∈ U, Shape c.K p := fun _ h ↦ c.shape (hg.subset ((mem _).mp h))
  obtain ⟨hu, he⟩ := directed_union hs (by
    intro p hp q hq
    obtain ⟨r, hr, h₁, h₂⟩ := hg.directed ((mem p).mp hp) ((mem q).mp hq)
    exact ⟨r, (mem r).mpr hr, (c.le_iff.mp h₁).2.2, (c.le_iff.mp h₂).2.2⟩)
  refine ⟨sUnion U, sUnion_mem hm, hu, subset_antisymm hu.sub ?_, ?_⟩
  · intro y hy
    obtain ⟨p, hp, h⟩ := c.covered hg hy
    exact (he p ((mem p).mpr hp)).sub h
  intro a ha
  obtain ⟨δ, hd, hh⟩ := c.reach hg ha
  refine ⟨δ, hd, fun y hy hδ F hf hfy hfin ↦ ?_⟩
  have hF := finSubset_mem_ground c.km hf (hfy.trans (c.ord.subset_of_mem hy)) hfin
  obtain ⟨q, hq, z, hz, h₁, h₂, h₃, h₄⟩ := hh y hy hδ F hF hfy
  have hqu := he q ((mem q).mpr hq)
  exact ⟨z, hz, h₁, hqu.up h₂, fun t ht h ↦ h₄ t ht
    (hqu.down (c.shape (hg.subset hq)) hu h₂.mem (h₃ ht) h)⟩

/-- For each n there is a model with such an order on the second successor of ℵₙ. -/
theorem exists_model (n : ℕ) :
    ∃ X : CTM.{u}, InModel X.carrier (alephNatIn X.carrier (n + 2)) := by
  obtain ⟨X, _, hgch, _⟩ := exists_ctm_constructible.{u}
  let c : Params X.carrier :=
    ⟨alephNatIn X.carrier n, alephNatIn_mem n, isCardinalIn_alephNatIn n, omega_subset_alephNatIn n⟩
  obtain ⟨G, hg, _⟩ := exists_generic X c.poset c.poset.one_mem_P
  have hseq := c.closed.sequences c.wm c.wr.1.1 hg
  refine ⟨X.extend c.poset hg, ?_⟩
  rw [kappaCC_shortSequences_alephNatIn_eq X c.poset c.wm c.wr.1 c.wr.2.1
    (c.chain_condition hgch) hg hseq]
  exact c.generic_order X hg

end TopologyByExample.Forcing.TallOrder
