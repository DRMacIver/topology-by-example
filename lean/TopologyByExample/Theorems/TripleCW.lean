/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Spaces.StarMetrization
public import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.CWSubmetrizable
public import TopologyByExample.Theorems.CompactTests
import TopologyByExample.Theorems.NetworkValues
public import TopologyByExample.Theorems.Networks
import Mathlib.Tactic.TypeStar

/-!
# Countable k-networks for CW-complexes of countable extent

An increasing compact cover can be enlarged to a cofinal one by adjoining the closures
of the open cells that each compact set meets. A countable base on each compact set of
the resulting cover gives a countable k-network.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open CompactTests

variable {X : Type*} [τ : TopologicalSpace X]

namespace CWComplexes

/-- Adjoin the closures of open cells meeting each stage of a countable compact cover. -/
theorem cw_sigmaCompact_hemicompact [h : CWComplexSpace X] [SigmaCompactSpace X] :
    Hemicompact X := by
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  let cells (S : Set X) := {c : Σ n, cw.cell n | (S ∩ cwOpenCell c.1 c.2).Nonempty}
  let stage (n : ℕ) := ⋃ c ∈ cells (compactCovering X n), cwClosedCell c.1 c.2
  refine ⟨⟨stage, fun n ↦ ?_, fun A ha ↦ ?_⟩⟩
  · exact (cw_isCompact_finite_openCells (isCompact_compactCovering X n)).isCompact_biUnion
      fun _ _ ↦ Topology.RelCWComplex.isCompact_closedCell
  · have : Finite (cells A) := (cw_isCompact_finite_openCells ha).to_subtype
    choose p hp using fun c : cells A ↦ c.property
    choose n hn using fun c : cells A ↦ exists_mem_compactCovering (p c)
    obtain ⟨m, hm⟩ := (finite_range n).bddAbove
    refine ⟨m, fun x hx ↦ ?_⟩
    have hx' : x ∈ ⋃ (d : ℕ) (i : cw.cell d), cwOpenCell d i := by
      rw [show (⋃ (d : ℕ) (i : cw.cell d), cwOpenCell d i) = univ from
        Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))]
      exact mem_univ _
    obtain ⟨d, i, hi⟩ := mem_iUnion₂.mp hx'
    let c : cells A := ⟨⟨d, i⟩, x, hx, hi⟩
    have hm' := compactCovering_subset X (hm (mem_range_self c)) (hn c)
    exact mem_iUnion₂.mpr ⟨c.val, ⟨p c, hm', (hp c).2⟩,
      Topology.RelCWComplex.openCell_subset_closedCell (C := (univ : Set X)) (D := ∅) d i hi⟩

end CWComplexes

private theorem compact_secondCountable {Y : Type*} [TopologicalSpace Y] [MetrizableSpace Y]
    {f : X → Y} (hf : Continuous f) (hi : Function.Injective f)
    (K : Set X) (hk : IsCompact K) : SecondCountableTopology K := by
  have := isCompact_iff_compactSpace.mp hk
  have : MetrizableSpace K :=
    ((hf.comp continuous_subtypeVal).isClosedEmbedding
      (hi.comp Subtype.val_injective)).isEmbedding.metrizableSpace
  let := metrizableSpaceMetric K
  exact EMetric.secondCountable_of_sigmaCompact K

/-- A cofinal sequence of compact sets has countable bases in the coarser metric topology. -/
theorem CountableKNetwork.of_hemicompact_submetrizable [h : Hemicompact X]
    [SubmetrizableSpace X] : CountableKNetwork X := by
  obtain ⟨K, hk, hcof⟩ := h.out
  refine .of_stages K (fun n ↦ ?_) hcof
  obtain ⟨t, hle, hm⟩ := SubmetrizableSpace.exists_metrizable_le (X := X)
  exact @compact_secondCountable X τ X t hm id (continuous_id_iff_le.mpr hle)
    Function.injective_id _ (hk n)

/-- Every CW-complex of countable extent has a countable k-network. -/
theorem CWComplexes.cw_countableExtent_countableKNetwork [CWComplexSpace X]
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : CountableKNetwork X := by
  have : SeparableSpace X := cw_countableExtent_separable he
  have : SigmaCompactSpace X := cw_separable_sigmaCompact
  have : Hemicompact X := cw_sigmaCompact_hemicompact
  have : SubmetrizableSpace X := cw_submetrizable
  exact .of_hemicompact_submetrizable

end TopologyByExample
