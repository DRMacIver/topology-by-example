/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.TightnessNetworkBounds
public import TopologyByExample.Theorems.ArtinianCoversBase
import TopologyByExample.Theorems.CoherentTotallyDisconnected
import Mathlib.Tactic.TypeStar

/-!
# Cardinality and weight of Artinian spaces

Induction on open sets counts the least neighbourhoods in a hereditarily Lindelöf
Artinian space. The cardinal bound for locally countable spaces uses only countable
spread, which follows from hereditary separability.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Countable spread fixes the size of an uncountable locally countable space. -/
theorem CountableSpread.alephOne_of_locallyCountable [CountableSpread X]
    [LocallyCountableSpace X] (h : ¬Countable X) : #X = ℵ₁ :=
  SatN.mk_le_aleph_one_of_countableSpread.antisymm
    (aleph_one_le_iff.mpr (lt_of_not_ge (mt mk_le_aleph0_iff.mp h)))

namespace ArtinianSpace

/-- The complement of a countable dispersion set in an Artinian space is finite. -/
theorem countable_of_dispersionSet [ArtinianSpace X] [HasCountableDispersionSet X] :
    Countable X := by
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  let S := Dᶜ
  have : TotallyDisconnectedSpace S := totallyDisconnectedSpace_subtype_iff.mpr hd
  have : T1Space S := CoherentTotallyDisconnected.t1Space_of_totallyDisconnectedSpace
  have : ArtinianSpace S := of_isInducing IsInducing.subtypeVal
  have hf : Dᶜ.Finite := finite
  exact countable_univ_iff.mp ((union_compl_self D) ▸ hc.union hf.countable)

/-- A countable union of proper open subsets of an open set accounts for all
its least neighbourhoods except possibly the open set itself. -/
theorem secondCountable_of_hereditarilyLindelof [h : ArtinianSpace X]
    [HereditarilyLindelofSpace X] : SecondCountableTopology X := by
  have : AlexandrovDiscrete X := alexandrov
  let K := fun x : X ↦ nhdsKer ({x} : Set X)
  have small (U : Opens X) : (K '' (U : Set X)).Countable := by
    induction U using h.induction with
    | ind U ih =>
      let V := fun W : Iio U ↦ (W.val : Set X)
      obtain ⟨T, ht, he⟩ := eq_open_union_countable V fun W ↦ W.val.isOpen
      have hc : (⋃ W ∈ T, K '' V W).Countable :=
        ht.biUnion fun W _ ↦ ih W.val W.property
      apply (hc.insert (U : Set X)).mono
      rintro _ ⟨x, hx, rfl⟩
      let W : Opens X := ⟨K x, isOpen_nhdsKer⟩
      have hle : W ≤ U := nhdsKer_minimal (singleton_subset_iff.mpr hx) U.isOpen
      rcases hle.eq_or_lt with heq | hlt
      · exact .inl (congrArg (fun O : Opens X ↦ (O : Set X)) heq)
      have hmem : x ∈ ⋃ W ∈ T, V W := by
        rw [he]
        exact mem_iUnion.mpr ⟨⟨W, hlt⟩, subset_nhdsKer (mem_singleton x)⟩
      obtain ⟨W', hw, hx'⟩ := mem_iUnion₂.mp hmem
      exact .inr (mem_iUnion₂.mpr ⟨W', hw, mem_image_of_mem K hx'⟩)
  refine IsTopologicalBasis.secondCountableTopology ?_ (small ⊤)
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ⟨x, _, rfl⟩
    exact isOpen_nhdsKer
  intro x U hx ho
  exact ⟨K x, mem_image_of_mem K (mem_univ x), subset_nhdsKer rfl,
    nhdsKer_minimal (singleton_subset_iff.mpr hx) ho⟩

end ArtinianSpace

end TopologyByExample
