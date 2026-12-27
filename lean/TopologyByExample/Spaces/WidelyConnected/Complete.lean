/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WidelyConnected.Connected
public import TopologyByExample.Spaces.WidelyConnected.Leaves
public import TopologyByExample.Theorems.TinyBundle050

/-!
# A completely metrizable widely connected space

The residual subset of the compact Cantor suspension is Polish. The jump-graph argument
makes it connected, and the closed cover of each leaf by vertical intervals ensures that
its nondense connected subsets are degenerate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace
open TopologyByExample.PolishBiconnectedVL

namespace TopologyByExample.LiphamSuspension

/-- The suspension with the endpoint graphs removed. -/
abbrev Space := ↥carrier

instance : PolishSpace Space := isGδ_carrier.polishSpace

instance : Nontrivial Space := by
  have : Nontrivial K :=
    (isClosedEmbedding_fibre (fun _ ↦ false)).injective.nontrivial
  apply nontrivial_coe_sort.mpr
  apply not_subsingleton_iff.mp
  intro hs
  have h := subsingleton_closure.mpr hs
  rw [dense_carrier.closure_eq] at h
  exact Set.nontrivial_univ.not_subsingleton h

instance : ConnectedSpace Space :=
  isConnected_iff_connectedSpace.mp ⟨dense_carrier.nonempty, preconnected_carrier⟩

instance : WidelyConnectedSpace Space where
  dense_of_preconnected S hc hn := by
    apply IsInducing.subtypeVal.dense_iff.mpr
    have hs : (Subtype.val '' S : Set K) ⊆ carrier := by
      rintro _ ⟨x, _, rfl⟩
      exact x.property
    have hnt : ¬(Subtype.val '' S : Set K).Subsingleton := fun h ↦ hn fun _ hx _ hy ↦
      Subtype.ext (h (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
    have hd := dense_of_nontrivial hs (hc.image _ continuous_subtypeVal.continuousOn) hnt
    exact fun x ↦ hd x.val

end TopologyByExample.LiphamSuspension
