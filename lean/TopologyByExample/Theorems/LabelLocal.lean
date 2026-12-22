/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LabelCover
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Local bases for the orbit space of labelled sequences

Each coordinate contributes at most one subbasic neighbourhood of a fixed
sequence. Inside a sheet of the covering, finite intersections of these
neighbourhoods project to contractible open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LabelCover

variable {G : Type*} [Group G]

/-- A coordinate contributes at most one subbasic neighbourhood of any
chosen lift, even when there are uncountably many labels. -/
theorem firstCountable_of_labels {X Y : Type*} [t : TopologicalSpace X]
    [TopologicalSpace Y] [MulAction G X] {p : X → Y} (hp : IsQuotientCoveringMap p G)
    (v : X → ℕ → Option G) (ht : t = generateFrom {U | ∃ n a, U = {x | v x n = some a}}) :
    FirstCountableTopology Y := by
  constructor
  intro y
  obtain ⟨x, rfl⟩ := hp.surjective y
  have : IsCountablyGenerated (𝓝 x) := by
    rw [ht, nhds_generateFrom]
    apply isCountablyGenerated_biInf_principal
    apply (countable_range fun n ↦ {z | v z n = some ((v x n).getD 1)}).mono
    rintro _ ⟨hx, n, a, rfl⟩
    change v x n = some a at hx
    exact ⟨n, by simp [hx]⟩
  rw [← hp.isLocalHomeomorph.map_nhds_eq x]
  infer_instance

/-- The countable set of coordinates suffices for first countability,
regardless of the cardinality of the group. -/
theorem firstCountable : FirstCountableTopology (Space G) :=
  firstCountable_of_labels quotient_covering Total.val rfl

/-- Restricting a chart of the covering to a basic open set gives an open
contractible neighbourhood inside any prescribed neighbourhood. -/
theorem localContractible : LocalHomotopy.LocalContractible (Space G) := by
  intro y U hU
  obtain ⟨x, rfl⟩ := quotient_covering.surjective y
  obtain ⟨e, hx, he⟩ := quotient_covering.isCoveringMap.isLocalHomeomorph x
  have hn := inter_mem (e.open_source.mem_nhds hx)
    (quotient_covering.continuous.continuousAt.preimage_mem_nhds hU)
  have ht : (inferInstance : TopologicalSpace (Total G)) =
      generateFrom {V | ∃ n a, V = slice n a} := rfl
  have hb := isTopologicalBasis_of_subbasis ht
  obtain ⟨V, hV, hxV, hsub⟩ := hb.mem_nhds_iff.mp hn
  have ho := quotient_covering.isCoveringMap.isOpenMap _ (hb.isOpen hV)
  refine ⟨project '' V, ho.mem_nhds ⟨x, hxV, rfl⟩, ho,
    image_subset_iff.mpr (hsub.trans inter_subset_right), ?_⟩
  have hhome := e.homeomorphOfImageSubsetSource (hsub.trans inter_subset_left)
    (show e '' V = project '' V by rw [he])
  apply hhome.contractibleSpace_iff.mp
  obtain ⟨S, ⟨_, hs⟩, rfl⟩ := hV
  exact contractible_slices (fun _ h ↦ hs h) ⟨x, hxV⟩

end TopologyByExample.LabelCover
