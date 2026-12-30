/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SelectionRegularClosed
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.LocalOrder

/-!
# Normal neighbourhoods in feebly compact spaces

Inside a normal Hausdorff neighbourhood, a regular closed neighbourhood is
countably compact. Under either of two covering hypotheses this gives compact
neighbourhoods. In particular the labelled cylinder space is not locally orderable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LabelledCylinders

variable {X : Type*} [TopologicalSpace X] [RegularSpace X]

omit [RegularSpace X] in
/-- An open set with normal Hausdorff closure has countably compact closure. -/
theorem countablyCompact_closure (hf : FeeblyCompactSpace X) {V : Set X} (hv : IsOpen V)
    [NormalSpace (closure V)] [T1Space (closure V)] : IsCountablyCompact (closure V) := by
  have := (hf.closure_open hv).pseudocompact
  exact isCountablyCompact_iff_countablyCompactSpace.mpr
    (countablyCompactSpace_of_limitPointCompact
      limitPointCompact_of_normalSpace_of_pseudocompactSpace)

/-- Shrink a given neighbourhood inside a normal T₁ neighbourhood. -/
theorem compact_inside_normal (hf : FeeblyCompactSpace X)
    (hc : ∀ C : Set X, IsClosed C → IsCountablyCompact C → IsCompact C)
    {x : X} {U : Set X} (hu : U ∈ 𝓝 x) [NormalSpace U] [T1Space U] :
    ∀ W ∈ 𝓝 x, ∃ K ∈ 𝓝 x, K ⊆ W ∧ IsCompact K := by
  intro W hw
  obtain ⟨A, ha, hcl, has⟩ := exists_mem_nhds_isClosed_subset (inter_mem hu hw)
  have hsub := (closure_minimal interior_subset hcl).trans has
  have he : IsClosedEmbedding (Set.inclusion (hsub.trans inter_subset_left)) :=
    .inclusion _ (isClosed_closure.preimage continuous_subtypeVal)
  have := he.normalSpace
  have := he.isEmbedding.t1Space
  exact ⟨closure (interior A), mem_of_superset (interior_mem_nhds.mpr ha) subset_closure,
    hsub.trans inter_subset_right,
    hc _ isClosed_closure (countablyCompact_closure hf isOpen_interior)⟩

variable [LocallyOrderableSpace X]

private theorem local_compact (hf : FeeblyCompactSpace X)
    (hc : ∀ C : Set X, IsClosed C → IsCountablyCompact C → IsCompact C) :
    LocallyCompactSpace X := by
  constructor
  intro x
  obtain ⟨U, hu, order, htop⟩ := LocallyOrderableSpace.out x
  let : LinearOrder U := order
  exact compact_inside_normal hf hc hu

/-- The meta-Lindelöf case. -/
theorem locallyCompact_meta [MetaLindelofSpace X] (hf : FeeblyCompactSpace X) :
    LocallyCompactSpace X :=
  local_compact hf fun _ ↦ compact_of_meta

/-- The submetacompact case. -/
theorem locallyCompact_submeta [SubmetacompactSpace X] (hf : FeeblyCompactSpace X) :
    LocallyCompactSpace X :=
  local_compact hf fun _ ↦ compact_of_submeta

end TopologyByExample.LabelledCylinders
