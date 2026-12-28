/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionBasics
public import TopologyByExample.Theorems.DenseSets

/-!
# Countable deletions and nowhere dense sets

An open dense set of the refinement differs from an original open
dense set by countably many points. If nowhere dense subsets were
countable originally, they remain countable and become closed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [HereditarilyLindelofSpace X]

/-- A countable-deletion refinement given by a continuous bijection and
a local countable-exception condition. -/
theorem nodec_of_bijection (hd : ∀ F : Set X, IsNowhereDense F → F.Countable)
    (hc : CountableSetsClosed Y) {f : Y → X} (hf : Continuous f) (hb : Bijective f)
    (he : ∀ U : Set Y, IsOpen U → ∀ y ∈ U,
      ∃ V : Set X, IsOpen V ∧ f y ∈ V ∧ (f ⁻¹' V \ U).Countable) : NodecSpace Y := by
  intro A ha
  let U := (closure A)ᶜ
  have hu : IsOpen U := isClosed_closure.isOpen_compl
  have hdU : Dense U := by
    rw [dense_iff_closure_eq, closure_compl, ha, compl_empty]
  choose V hv hm hh using fun y : U ↦ he U hu y y.property
  let W := ⋃ y, V y
  have hW : IsOpen W := isOpen_iUnion hv
  have hw : Dense W := by
    refine dense_iff_inter_open.mpr fun G hg hn ↦ ?_
    obtain ⟨y, hy, hy'⟩ := hdU.inter_open_nonempty _ (hg.preimage hf) (hn.preimage hb.2)
    exact ⟨f y, hy, mem_iUnion.mpr ⟨⟨y, hy'⟩, hm _⟩⟩
  have hcW := hd _ (isClosed_compl_and_isNowhereDense_compl.mpr ⟨hW, hw⟩).2
  obtain ⟨D, hD, heq⟩ := eq_open_union_countable V hv
  refine hc.out _ (((hcW.preimage hb.1).union (hD.biUnion fun y _ ↦ hh y)).mono ?_)
  intro y hy
  refine or_iff_not_imp_left.mpr fun h ↦ ?_
  obtain ⟨z, hz, hzy⟩ := mem_iUnion₂.mp (heq.ge (not_not.mp h))
  exact mem_iUnion₂.mpr ⟨z, hz, hzy, fun h ↦ h (subset_closure hy)⟩

/-- Countable deletions give a nodec space whenever the original space
is hereditarily Lindelöf with all nowhere dense sets countable. -/
theorem nodec {X : Type} [TopologicalSpace X] [HereditarilyLindelofSpace X]
    (hd : ∀ F : Set X, IsNowhereDense F → F.Countable) : NodecSpace (CountableDeletion X) :=
  nodec_of_bijection hd closed_countable continuousOut bijective_out
    fun _ hu _ hx ↦ near_open hu hx

end TopologyByExample.CountableDeletion
