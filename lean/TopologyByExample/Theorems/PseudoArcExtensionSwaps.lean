/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.Consolidated.PseudoArcExtension
public import TopologyByExample.Theorems.PolishSpacesPseudoArc
public import TopologyByExample.Theorems.PolishSpacesPseudoArcBase
public import TopologyByExample.Spaces.PseudoArc
import Mathlib.Tactic.TypeStar

/-!
# Interchanging points by extending a subcontinuum homeomorphism

Let `K` be the smallest subcontinuum containing two distinct points in the same composant.
Within `K` the two points lie in different composants. Apply the extension theorem first to two
singletons in `K`, then to `K` itself. The latter extension can fix any specified point outside
the composant (`swap_with_fixed_point`). The planar construction of the pseudo-arc provides the
fine taut chains the extension theorem needs (`fineChains_pseudoArc`).

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman,
as part of the solutions of TBE-OP-5697 and TBE-OP-5586. Claude Opus 5.5 (Anthropic's AI model),
working under the direction of Deklan Webster, moved it unchanged from
`OpenProblems/Resolved/MultiCatLayer016.lean` into the main library, keeping its namespace.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

open Set Topology TopologicalSpace PolishSpaces PseudoArcChains

noncomputable section

variable {X : Type*} [MetricSpace X] [CompactSpace X] [ConnectedSpace X] [Nontrivial X]

omit [CompactSpace X] [ConnectedSpace X] [Nontrivial X] in
/-- Restricting to a subcontinuum preserves the existence of fine taut chains. -/
theorem FineChains.restrict (hf : FineChains X) {K : Set X} (hk : IsConnected K) :
    FineChains K := by
  intro ε hε
  obtain ⟨C, hcov, ht, hm⟩ := hf ε hε
  exact subchain hk C hcov ht hm

/-- Points in different composants can be interchanged by matching two singletons
and prescribing the other endpoint. -/
theorem swap_distinct (hNest : HasNestedSubcontinua X) (hf : FineChains X) {p q : X}
    (h : q ∉ composant p) : ∃ g : X ≃ₜ X, g p = q ∧ g q = p := by
  let x : ({p} : Set X) := ⟨p, rfl⟩
  let e := Homeomorph.homeomorphOfUnique ({p} : Set X) ({q} : Set X)
  have he : (e x : X) = q := (e x).property
  have h' : p ∉ composant (e x : X) := by
    rw [he]
    exact fun h' ↦ h (mem_composant_symm h')
  have hne (y : X) : ({y} : Set X) ≠ univ := by
    obtain ⟨z, hz⟩ := exists_ne y
    exact fun h ↦ hz (mem_singleton_iff.mp (h ▸ mem_univ z))
  obtain ⟨g, hg, hgq⟩ := extend_with_endpoint hNest hf
    isCompact_singleton isPreconnected_singleton (hne p)
    isCompact_singleton isPreconnected_singleton (hne q) e x h h'
  exact ⟨g, (hg x).trans he, hgq⟩

/-- A pair in a common composant can be interchanged while fixing a point
outside that composant. -/
theorem swap_with_fixed_point (hNest : HasNestedSubcontinua X) (hf : FineChains X)
    (hi : IndecomposableSpace X) {p q z : X} (h : q ∈ composant p) (hz : z ∉ composant p) :
    ∃ g : X ≃ₜ X, g p = q ∧ g q = p ∧ g z = z := by
  by_cases heq : p = q
  · exact ⟨Homeomorph.refl X, heq, heq.symm, rfl⟩
  obtain ⟨K, hk, hc, hne, hp, hq, hdist⟩ := minimal_pair hNest h
  let x : K := ⟨p, hp⟩
  let y : K := ⟨q, hq⟩
  have hcon : IsConnected K := ⟨⟨p, hp⟩, hc⟩
  let : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let : ConnectedSpace K := isConnected_iff_connectedSpace.mp hcon
  let : Nontrivial K := ⟨x, y, fun hxy ↦ heq (congrArg Subtype.val hxy)⟩
  have hn : HasNestedSubcontinua K :=
    hNest.of_injective continuous_subtypeVal Subtype.val_injective
  obtain ⟨e, hex, hey⟩ := swap_distinct hn (hf.restrict hcon) hdist
  have hz' : z ∉ composant (e x : X) := by
    have he : (e x : X) = q := congrArg Subtype.val hex
    rw [he]
    exact fun hzq ↦ hz (hi.mem_composant_trans h hzq)
  obtain ⟨g, hg, hgz⟩ := extend_with_endpoint hNest hf hk hc hne hk hc hne e x hz hz'
  exact ⟨g, (hg x).trans (congrArg Subtype.val hex),
    (hg y).trans (congrArg Subtype.val hey), hgz⟩

open PseudoArcConstruction

/-- The planar construction provides fine taut covering chains. -/
theorem fineChains_pseudoArc : FineChains Space := by
  intro ε hε
  obtain ⟨C, hm⟩ := exists_stageChain_hasMesh hε
  exact ⟨C.toOpenChain, C.cover, C.taut, hm⟩

end

end TopologyByExample.OpenProblems.Solutions.PseudoArcExtension
