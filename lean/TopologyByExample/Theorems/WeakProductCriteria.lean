/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductLindelof
public import TopologyByExample.Theorems.WeakProductMetaLindelof
public import TopologyByExample.Theorems.WeakProductMetacompact
public import TopologyByExample.Theorems.WeakProductParacompact
public import TopologyByExample.Theorems.WeakProductGameCriteria
public import TopologyByExample.Theorems.WeakProductRefinement

/-!
# Finite-factor and single-factor criteria for weak products

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}

theorem cover_tests [∀ i, T1Space (X i)] :
    (LindelofSpace (Space b) ↔ ∀ Q : Set I, Q.Finite → LindelofSpace (Face X Q)) ∧
    (MetaLindelofSpace (Space b) ↔ ∀ Q : Set I, Q.Finite → MetaLindelofSpace (Face X Q)) ∧
    (MetacompactSpace (Space b) ↔ ∀ Q : Set I, Q.Finite → MetacompactSpace (Face X Q)) ∧
    ((∀ i, RegularSpace (X i)) →
      (ParacompactSpace (Space b) ↔ ∀ Q : Set I, Q.Finite → ParacompactSpace (Face X Q))) :=
  ⟨Covers.lindelof_iff, Covers.metaLindelof_iff, Covers.metacompact_iff,
    fun _ ↦ Covers.paracompact_iff⟩

theorem game_tests :
    (WSpace (Space b) ↔ ∀ i, WSpace (X i)) ∧
    (EmbedsInWGroup (Space b) ↔ ∀ i, EmbedsInWGroup (X i)) ∧
    ((∀ i, T1Space (X i)) → (ProximalSpace (Space b) ↔ ∀ i, ProximalSpace (X i))) :=
  ⟨Games.wSpace_iff, Games.wGroup_iff, fun _ ↦ Games.proximal_iff⟩

theorem hereditary_meta {Y : Type} [TopologicalSpace Y] (h : CollinsRoscoe Y) :
    ∀ S : Set Y, CollinsRoscoe S ∧ MetaLindelofSpace S :=
  fun S ↦ ⟨h.subspace S, (h.subspace S).metaLindelof⟩

end TopologyByExample.WeakProduct
