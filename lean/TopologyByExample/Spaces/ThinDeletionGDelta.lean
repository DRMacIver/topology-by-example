/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionDifference
public import TopologyByExample.Theorems.SeparationMore

/-!
# The Gδ property at the full bound

Enlarge the deleted part of a closed set to its old closure,
then remove the excess in a single open step.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

theorem gdelta_full [GDeltaSpace X] (h : #X ≤ κ) : GDeltaSpace (Space X κ) := by
  constructor
  intro A ha
  let S := toBase '' A
  have hs : toBase ⁻¹' S = A := preimage_image_eq _ toBase.injective
  have hc : IsOpen (toBase (J := ideal X κ) ⁻¹' Sᶜ) := by
    rw [preimage_compl, hs]
    exact ha.isOpen_compl
  obtain ⟨U, N, hu, hn, he⟩ := alpha_iff.mp (alpha hc)
  let K := Uᶜ ∪ closure N
  have hk : IsGδ K := GDeltaSpace.out (hu.isClosed_compl.union isClosed_closure)
  have hsK : S ⊆ K := by
    intro x hx
    refine or_iff_not_imp_left.mpr fun hxu ↦ subset_closure (by_contra fun hxn ↦ ?_)
    exact (show x ∈ Sᶜ from he ▸ (show x ∈ U \ N from ⟨not_not.mp hxu, hxn⟩)) hx
  have hN : IsNowhereDense (K \ S) := by
    refine hn.closure.mono fun x hx ↦ hx.1.resolve_left fun hxu ↦ ?_
    exact hxu (show x ∈ U \ N from he.ge hx.2).1
  have ho := (isClosed_of_mem (full_mem h hN)).isOpen_compl
  have heq : A = (toBase ⁻¹' K) ∩ (toBase ⁻¹' (K \ S))ᶜ := by
    rw [← hs]
    ext x
    exact ⟨fun hx ↦ ⟨hsK hx, fun he ↦ he.2 hx⟩, fun hx ↦ by_contra fun hn ↦ hx.2 ⟨hx.1, hn⟩⟩
  rw [heq]
  exact (hk.preimage continuous_toBase).inter ho.isGδ

end TopologyByExample.ThinDeletion
