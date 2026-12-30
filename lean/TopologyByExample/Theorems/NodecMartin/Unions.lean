/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.GDelta.Basic
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.WeaklyLindelof
import Mathlib.Tactic.TypeStar

/-!
# Countable subunions and open subsets without countable open parts

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecMartin

variable {X : Type*} [TopologicalSpace X]

variable (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
  S.PairwiseDisjoint id → S.Countable)

include hc in
/-- A countable subunion preserves the closure of any indexed open union. -/
theorem subunion {I : Type*} (U : I → Set X) (ho : ∀ i, IsOpen (U i)) :
    ∃ A : Set I, A.Countable ∧ ⋃ i, U i ⊆ closure (⋃ i ∈ A, U i) := by
  let V := ⋃ i, U i
  have hv : IsOpen V := isOpen_iUnion ho
  have : WeaklyLindelofSpace V :=
    .of_ccc (ccc_of_isOpenEmbedding hv.isOpenEmbedding_subtypeVal hc)
  obtain ⟨A, ha, hd⟩ := WeaklyLindelofSpace.elim
    (fun i ↦ (Subtype.val : V → X) ⁻¹' U i)
    (fun i ↦ (ho i).preimage continuous_subtypeVal) fun x ↦ by
      obtain ⟨i, hi⟩ := mem_iUnion.mp (show x.val ∈ ⋃ i, U i from x.property)
      exact ⟨i, hi⟩
  refine ⟨A, ha, fun x hx ↦ mem_closure_iff.mpr fun W hw hwx ↦ ?_⟩
  obtain ⟨y, hy, hy'⟩ := hd.inter_open_nonempty _ (hw.preimage continuous_subtypeVal)
    ⟨⟨x, hx⟩, hwx⟩
  obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hy'
  exact ⟨y.val, hy, mem_iUnion₂.mpr ⟨i, hi, hi'⟩⟩

include hc in
/-- If nowhere dense sets are countable, an uncountable ccc space
contains a nonempty open set all of whose nonempty open parts are
uncountable. -/
theorem uniform [Uncountable X] (ht : ∀ D : Set X, IsNowhereDense D → D.Countable) :
    ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧
      ∀ V ⊆ U, IsOpen V → V.Nonempty → ¬ V.Countable := by
  let B := {V : Set X | IsOpen V ∧ V.Countable}
  obtain ⟨A, ha, hs⟩ := subunion hc (Subtype.val : B → Set X) fun b ↦ b.property.1
  let W := ⋃ b ∈ A, b.val
  have ho : IsOpen W := isOpen_iUnion fun b ↦ isOpen_iUnion fun _ ↦ b.property.1
  have hw : W.Countable := ha.biUnion fun b _ ↦ b.property.2
  have hf : (frontier W).Countable := by
    apply ht
    rw [← frontier_compl]
    exact isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier ho.isClosed_compl)
  have h : (closure W)ᶜ.Nonempty := by
    by_contra he
    have h' : (univ : Set X).Countable := (hw.union hf).mono fun x _ ↦ by
      have hx : x ∈ closure W := by_contra fun hn ↦ he ⟨x, hn⟩
      exact or_iff_not_imp_left.mpr fun hn ↦ ⟨hx, fun hi ↦ hn (interior_subset hi)⟩
    exact not_countable (countable_univ_iff.mp h')
  refine ⟨_, isClosed_closure.isOpen_compl, h, ?_⟩
  rintro V hV hv ⟨x, hx⟩ hvc
  exact hV hx (hs (mem_iUnion.mpr ⟨⟨V, hv, hvc⟩, hx⟩))

end TopologyByExample.NodecMartin
