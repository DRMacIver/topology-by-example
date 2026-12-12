/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BellLadderBoundedSpace
public import TopologyByExample.Spaces.CountableCofinalityOrdinals
public import TopologyByExample.Spaces.OmegaOne
import Mathlib.Topology.Order.T5
import Mathlib.Topology.Separation.GDelta

/-!
# Ordinal obstructions to perfect normality

Copies of the countable ordinals occur among the cuts of a Bell ladder graph
and as an initial segment of the countable-cofinality space. Perfectly normal
orderable spaces are first countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- In an order topology, countable intersections of open sets isolating
single points give countable neighbourhood bases. -/
theorem firstCountable_of_linearlyOrderable_perfectlyNormal {X : Type*} [TopologicalSpace X]
    [PerfectlyNormalSpace X] (h : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    FirstCountableTopology X := by
  obtain ⟨o,ht⟩ := h
  constructor
  intro x
  obtain ⟨U,ho,he⟩ := (isClosed_singleton (x := x)).isGδ.eq_iInter_nat
  let V (n : ℕ) := ordConnectedComponent (U n) x
  let F := ⨅ W ∈ range V, 𝓟 W
  have hle : 𝓝 x ≤ F := by
    apply le_iInf₂
    rintro _ ⟨n,rfl⟩
    exact le_principal_iff.mpr (ordConnectedComponent_mem_nhds.mpr
      ((ho n).mem_nhds (mem_iInter.mp (he ▸ mem_singleton _) n)))
  have aux (b : X) (hb : b ≠ x) : ∀ᶠ y in F, b ∉ uIcc x y := by
    obtain ⟨n,hn⟩ := not_forall.mp (fun h ↦ hb (show b ∈ ({x} : Set X) from
      he.symm ▸ mem_iInter.mpr h))
    have hm : V n ∈ F := le_principal_iff.mp (iInf₂_le (V n) (mem_range_self n))
    exact eventually_of_mem hm fun _ hy h ↦ hn (mem_ordConnectedComponent.mp hy h)
  have htend : Tendsto id F (𝓝 x) := by
    refine tendsto_order.mpr ⟨fun b hb ↦ ?_,fun b hb ↦ ?_⟩
    · exact (aux b hb.ne).mono fun _ hy ↦ lt_of_not_ge fun h ↦
        hy (mem_uIcc.mpr (.inr ⟨h,hb.le⟩))
    exact (aux b hb.ne').mono fun _ hy ↦ lt_of_not_ge fun h ↦
      hy (mem_uIcc.mpr (.inl ⟨hb.le,h⟩))
  rw [le_antisymm hle (tendsto_id'.mp htend)]
  exact isCountablyGenerated_biInf_principal (countable_range V)

namespace OpenProblems.Solutions.CountableCofinalityOrdinals

open Ordinal Cardinal

/-- The initial block is homeomorphic to the countable ordinals. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace Space := by
  intro h
  have : PerfectlyNormalSpace Big := homeomorph.symm.isInducing.perfectlyNormalSpace
  have hs : Iio (ω₁ : Ordinal.{0}) ⊆ carrierSet := by
    intro a ha
    refine ⟨le_trans (le_of_lt ha) ?_,(Ordinal.cof_le_card _).trans ?_⟩
    · exact Ordinal.le_mul_left _ omega0_pos
    rw [Ordinal.card_le_iff, succ_aleph0, ord_aleph]
    exact ha
  have : PerfectlyNormalSpace (Iio (ω₁ : Ordinal.{0})) :=
    (IsEmbedding.inclusion hs).isInducing.perfectlyNormalSpace
  exact OmegaOne.not_perfectlyNormalSpace
    OmegaOne.mk.symm.toHomeomorph.isInducing.perfectlyNormalSpace

end OpenProblems.Solutions.CountableCofinalityOrdinals

namespace BellLadder

private noncomputable def pathOfCuts (a : OmegaOne) : boundedSet :=
  ⟨cut (graph ∅) a,cut_mem_boundedSet (subset_closure (mem_range_self _)) _⟩

private theorem cuts_continuous : Continuous pathOfCuts := by
  rw [continuous_induced_rng]
  apply continuous_pi
  rintro (d|⟨b,s⟩)
  · exact continuous_const
  change Continuous fun a : OmegaOne ↦
    if (b : OmegaOne) < a then graph ∅ (Sum.inr (b,s)) else false
  have hc (b : OmegaOne) : IsClopen (Ioi b) :=
    ⟨by simpa using (OmegaOne.isOpen_Iic b).isClosed_compl,isOpen_Ioi⟩
  exact Continuous.if (by
    have he := (hc b).frontier_eq
    intro a ha
    exact (notMem_empty a (he ▸ ha)).elim) continuous_const continuous_const

private theorem bit (a b : OmegaOne) :
    (pathOfCuts a).val (.inr (b,∅)) = true ↔ b < a := by
  have h : graph ∅ (.inr (b,∅)) = true := (graph_positive ∅ b ∅).mpr fun _ _ ↦ rfl
  change (if b < a then graph ∅ (.inr (b,∅)) else false) = true ↔ _
  simp [h]

/-- The truncations of the graph with no zeros embed the countable ordinals. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace BoundedSpace := by
  intro h
  have : PerfectlyNormalSpace boundedSet := h
  apply OmegaOne.not_perfectlyNormalSpace
  apply IsInducing.perfectlyNormalSpace (e := pathOfCuts)
  rw [isInducing_iff_nhds]
  intro a
  refine le_antisymm (map_le_iff_le_comap.mp cuts_continuous.continuousAt) ?_
  have agree (b : OmegaOne) :
      ∀ᶠ c in comap pathOfCuts (𝓝 (pathOfCuts a)), b < c ↔ b < a := by
    let ev : boundedSet → Bool := fun z ↦ z.val (.inr (b,∅))
    have he : Continuous ev := (continuous_apply _).comp continuous_subtypeVal
    have hm := (isOpen_discrete {ev (pathOfCuts a)}).preimage he
    filter_upwards [preimage_mem_comap (hm.mem_nhds (show pathOfCuts a ∈ _ from rfl))]
      with c hc
    rw [← bit,← bit,show (pathOfCuts c).val _ = (pathOfCuts a).val _ from hc]
  apply tendsto_id'.mp
  exact tendsto_order.mpr ⟨fun b hb ↦ (agree b).mono fun _ hc ↦ hc.mpr hb,
    fun b hb ↦ (agree a).mono fun _ hc ↦ (le_of_not_gt (mt hc.mp (lt_irrefl a))).trans_lt hb⟩

end BellLadder

end TopologyByExample
