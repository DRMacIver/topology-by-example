/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedDistinguished
public import TopologyByExample.Theorems.ArtinianAttachmentProduct
import all TopologyByExample.Theorems.ArtinianAttachmentProduct

/-!
# Generic points and distinguished closed points in dimension one

The generic point is the only possible cut. Three closed points
would require multiplicity three at this point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

variable {X : Type*} [TopologicalSpace X]

/-- In an Artinian space with a generic point and dimension at most one,
failure of collectionwise Hausdorffness supplies a distinguished closed
point. Any cut is nonclosed. -/
theorem distinguished_of_generic [ArtinianSpace X] [HasGenericPoint X]
    [hd : DimAtMostOneSpace X] (hc : ¬CollectionwiseHausdorffSpace X) :
    Distinguished X ∧ (HasCutPoint X → ∃ q : X, ¬IsPreconnected ({q}ᶜ : Set X) ∧
      ¬IsClosed ({q} : Set X)) := by
  have h : IndiscreteFibres (fun _ ↦ 1) (id : X → X) :=
    ⟨IsInducing.id, surjective_id, fun z ↦ mk_singleton z⟩
  have hn : ∃ d e : X, IsClosed ({d} : Set X) ∧ IsClosed ({e} : Set X) ∧ d ≠ e := by
    by_contra! he
    exact hc (h.collectionwiseHausdorff_iff.mpr fun _ y z _ _ hy _ hz _ ↦ he y z hy hz)
  obtain ⟨d, e, hd', he, hne⟩ := hn
  obtain ⟨p, hp⟩ := HasGenericPoint.out (X := X)
  refine ⟨⟨d, hd', ⟨e, he, hne.symm⟩, ?_⟩, ?_⟩
  · intro _ y z _ _ hy hdy hz hdz
    by_contra h'
    exact ChainAttachment.three hd' hy hz (disjoint_singleton.mpr hdy.symm)
      (disjoint_singleton.mpr hdz.symm) (disjoint_singleton.mpr h') p
      ⟨_, mem_singleton _, hp _⟩ ⟨_, mem_singleton _, hp _⟩ ⟨_, mem_singleton _, hp _⟩ hd
  intro hcut
  obtain ⟨q, hq⟩ := hcut.exists_point
  refine ⟨q, hq, fun hcl ↦ ?_⟩
  have hh : p ≠ q := by
    intro ht
    have heq (x : X) : x = q := (hp x).mem_closed hcl ht
    exact hne ((heq d).trans (heq e).symm)
  exact hq (ChainAttachment.preconnected_of_links
    (singleton_subset_iff.mpr (show p ∈ ({q} : Set X)ᶜ from hh))
    isPreconnected_singleton fun z _ ↦ ⟨p, hh, p, mem_singleton _, hp z, specializes_rfl⟩)

end TopologyByExample.MarkedFibres.InfiniteBase
