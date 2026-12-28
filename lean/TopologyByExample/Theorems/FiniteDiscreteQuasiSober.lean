/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompletelyBaire
public import TopologyByExample.Theorems.FiniteCellularity
public import Mathlib.Topology.Sober

/-!
# Complete Baireness from quasi-sobriety and finite discrete subspaces

Every closed subspace has finitely many irreducible components. Their generic
points form a dense set contained in every dense open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A quasi-sober space of finite cellularity is Baire. -/
theorem baireSpace_of_finite_components [QuasiSober X] (hc : (irreducibleComponents X).Finite) :
    BaireSpace X := by
  constructor
  intro V ho hd
  refine dense_iff_inter_open.mpr fun U hu ⟨x, hx⟩ ↦ ?_
  let C := irreducibleComponent x
  have h : C ∈ irreducibleComponents X := irreducibleComponent_mem_irreducibleComponents x
  obtain ⟨q, hq⟩ := QuasiSober.sober h.1 (isClosed_of_mem_irreducibleComponents _ h)
  refine ⟨q, (hq.mem_open_set_iff hu).mpr ⟨x, mem_irreducibleComponent, hx⟩,
    mem_iInter.mpr fun n ↦ ?_⟩
  let W := (⋃₀ (irreducibleComponents X \ {C}))ᶜ
  have hw : IsOpen W := by
    unfold W
    rw [Set.sUnion_eq_biUnion, isOpen_compl_iff]
    exact hc.sdiff.isClosed_biUnion fun Z hz ↦ isClosed_of_mem_irreducibleComponents _ hz.1
  have hqw : q ∈ W := by
    rintro ⟨Z, ⟨hz, hne⟩, hm⟩
    have hs := (hq.mem_closed_set_iff (isClosed_of_mem_irreducibleComponents _ hz)).mp hm
    exact hne (Subset.antisymm (h.2 hz.1 hs) hs)
  obtain ⟨y, hy, hy'⟩ := (hd n).inter_open_nonempty W hw ⟨q, hqw⟩
  have he : irreducibleComponent y = C := by
    by_contra hn
    exact hy ⟨_, ⟨irreducibleComponent_mem_irreducibleComponents y, hn⟩, mem_irreducibleComponent⟩
  exact (hq.mem_open_set_iff (ho n)).mpr ⟨y, he ▸ mem_irreducibleComponent, hy'⟩

/-- The regular open criterion detects finiteness of the component family. -/
theorem CountablyManyRegularOpenSets.baire_of_quasiSober [h : CountablyManyRegularOpenSets X]
    [QuasiSober X] : BaireSpace X :=
  baireSpace_of_finite_components (countablyManyRegularOpenSets_iff_components.mp h)

/-- Finite discrete subspaces make the component argument available on each closed set. -/
theorem NoInfiniteDiscreteSubspace.completelyBaire [NoInfiniteDiscreteSubspace X] [QuasiSober X] :
    CompletelyBaire X := by
  intro F hf
  have : QuasiSober F := hf.isClosedEmbedding_subtypeVal.quasiSober
  have : NoInfiniteDiscreteSubspace F := NoInfiniteDiscreteSubspace.of_embedding
    IsEmbedding.subtypeVal
  exact baireSpace_of_finite_components
    NoInfiniteDiscreteSubspace.noCellularSequence.finite_components

end TopologyByExample
