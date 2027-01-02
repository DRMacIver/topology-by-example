/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverMasks.Tables
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Arbitrary ground-model precision along the generic branch

Given a required precision at each node, prune away a finite set of
successors at each splitting node. All remaining edges make room for
the required precision and give a decision accurate to that precision.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing
namespace LaverMasks

open TransitiveModel

open LaverBlocks AgreementSlalom Hechler

variable {M : Set ZFSet.{u}} [TransitiveModel M] {G : Set ZFSet.{u}}
  {C Z w S s A f : ZFSet.{u}}

/-- Every edge of the Laver tree T above its stem satisfies P. -/
private def SatisfiesEdges (M : Set ZFSet.{u}) [TransitiveModel M]
    (P : ZFSet.{u} → ZFSet.{u} → Prop) (T : ZFSet.{u}) : Prop :=
  ∃ u ∈ T, ((laverPoset M).Le T (laverPoset M).one ∧ IsLaverStem T u) ∧
    ∀ t ∈ T, u ⊆ t → ∀ k ∈ ZFSet.omega, snoc t k ∈ T → P t k

private theorem def_edges {P : ZFSet.{u} → ZFSet.{u} → Prop} (hp : Definable2 M P) :
    Definable1 M (SatisfiesEdges M P) := by
  have ht : IsLaverTree M (laverPoset M).one := mem_laverP.mp (laverPoset M).one_mem_P
  unfold SatisfiesEdges snoc
  zfdef [hp, definable2_laver_le_stem ht]

/-- Every definable condition on edges which holds eventually above each
splitting node holds throughout a stronger tree in the generic filter. -/
theorem generic_edges (hG : IsGeneric (laverPoset M) G) (hS : S ∈ G)
    (hs : IsLaverStem S s) {P : ZFSet.{u} → ZFSet.{u} → Prop} (hp : Definable2 M P)
    (he : ∀ t ∈ S, s ⊆ t → ∃ N ∈ ZFSet.omega,
      ∀ k ∈ ZFSet.omega, snoc t k ∈ S → N ⊆ k → P t k) :
    ∃ T ∈ G, T ⊆ S ∧ ∃ u, IsLaverStem T u ∧
      ∀ t ∈ T, u ⊆ t → ∀ k ∈ ZFSet.omega, snoc t k ∈ T → P t k := by
  have hst := mem_laverP.mp (hG.subset hS)
  obtain ⟨T, ht, ⟨u, -, ⟨-, hu⟩, hd⟩, hts⟩ := hG.meets_definable_denseBelow hS
    (def_edges hp) fun V hv hvs ↦ by
      have hv' := mem_laverP.mp hv
      have hsub := (laverPoset_le_iff.mp hvs).2.2
      obtain ⟨v, hv⟩ := hv'.2.2.2
      have hsv := hv.subset_of_tree_subset hst.2.1 hsub hs
      obtain ⟨T, ht, ht', hr⟩ := prune hv' hv hp fun t htt hvt m hm ↦ by
        obtain ⟨N, hN, h⟩ := he t (hsub htt) fun _ hx ↦ hvt (hsv hx)
        obtain ⟨k, hk, hmk, hkt⟩ := hv.2.2 t htt hvt _ (union_mem_omega hm hN)
        have h₁ : m ∈ k := mem_of_subset_of_mem hm hk
          (fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)) hmk
        have h₂ : N ⊆ k := fun _ hx ↦ (isOrdinal_omega.mem hk).isTransitive _ hmk
          (ZFSet.mem_union.mpr (.inr hx))
        exact ⟨k, hk, h₁, hkt, h k hk (hsub hkt) h₂⟩
      exact ⟨T, ht.mem_left, ht, v, ht'.1, ⟨ForcingPoset.le_one' ht.mem_left, ht'⟩, hr⟩
  exact ⟨T, ht, (laverPoset_le_iff.mp hts).2.2, u, hu, hd⟩

/-- Apply the pruning lemma to both the size of the coding window and
the accuracy of the decided list. -/
theorem precision (hG : IsGeneric (laverPoset M) G) (hS : S ∈ G)
    (hs : IsLaverStem S s) (hc : C ∈ M)
    (hi : IsInjection (finSubsetsIn M ZFSet.omega) ZFSet.omega C)
    (hZ : Z ∈ M) (hw : w ∈ M) (hA : A ∈ M)
    (ha : ∀ t ∈ S, s ⊆ t → ∀ m ∈ ZFSet.omega, ∃ N ∈ ZFSet.omega,
      ∀ k ∈ ZFSet.omega, snoc t k ∈ S → N ⊆ k → Near M C Z w S t k (apply A t) m)
    (hf : f ∈ M) (hff : ZFSet.IsFunc (finSeqs ZFSet.omega) ZFSet.omega f) :
    ∃ T ∈ G, T ⊆ S ∧ ∃ u, IsLaverStem T u ∧
      ∀ t ∈ T, u ⊆ t → ∀ k ∈ ZFSet.omega, snoc t k ∈ T →
        Room C (apply f t) k ∧ Near M C Z w S t k (apply A t) (apply f t) := by
  have hst := mem_laverP.mp (hG.subset hS)
  have hsM := hst.1
  have hp : powersetIn M ZFSet.omega ∈ M := powersetIn_mem omega_mem
  let P (t k : ZFSet.{u}) :=
    Room C (apply f t) k ∧ Near M C Z w S t k (apply A t) (apply f t)
  have hd : Definable2 M P := by
    unfold P Room Near Close Bit
    zfdef [def_label hZ hw hsM]
  refine generic_edges hG hS hs hd fun t ht hst' ↦ ?_
  have hm := apply_mem_codomain hff (hst.2.1 ht)
  obtain ⟨N, hN, he⟩ := ha _ ht hst' _ hm
  obtain ⟨b, hb, hr⟩ := exists_room hi hm
  refine ⟨_, union_mem_omega hb hN, fun k hk hkt hle ↦ ?_⟩
  exact ⟨hr.mono fun _ h ↦ hle (ZFSet.mem_union.mpr (.inl h)),
    he k hk hkt fun _ h ↦ hle (ZFSet.mem_union.mpr (.inr h))⟩

end LaverMasks

end TopologyByExample.Forcing
