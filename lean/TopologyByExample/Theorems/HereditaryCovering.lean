/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.HereditarySeparability

/-!
# Hereditary separability and hereditary covering properties

A space is hereditarily separable exactly when every subset `S` lies in the closure of a
countable subset of `S`; this pointwise form is convenient both for building hereditarily
separable spaces and for passing to subspaces.

A separable metacompact space is Lindelöf. Applied to every subspace, a hereditarily separable
space all of whose subspaces are metacompact is hereditarily Lindelöf. In particular a
hereditarily separable, hereditarily paracompact space is hereditarily Lindelöf, with no
separation axiom.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-! ### The pointwise form of hereditary separability -/

/-- A space in which every subset `S` lies in the closure of a countable subset of `S` is
hereditarily separable. -/
theorem hereditarilySeparableSpace_of_forall_subset_closure
    (h : ∀ S : Set X, ∃ D ⊆ S, D.Countable ∧ S ⊆ closure D) :
    HereditarilySeparableSpace X := by
  refine ⟨fun S ↦ ?_⟩
  obtain ⟨D, hDS, hDc, hSD⟩ := h S
  exact separableSpace_coe_of_subset_closure hDc hDS hSD

/-- In a hereditarily separable space every subset `S` lies in the closure of a countable
subset of `S`. -/
theorem HereditarilySeparableSpace.exists_countable_subset_closure
    [h : HereditarilySeparableSpace X] (S : Set X) :
    ∃ D ⊆ S, D.Countable ∧ S ⊆ closure D := by
  have := h.out S
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense S
  refine ⟨Subtype.val '' D, Subtype.coe_image_subset S D, hDc.image _, fun a ha ↦ ?_⟩
  exact image_closure_subset_closure_image continuous_subtypeVal
    (mem_image_of_mem _ (hDd ⟨a, ha⟩))

/-- A space is hereditarily separable if and only if every subset `S` lies in the closure of a
countable subset of `S`. -/
theorem hereditarilySeparableSpace_iff_forall_subset_closure :
    HereditarilySeparableSpace X ↔ ∀ S : Set X, ∃ D ⊆ S, D.Countable ∧ S ⊆ closure D :=
  ⟨fun _ S ↦ HereditarilySeparableSpace.exists_countable_subset_closure S,
    hereditarilySeparableSpace_of_forall_subset_closure⟩

/-- A subspace of a hereditarily separable space is hereditarily separable. -/
theorem HereditarilySeparableSpace.subtype [HereditarilySeparableSpace X] (S : Set X) :
    HereditarilySeparableSpace S := by
  refine hereditarilySeparableSpace_of_forall_subset_closure fun T ↦ ?_
  obtain ⟨D, hDT, hDc, hTD⟩ :=
    HereditarilySeparableSpace.exists_countable_subset_closure (Subtype.val '' T : Set X)
  have hDS : D ⊆ S := hDT.trans (Subtype.coe_image_subset S T)
  refine ⟨Subtype.val ⁻¹' D, fun x hx ↦ ?_, hDc.preimage Subtype.val_injective, fun x hx ↦ ?_⟩
  · obtain ⟨y, hyT, hyx⟩ := hDT hx
    rwa [← Subtype.val_injective hyx]
  · rw [closure_subtype, Subtype.image_preimage_val, inter_eq_right.mpr hDS]
    exact hTD (mem_image_of_mem _ hx)

/-- A space all of whose subspaces are Lindelöf is hereditarily Lindelöf. -/
theorem hereditarilyLindelofSpace_of_forall_lindelofSpace (h : ∀ S : Set X, LindelofSpace S) :
    HereditarilyLindelofSpace X :=
  ⟨fun S _ ↦ isLindelof_iff_lindelofSpace.2 (h S)⟩

/-! ### Hereditary separability with a hereditary covering property -/

/-- A hereditarily separable space all of whose subspaces are metacompact is hereditarily
Lindelöf: each subspace is separable and metacompact, hence Lindelöf. -/
theorem hereditarilyLindelofSpace_of_hereditarilySeparableSpace_of_metacompactSpace
    [HereditarilySeparableSpace X] (h : ∀ S : Set X, MetacompactSpace S) :
    HereditarilyLindelofSpace X :=
  hereditarilyLindelofSpace_of_forall_lindelofSpace fun S ↦
    have := HereditarilySeparableSpace.out (X := X) S
    have := h S
    lindelofSpace_of_separableSpace_of_metacompactSpace

/-- A hereditarily separable, hereditarily paracompact space is hereditarily Lindelöf. No
separation axiom is needed. -/
theorem hereditarilyLindelofSpace_of_hereditarilySeparableSpace_of_hereditarilyParacompactSpace
    [HereditarilySeparableSpace X] [HereditarilyParacompactSpace X] :
    HereditarilyLindelofSpace X :=
  hereditarilyLindelofSpace_of_hereditarilySeparableSpace_of_metacompactSpace fun S ↦
    have := HereditarilyParacompactSpace.out (X := X) S
    inferInstance

end TopologyByExample
