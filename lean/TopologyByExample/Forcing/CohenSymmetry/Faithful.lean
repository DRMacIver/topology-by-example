/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Tags
public import TopologyByExample.Forcing.CohenSymmetry.Filters
public import TopologyByExample.Forcing.CohenSymmetry.Tests
public import TopologyByExample.Theorems.Consolidated.GeneralLayer025
import all TopologyByExample.Theorems.Consolidated.GeneralLayer025

/-!
# Faithfulness of the Cohen hypothesis

The order can have any type in the external hypothesis. An internal
presentation is obtained by coding its elements with the tagged empty
sets. In the reverse direction, shrink the set of indices to a type
in the lowest universe and pull back the relation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

open Coding CompactHausdorff.Cohen

variable {α : Type} [LinearOrder α] {I O : ZFSet.{0}}

/-- Proper filter bases and all subsets of ω give the same statement
as proper filters and ordinary pairs of columns. -/
theorem twoColumns_iff (e : Coding α I)
    (ho : ∀ i j, ZFSet.pair (e.enc i) (e.enc j) ∈ O ↔ i ≤ j) :
    TwoColumnsIn Set.univ (powersetIn Set.univ ZFSet.omega) I O ↔ TwoColumns α := by
  constructor
  · intro h A B F hne hf
    obtain ⟨X, rfl, rfl⟩ := encode_pair e A B
    apply (realises_iff e).mp
    apply h _ (Set.mem_univ _) _ (Set.mem_univ _) (proper_image F)
    exact (captures_iff e ho).mpr fun E he ↦ reals.mem_image.mpr (hf E he)
  intro h X _ L _ hl hc
  apply (realises_iff e).mpr
  apply h _ _ (readFilter hl) (readFilter_neBot hl)
  exact fun E he ↦ readFilter_mem hl ((captures_iff e ho).mp hc E he)

private theorem read_hypothesis {β : Type} {D : ZFSet.{0}} (e : Coding β I)
    (ho : OrderOn I O)
    (hc : CoverIn Set.univ (powersetIn Set.univ ZFSet.omega) I O D)
    (ht : TwoColumnsIn Set.univ (powersetIn Set.univ ZFSet.omega) I O) : Hypothesis := by
  let _ := e.readOrder ho
  have hle : ∀ i j, ZFSet.pair (e.enc i) (e.enc j) ∈ O ↔ i ≤ j := by
    intro i j
    rfl
  obtain ⟨C, hC, hg⟩ := read_cover e hle hc
  exact ⟨_, inferInstance, C, hC, hg, (twoColumns_iff e hle).mp ht⟩


/-- Read the internal hypothesis in the ambient universe. -/
theorem hypothesis_of_internal (h : HypothesisIn (Set.univ : Set ZFSet.{0})) : Hypothesis := by
  obtain ⟨I, _, _, _, _, _, ho, hc, ht⟩ := h
  exact read_hypothesis (Coding.small I) ho hc ht

/-- Code the external hypothesis in the universe. -/
theorem internal_of_hypothesis (h : Hypothesis) : HypothesisIn (Set.univ : Set ZFSet.{0}) := by
  obtain ⟨ι, _, C, hC, ⟨g⟩, ht⟩ := h
  let e := Coding.ofInjection (f := fun i ↦ reals.enc (emptyTag g i))
    (reals.inj.comp (emptyTag g).injective)
  exact ⟨_, Set.mem_univ _, _, Set.mem_univ _, _, Set.mem_univ _, e.orderOn_order,
    encode_cover e C g hC, (twoColumns_iff e e.mem_order).mpr ht⟩

/-- Exact ambient equivalence with the compact Hausdorff hypothesis. -/
theorem faithful : HypothesisIn (Set.univ : Set ZFSet.{0}) ↔ Hypothesis :=
  ⟨hypothesis_of_internal, internal_of_hypothesis⟩

end TopologyByExample.Forcing.CohenSymmetry
