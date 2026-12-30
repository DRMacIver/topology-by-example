/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneContractionCompact
public import TopologyByExample.Theorems.MonotoneContractionCrossing
public import TopologyByExample.Theorems.MonotoneContractionPaths
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Localising the contraction argument

A semilocally contractible monotonically normal space is strongly KC.
A continuous injection from a countably compact domain is consequently
a closed embedding.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MonotoneContraction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Choose an open set on which a continuous map contracts in the target. -/
theorem neighbourhood {e : Y → X} (he : Continuous e)
    (hs : LocalHomotopy.SemiContractible X) {p : Y} {V : Set Y} (hv : V ∈ 𝓝 p) :
    ∃ U : Set Y, IsOpen U ∧ p ∈ U ∧ U ⊆ V ∧
      (⟨e ∘ Subtype.val, he.comp continuous_subtypeVal⟩ : C(U, X)).Nullhomotopic := by
  obtain ⟨S, hn, hh⟩ := hs (e p)
  obtain ⟨U, hu, ho, hp⟩ := mem_nhds_iff.mp
    (inter_mem hv (he.continuousAt.preimage_mem_nhds hn))
  let g : C(U, S) := ⟨fun z ↦ ⟨e z, (hu z.property).2⟩,
    (he.comp continuous_subtypeVal).subtype_mk _⟩
  exact ⟨U, ho, hp, hu.trans inter_subset_left, hh.comp_left g⟩

/-- Countably compact domains admit only closed embeddings among continuous
injections into a strongly KC space. -/
theorem closedEmbedding [CountablyCompactSpace Y] [StronglyKCSpace X]
    {e : Y → X} (he : Continuous e) (hi : Function.Injective e) : IsClosedEmbedding e := by
  exact IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
    ⟨he, hi, fun _ ha ↦ StronglyKCSpace.out _ (ha.isCountablyCompact.image he)⟩

variable [MonotonicallyNormalSpace X]

/-- Semilocal contractions in a monotonically normal space force
all countably compact subsets to be closed. -/
theorem stronglyKC (hs : LocalHomotopy.SemiContractible X) : StronglyKCSpace X := by
  have := t4 X
  obtain ⟨m⟩ := operator_exists X
  constructor
  intro C hc
  refine isClosed_of_closure_subset fun p hp ↦ ?_
  obtain ⟨U, ho, hpu, -, hh⟩ := neighbourhood continuous_id hs
    (univ_mem : (univ : Set X) ∈ 𝓝 p)
  obtain ⟨K, hk, hkc, hku⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds hpu)
  let B := (Subtype.val : U → X) ⁻¹' (C ∩ K)
  have he : (Subtype.val : U → X) '' B = C ∩ K := by
    rw [Subtype.image_preimage_coe]
    exact inter_eq_self_of_subset_right (inter_subset_right.trans hku)
  have hb : IsCountablyCompact B := Subtype.isCountablyCompact_iff.mpr
    (he.symm ▸ compact_inter_closed hc hkc)
  have hbp : (⟨p, hpu⟩ : U) ∈ closure B := closure_subtype.mpr
    (he.symm ▸ mem_closure_inter hp hk)
  obtain ⟨d⟩ := motion_of_nullhomotopic m Subtype.val_injective hh ⟨p, hpu⟩
  exact (d.mem_of_countablyCompact continuous_subtypeVal hb hbp).1

end TopologyByExample.MonotoneContraction
