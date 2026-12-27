/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowSide
public import TopologyByExample.Theorems.SimplyConnectedAttachment
import TopologyByExample.Spaces.BlowUp.BlowPi
import TopologyByExample.Spaces.CWManifoldBase
import TopologyByExample.Theorems.HalfLineCharts

/-!
# The fundamental group of a blow-up

Compare the punctured manifold with the complements of the exceptional
divisor and of the centre. Both are extended to the whole manifold by
adjoining simply connected open sets along simply connected intersections.
The induced isomorphisms identify the map of fundamental groups with the
one induced by the homeomorphism away from the centre.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology Function

namespace TopologyByExample

open LocalModels

/-- A simply connected attachment to an open manifold induces bijections
on fundamental groups at its points of attachment. -/
theorem SimplyConnectedAttachment.manifold {X : Type*} [TopologicalSpace X] {U V : Set X}
    (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ) (hi : IsSimplyConnected (U ∩ V))
    [PathConnectedSpace U] [SimplyConnectedSpace V] {n : ℕ}
    (h : ∀ x : X, At x (Fin (n + 1) → ℝ)) (x : U) :
    Bijective (FundamentalGroup.map (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, X)) x) := by
  have hU : ∀ y : U, At y (Fin (n + 1) → ℝ) :=
    fun y ↦ At.pull hu.isOpenEmbedding_subtypeVal (h y.val)
  have : LocallyPathConnectedSpace U :=
    (show Charts U (Fin (n + 1) → ℝ) from ⟨hU⟩).locally_path_connected
  choose f hf he using fun y : U ↦ Fundamental.chart_through (hU y)
  let A : FinitePoset.SimplyConnectedAtlas U U :=
    { chart := fun y ↦ range (f y)
      open_chart := fun y ↦ (hf y).isOpen_range
      simplyConnected_chart := fun y ↦ by
        have : ContractibleSpace (range (f y)) :=
          (hf y).isEmbedding.toHomeomorph.symm.contractibleSpace
        exact SimplyConnectedSpace.ofContractible _
      index := id
      mem_chart_index := fun y ↦ ⟨0, he y⟩ }
  exact SimplyConnectedAttachment.bijective A hu hv hc hi x

namespace BlowUp

variable {M : Type} [TopologicalSpace M] [T2Space M] {m : ℕ} (b : Ball M (m + 1))

/-- A punctured chart is simply connected in these complex dimensions. -/
theorem simplyConnected_punctured_ball (hm : 1 ≤ m) :
    IsSimplyConnected (inside b ∩ {centre b}ᶜ) := by
  have : SimplyConnectedSpace (EuclSphere (2 * m + 1)) := by
    rw [show 2 * m + 1 = 2 * m - 1 + 2 by omega]
    exact CWManifolds.euclSphere_simplyConnected _
  exact (exists_interEquiv b).some.simplyConnectedSpace

variable [CompactSpace M] [PreconnectedSpace M] [PathConnectedSpace (Space b)]
  (hM : ∀ y : M, At y (Fin (2 * (m + 1)) → ℝ)) (hm : 1 ≤ m)

include hM hm in
/-- Blow-down is bijective on fundamental groups at every point. -/
theorem down_fundamentalGroup (x : Space b) : Bijective (FundamentalGroup.map (down b) x) := by
  let U : Set M := {centre b}ᶜ
  have hu : IsOpen U := isOpen_centre b
  have hv : IsOpen (inside b) := b.isOpen_image
  have hi := simplyConnected_punctured_ball b hm
  obtain ⟨y, hy⟩ := hi.nonempty
  have : LocallyPathConnectedSpace M :=
    (show Charts M (Fin (2 * (m + 1)) → ℝ) from ⟨hM⟩).locally_path_connected
  have : PathConnectedSpace U := isPathConnected_iff_pathConnectedSpace.mp
    (hu.isConnected_iff_isPathConnected.mp ⟨⟨y, hy.2⟩, preconnected_punctured b⟩)
  have := contractible_inside b
  have : SimplyConnectedSpace (inside b) := SimplyConnectedSpace.ofContractible _
  obtain ⟨e, he⟩ := exists_outsideHomeo b
  have : PathConnectedSpace (down b ⁻¹' U) := pathConnectedSpace_of_homotopyEquiv e.toHomotopyEquiv
  have := CP.simplyConnected m
  have : SimplyConnectedSpace (down b ⁻¹' inside b) :=
    (exists_linesEquiv b).some.simplyConnectedSpace
  have h' : IsSimplyConnected (down b ⁻¹' inside b ∩ down b ⁻¹' U) := by
    have := hi.simplyConnectedSpace
    exact (interHomeo (inside b) e he).toHomotopyEquiv.simplyConnectedSpace
  let z := e.symm ⟨y, hy.2⟩
  let i : C(U, M) := ⟨Subtype.val, continuous_subtypeVal⟩
  let j : C(down b ⁻¹' U, Space b) := ⟨Subtype.val, continuous_subtypeVal⟩
  have hi' : Bijective (FundamentalGroup.map i (e z)) :=
    SimplyConnectedAttachment.manifold hu hv ((union_comm ..).trans (cover_original b))
      (by rw [inter_comm]; exact hi) (n := 2 * m + 1) hM _
  have hj : Bijective (FundamentalGroup.map j z) :=
    SimplyConnectedAttachment.manifold (hu.preimage (down b).continuous)
      (hv.preimage (down b).continuous) ((union_comm ..).trans (cover_blow b))
      (by rw [inter_comm]; exact h') (n := 2 * m + 1) (real_chart b hM) _
  apply bijective_fundamentalGroup_map_of_joined (down b) (PathConnectedSpace.joined (j z) x)
  apply (Bijective.of_comp_iff _ hj).mp
  change Bijective ((FundamentalGroup.map (down b) (j z)).comp (FundamentalGroup.map j z))
  rw [← fundamentalGroup_map_comp]
  change Bijective (FundamentalGroup.map ((down b).comp j) z)
  rw [show (down b).comp j = i.comp e.toContinuousMap from (ContinuousMap.ext he).symm,
    fundamentalGroup_map_comp]
  exact hi'.comp (bijective_fundamentalGroup_map_of_homotopyEquiv e.toHomotopyEquiv z)

/-- The fundamental group of a blow-up is isomorphic to that of the original
manifold, by the map induced by blow-down. -/
def fundamentalGroup (x : Space b) :
    FundamentalGroup (Space b) x ≃* FundamentalGroup M (down b x) :=
  MulEquiv.ofBijective _ (down_fundamentalGroup b hM hm x)

end BlowUp

end TopologyByExample
