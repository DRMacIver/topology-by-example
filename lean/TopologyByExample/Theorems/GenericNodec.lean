/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.GenericRows
import Mathlib.Tactic.TypeStar

/-!
# Nodec examples with a generic point

In these examples every subset of a proper closed set is closed, by the
finite or rowwise finite description of the proper closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

private theorem nodec_of_proper {X : Type*} [TopologicalSpace X]
    (h : ∀ F : Set X, IsClosed F → F ≠ univ → ∀ A ⊆ F, IsClosed A) : NodecSpace X := by
  intro A ha
  rcases A.eq_empty_or_nonempty with he | ⟨x, hx⟩
  · rw [he]
    exact isClosed_empty
  refine h _ isClosed_closure ?_ A subset_closure
  intro he
  exact isNowhereDense_iff_forall_notMem_nhds.mp ha x hx (he.symm ▸ Filter.univ_mem)

/-- The uncountable cofinite-plus-generic spectrum is nodec. -/
theorem SpecRealSpace.nodec : NodecSpace SpecRealSpace := by
  refine nodec_of_proper fun F hf hn A ha ↦ ?_
  obtain ⟨ht, hfin⟩ := (SpecRealSpace.isClosed_iff.mp hf).resolve_left hn
  exact SpecRealSpace.isClosed_iff.mpr (.inr ⟨fun hx ↦ ht (ha hx), hfin.subset ha⟩)

/-- The cofinite-plus-generic model of the prime spectrum of the integers is nodec. -/
theorem SpecIntSpace.nodec : NodecSpace SpecIntSpace := by
  refine nodec_of_proper fun F hf hn A ha ↦ ?_
  obtain ⟨ht, hfin⟩ := (SpecIntSpace.isClosed_iff.mp hf).resolve_left hn
  exact SpecIntSpace.isClosed_iff.mpr (.inr ⟨fun hx ↦ ht (ha hx), hfin.subset ha⟩)

/-- Cofinite rows with a generic point form a nodec space. -/
theorem GenericRows.nodec : NodecSpace GenericRows.Space := by
  refine nodec_of_proper fun F hf hn A ha ↦ ?_
  obtain ⟨ht, hfin⟩ := hf.isOpen_compl (nonempty_compl.mpr hn)
  rw [← isOpen_compl_iff]
  refine fun _ ↦ ⟨fun hh ↦ ht (ha hh), fun i ↦ (hfin i).subset ?_⟩
  exact fun _ hh hn' ↦ hh fun hy ↦ hn' (ha hy)

end TopologyByExample
