/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5BridgeCarrier
public import TopologyByExample.Wip.Conj5DiscreteReduction

/-!
# A countable family from shared marks

Given a countable set meeting all pairwise intersections in at least
two points, refine the topology and then apply the word construction.
The countably many sets obtained this way lie in a common closed
discrete set.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Bridge

open Conj5Spikes

variable {X : Type} [TopologicalSpace X]

/-- Restrict an ambient dispersion set to a subspace. -/
theorem dispersion_subtype {Z D : Set X} (h : IsTotallyDisconnected (Z \ D)) :
    IsTotallyDisconnected (Subtype.val ⁻¹' D : Set Z)ᶜ := by
  rw [← IsEmbedding.subtypeVal.isTotallyDisconnected_image, ← preimage_compl,
    image_preimage_eq_inter_range, Subtype.range_coe, inter_comm, ← sdiff_eq]
  exact h

private theorem Shared.pull {T : Set X} (hm : Shared T)
    {Y : Type} [TopologicalSpace Y] {f : Y → X} (hf : Continuous f)
    (hi : Function.Injective f) : Shared (f ⁻¹' T) := by
  intro C D hc hn hd hn'
  have h := hm _ _ (hc.image f hf.continuousOn) (hn.image hi)
    (hd.image f hf.continuousOn) (hn'.image hi)
  rw [← image_inter hi, ← image_inter_preimage] at h
  obtain ⟨_, ⟨x, hx, rfl⟩, _, ⟨y, hy, rfl⟩, hxy⟩ := h
  exact ⟨x, hx, y, hy, fun e ↦ hxy (congrArg f e)⟩

/-- A single witness carrying infinitely many disjoint dispersion sets
with closed discrete union. -/
def InfiniteDiscrete : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y), PolishSpace Y ∧ Nontrivial Y ∧
    BiconnectedSpace Y ∧ ¬HasDispersionPoint Y ∧ ∃ D : ℕ → Set Y,
      Pairwise (fun i j ↦ Disjoint (D i) (D j)) ∧ (⋃ i, D i).Countable ∧
      IsClosed (⋃ i, D i) ∧ IsDiscrete (⋃ i, D i) ∧ ∀ i, IsTotallyDisconnected (D i)ᶜ

/-- If a countable set contains two common points of every pair of
nondegenerate connected sets, a single witness with a countably infinite
family can be constructed. -/
theorem infinite_of_shared [PolishSpace X] [BiconnectedSpace X] [Nontrivial X]
    {T : Set X} (hc : T.Countable) (hm : Shared T) :
    InfiniteDiscrete := by
  have ht : IsTotallyDisconnected Tᶜ := by
    intro A ha hpre
    apply not_nontrivial_iff.mp
    intro hn
    obtain ⟨_, ⟨hx, _⟩, hT⟩ := (hm A A hpre hn hpre hn).nonempty
    exact ha hx hT
  obtain ⟨Y, _, _, _, _, _, f, hf, hb, _, hcl, hdis⟩ :=
    refine_dispersion hm.no_dispersion hc ht
  obtain ⟨W, _, _, _, _, S, D, hcnt, hclosed, hdisc, _, hp, hw, htd, _⟩ :=
    exists_countable_family (hc.preimage hb.injective) hcl hdis (hm.pull hf hb.injective)
  obtain ⟨V, hV, he⟩ := isDiscrete_iff_forall_mem_exists_isClosed.mp hdisc _
    subset_union_right
  exact ⟨W, inferInstance, inferInstance, inferInstance, hw.biconnected, hw.no_dispersion,
    D, hp, hcnt.mono subset_union_right, he ▸ hV.inter hclosed, hdisc.mono subset_union_right, htd⟩

end TopologyByExample.Conj5Bridge
