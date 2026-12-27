/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaProfiles
public import TopologyByExample.Spaces.HomogeneousSigmaAbsorption
public import TopologyByExample.Theorems.PolishSpacesAtlasBase
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.ForbiddenTriples.LocalSpheres

/-!
# Closed copies of powers in homogeneous Σ-products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

open PolishSpaces

variable {X I : Type} [TopologicalSpace X] [Nontrivial X] [Uncountable I]

/-- No point disconnects a connected Σ-product. -/
theorem no_cut : ¬ HasCutPoint (Space X I) := by
  obtain ⟨e⟩ := partner (Prod.fst : X × I → X)
  have : Nontrivial (Space X I) := nontrivial
  intro h
  rcases subsingleton_factor_of_hasCutPoint ((Homeomorph.hasCutPoint_iff e).mpr h) with h | h
  · exact false_of_nontrivial_of_subsingleton X
  exact false_of_nontrivial_of_subsingleton (Space X I)

omit [Nontrivial X] [Uncountable I] in
/-- The clopen base on the compact factor gives a clopen cylinder base. -/
theorem zero [CompactSpace X] [T2Space X] [TotallyDisconnectedSpace X] :
    ZeroDimensionalSpace (Space X I) := by
  have : ZeroDimensionalSpace X := inferInstance
  exact zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal

/-- A pointed contraction to every target in particular supplies paths. -/
theorem paths_of_pointed (h : Pointed X) : PathPreconnectedSpace X := by
  have : ContractibleSpace X := PointedContractions.contractible h
  exact contractible_pathPreconnected

omit [Nontrivial X] in
/-- Maps from the zero-dimensional sphere detect path connectedness. -/
theorem paths_of_weak (h : LocalHomotopy.WeakContractible X) : PathPreconnectedSpace X :=
  Classical.byContradiction (ForbiddenTriples.a12_1 X h)

/-- A countable power embeds as a closed subspace. For a path connected
nontrivial factor it contains a closed copy of the Hilbert cube. -/
theorem not_weak_dimension [T2Space X] [PathPreconnectedSpace X] :
    ¬ WeaklyInfiniteDimensionalSpace (Space X I) := by
  obtain ⟨e⟩ := absorbs (Prod.fst : X × I → X) ℕ
  let c : Space X I := base _
  have hc : IsClosedEmbedding (fun y : ℕ → X ↦ (y, c)) :=
    Function.LeftInverse.isClosedEmbedding (fun _ ↦ rfl) continuous_fst
      (continuous_id.prodMk continuous_const)
  intro h
  refine piNat_not_weaklyInfiniteDimensional_of_not_totallyPathDisconnected (X := X) ?_
    (weaklyInfiniteDimensionalSpace_of_isClosedEmbedding (e.isClosedEmbedding.comp hc))
  intro hd
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  exact hab (hd.eq_of_joined a b (PathPreconnectedSpace.joined a b))

end TopologyByExample.HomogeneousSigma
