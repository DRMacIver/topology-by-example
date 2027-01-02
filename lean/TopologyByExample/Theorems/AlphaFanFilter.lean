/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaFanGame
public import Mathlib.Topology.Compactness.SigmaCompact
import all TopologyByExample.Theorems.CoverGames

/-!
# The finite fan game detects Fσ neighbourhood filters

View subsets as points of a binary cube indexed by the whole space.
A winning Markov strategy supplies countably many compact families of
neighbourhoods. Conversely each compact family can be met by a finite
part of any set accumulating at the point. The space need not be countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {x : X}

/-- Neighbourhoods of x, coded by their indicator functions. -/
def neighbourhoodCodes (x : X) : Set (X → Bool) :=
  {z | {y | z y = true} ∈ 𝓝 x}

namespace Games

/-- Finitely many points suffice to meet every member of a compact
family of neighbourhoods. -/
theorem hit_compact {K : Set (X → Bool)} (hk : IsCompact K) (hm : K ⊆ neighbourhoodCodes x)
    (A : FanMove x) :
    ∃ F : Finset X, (F : Set X) ⊆ A.val ∧ ∀ z ∈ K, ∃ y ∈ F, z y = true := by
  let V (y : A.val) := {z : X → Bool | z y = true}
  have ho (y) : IsOpen (V y) := (isOpen_discrete ({true} : Set Bool)).preimage
    (show Continuous (fun z : X → Bool ↦ z y) from continuous_apply _)
  have hc : K ⊆ ⋃ y, V y := by
    intro z hz
    obtain ⟨y, hy, ha⟩ := mem_closure_iff_nhds.mp A.property _ (hm hz)
    exact mem_iUnion.mpr ⟨⟨y, ha⟩, hy⟩
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover V ho hc
  classical
  refine ⟨F.image Subtype.val, ?_, fun z hz ↦ ?_⟩
  · intro y hy
    obtain ⟨a, -, rfl⟩ := Finset.mem_image.mp hy
    exact a.property
  obtain ⟨y, hy, he⟩ := mem_iUnion₂.mp (hf hz)
  exact ⟨y, Finset.mem_image_of_mem Subtype.val hy, he⟩

/-- Each inning of a winning strategy is responsible for a compact
family of neighbourhoods, and conversely. -/
theorem fanMarkov_fin_iff :
    FanMarkov .fin x ↔ IsSigmaCompact (neighbourhoodCodes x) := by
  classical
  rw [fanMarkov_iff]
  constructor
  · rintro ⟨σ, hs, hw⟩
    let K (n : ℕ) := ⋂ A, ⋃ y ∈ σ n A, {z : X → Bool | z y = true}
    refine ⟨K, fun n ↦ IsClosed.isCompact (isClosed_iInter fun A ↦
      isClosed_biUnion_finset fun y _ ↦ isClosed_eq (continuous_apply y) continuous_const),
      ?_⟩
    ext z
    constructor
    · intro h
      obtain ⟨n, hn⟩ := mem_iUnion.mp h
      refine mem_nhds_of_meets fun A ↦ ?_
      obtain ⟨y, hy, hm⟩ := mem_iUnion₂.mp (mem_iInter.mp hn A)
      exact ⟨y, hm, (hs n A).1 hy⟩
    intro h
    obtain ⟨n, hn⟩ := hw _ h
    refine mem_iUnion.mpr ⟨n, mem_iInter.mpr fun A ↦ ?_⟩
    obtain ⟨y, hy, hm⟩ := hn A
    exact mem_iUnion₂.mpr ⟨y, hm, hy⟩
  rintro ⟨K, hk, he⟩
  choose σ hs hh using fun n ↦ hit_compact (x := x) (hk n)
    ((subset_iUnion K n).trans he.subset)
  refine ⟨σ, fun n A ↦ ⟨hs n A, (σ n A).finite_toSet⟩, fun U hu ↦ ?_⟩
  let z (y) := decide (y ∈ U)
  have hz : z ∈ neighbourhoodCodes x :=
    mem_of_superset hu fun _ hy ↦ decide_eq_true hy
  obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm.subset hz)
  refine ⟨n, fun A ↦ ?_⟩
  obtain ⟨y, hy, hm⟩ := hh n A z hn
  exact ⟨y, of_decide_eq_true hm, hy⟩

/-- For countable spaces this is also the exact full-information criterion. -/
theorem fanHistory_fin_iff [Countable X] :
    FanHistory .fin x ↔ IsSigmaCompact (neighbourhoodCodes x) :=
  fanHistory_iff.trans fanMarkov_fin_iff

/-- In the singleton game a countable space admits a winning strategy at
x precisely when x has countable character. -/
theorem fanHistory_one_iff [Countable X] :
    FanHistory .one x ↔ (𝓝 x).IsCountablyGenerated :=
  fanHistory_iff.trans fanMarkov_one_iff

end Games

end TopologyByExample.Alpha
