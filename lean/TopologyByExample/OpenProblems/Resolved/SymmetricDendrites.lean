/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.SymmetricPeano
import all TopologyByExample.OpenProblems.Resolved.TreeCharts
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Tactic

/-!
# Symmetric products determine dendrites

Let `X` be a dendrite, let `Y` be a metric continuum and let the `n`-th symmetric products of `X`
and `Y` be homeomorphic, `n ≥ 3`. Then `Y` is a dendrite (`op3620`). This is a theorem of G. Acosta,
R. Hernández-Gutiérrez and V. Martínez-de-la-Vega (*Dendrites and symmetric products*).

The symmetric product of `X` is contractible, locally contractible and of dimension at most `n`. So
`Y` is locally connected, has no small simple closed curves, is rim-finite, and contains no simple
closed curve.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval
open TopologyByExample.OpenProblems.Opit2Ch18To37
open TopologyByExample.OpenProblems.Resolved.SymmetricProducts

namespace TopologyByExample.OpenProblems.Resolved.SymmetricDendrites

theorem locallyContractibleSpace_of_homeomorph {E F : Type} [TopologicalSpace E]
    [TopologicalSpace F] (h : E ≃ₜ F) (hE : LocallyContractibleSpace E) :
    LocallyContractibleSpace F := by
  intro y W hW
  obtain ⟨N, hNW, hN, w, ⟨G⟩⟩ := hE (h.symm y) (h ⁻¹' W)
    (h.continuous.continuousAt.preimage_mem_nhds (by rwa [h.apply_symm_apply]))
  refine ⟨h.symm ⁻¹' N, fun z hz ↦ ?_, h.symm.continuous.continuousAt.preimage_mem_nhds hN,
    ⟨h w, w.property⟩, ⟨⟨⟨fun p ↦ ⟨h (G (p.1, ⟨h.symm p.2, p.2.property⟩)),
      (G (p.1, ⟨h.symm p.2, p.2.property⟩)).property⟩, ?_⟩, fun z ↦ ?_, fun z ↦ ?_⟩⟩⟩
  · have h1 := hNW hz
    rwa [mem_preimage, h.apply_symm_apply] at h1
  · exact (h.continuous.comp (continuous_subtypeVal.comp (G.continuous.comp
      (continuous_fst.prodMk ((h.symm.continuous.comp
        (continuous_subtypeVal.comp continuous_snd)).subtype_mk _))))).subtype_mk _
  · refine Subtype.ext ?_
    change h (G (0, ⟨h.symm z, z.property⟩)) = z
    rw [G.apply_zero]
    exact h.apply_symm_apply z
  · refine Subtype.ext ?_
    change h (G (1, ⟨h.symm z, z.property⟩)) = h w
    rw [G.apply_one]
    rfl

/-- Nonempty open sets of a Peano continuum contain arcs. -/
public theorem exists_arc_subset {Y : Type} [TopologicalSpace Y] [T2Space Y] [ConnectedSpace Y]
    [Nontrivial Y] [LocallyPathConnectedSpace Y] {U : Set Y} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ J : I → Y, Continuous J ∧ Function.Injective J ∧ range J ⊆ U := by
  obtain ⟨x, hx⟩ := hne
  have ho : IsOpen (pathComponentIn U x) := hU.pathComponentIn x
  have hxc : x ∈ pathComponentIn U x := mem_pathComponentIn_self hx
  have := isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponentIn hx)
  have : InjectivelyPathConnectedSpace (pathComponentIn U x) :=
    injectivelyPathConnectedSpace_of_t2_pathPreconnected
  obtain ⟨y, hy, hyx⟩ := (infinite_of_mem_nhds x (ho.mem_nhds hxc)).exists_notMem_finite
    (finite_singleton x)
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path
    (⟨x, hxc⟩ : pathComponentIn U x) ⟨y, hy⟩ fun h ↦ hyx (congrArg Subtype.val h).symm
  refine ⟨fun t ↦ p t, continuous_subtypeVal.comp p.continuous, Subtype.val_injective.comp hp, ?_⟩
  rintro _ ⟨t, rfl⟩
  exact pathComponentIn_subset (p t).property

/-- A metric continuum with a symmetric product homeomorphic to that of a dendrite is a dendrite
(G. Acosta, R. Hernández-Gutiérrez and V. Martínez-de-la-Vega). -/
public theorem dendriteSpace_of_homeomorph {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {n : ℕ} [NeZero n] (hX : DendriteSpace X) (hY : IsMetricContinuum Y)
    (h : SymmetricProductSpace X n ≃ₜ SymmetricProductSpace Y n) : DendriteSpace Y := by
  obtain ⟨⟨hnt, hcY, hconY, hT2Y⟩, hmY⟩ := hY
  have := hX.1
  have := hX.2.1
  have := hX.2.2.1
  have := hX.2.2.2.1
  have := TreeMaps.injPath hX
  have := TreeMaps.locPath hX
  let := metrizableSpaceMetric X
  have : ContractibleSpace X := hX.2.2.2.2.contractibleSpace
  have hd : TopologyByExample.CoveringDimLe (SymmetricProductSpace Y n) n :=
    PolishSpaces.coveringDimLe_of_isClosedEmbedding h.symm.isClosedEmbedding
      (coveringDimLe_symmetricProduct (hasNets_dendrite hX))
  have hlc : LocallyContractibleSpace (SymmetricProductSpace Y n) :=
    locallyContractibleSpace_of_homeomorph h
      (SymmetricProducts.locallyContractibleSpace (hasContractions_dendrite hX))
  have : ContractibleSpace (SymmetricProductSpace X n) := SymmetricProducts.contractibleSpace
  have : ContractibleSpace (SymmetricProductSpace Y n) := h.symm.contractibleSpace
  have hq : IsQuotientMap (h ∘ tuple (X := X) (n := n)) :=
    h.isQuotientMap.comp (continuous_tuple.isClosedMap.isQuotientMap continuous_tuple
      surjective_tuple)
  have : LocallyConnectedSpace (SymmetricProductSpace Y n) := hq.isCoinducing.locallyConnectedSpace
  have hlY : LocallyConnectedSpace Y := locallyConnectedSpace_factor (n := n)
  have : LocallyPathConnectedSpace Y := by
    let := metrizableSpaceMetric Y
    exact LocallyConnectedPaths.locallyPathConnectedSpace
  have : Infinite Y := by
    obtain ⟨y⟩ : Nonempty Y := inferInstance
    exact infinite_univ_iff.1 (infinite_of_mem_nhds y univ_mem)
  have hr : RimFinite Y := rimFinite_of_noCircle
    (exists_nhds_noCircle (n := n) (fun U hU hne ↦ exists_arc_subset hU hne) hd hlc)
  exact ⟨hcY, hmY, hconY, hlY, noSimpleClosedCurve hr (n := n)⟩

/-- **Symmetric products determine dendrites** (G. Acosta, R. Hernández-Gutiérrez and
V. Martínez-de-la-Vega). -/
public theorem op3620 : IllanesHigherSymmetricProductPreservesDendrite := by
  intro X Y _ _ n hn hX hY ⟨h⟩
  have : NeZero n := ⟨by omega⟩
  exact dendriteSpace_of_homeomorph hX hY h

end TopologyByExample.OpenProblems.Resolved.SymmetricDendrites
