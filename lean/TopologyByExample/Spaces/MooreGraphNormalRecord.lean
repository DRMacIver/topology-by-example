/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphRecording
public import TopologyByExample.Spaces.MooreGraphTwoSets
public import Mathlib.Topology.Separation.Regular

/-!
# Normality of a graph of neighbourhood intersections

In a first countable regular space take the graph of a closed discrete
set. Separation of two vertex sets tests exactly their separation by
open neighbourhoods in the original space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.LocalBases

open Set Topology TopologicalSpace Data Data.Space

variable {X : Type} [TopologicalSpace X] {D : Set X}

/-- Trim each local basis using a closed neighbourhood missing the other points. -/
theorem exists_of_regular [RegularSpace X] [FirstCountableTopology X]
    (hc : IsClosed D) (hd : IsDiscrete D) : Nonempty (LocalBases D) := by
  have h (x : D) : ∃ K ∈ 𝓝 x.val, IsClosed K ∧ K ⊆ (D \ {x.val})ᶜ := by
    have he := isClosed_of_subset_discrete_closed
      (show D \ {x.val} ⊆ D from sdiff_subset) hd hc
    exact exists_mem_nhds_isClosed_subset (he.isOpen_compl.mem_nhds fun h ↦ h.2 rfl)
  choose K hk hK hs using h
  choose U hu hb using fun x : D ↦ (nhds_basis_opens x.val).exists_antitone_subbasis
  refine ⟨⟨fun x n ↦ U x n ∩ interior (K x), fun x n ↦ ⟨(hu x n).1,
    mem_interior_iff_mem_nhds.mpr (hk x)⟩, fun x n ↦ (hu x n).2.inter isOpen_interior,
    fun x _ _ h ↦ inter_subset_inter ((hb x).antitone h) Subset.rfl, ?_, ?_⟩⟩
  · intro x W hw hx
    obtain ⟨n, _, hn⟩ := (hb x).toHasBasis.mem_iff.mp (hw.mem_nhds hx)
    exact ⟨n, inter_subset_left.trans hn⟩
  intro x y h
  have hy : y.val ∈ (K x)ᶜ := fun he ↦
    hs x he ⟨y.property, fun he ↦ h (Subtype.ext (Eq.symm he))⟩
  obtain ⟨n, _, hn⟩ := (hb y).toHasBasis.mem_iff.mp ((hK x).isOpen_compl.mem_nhds hy)
  exact ⟨n, disjoint_left.mpr fun _ hx hy ↦ hn hy.1 (interior_subset hx.2)⟩

variable (B : LocalBases D)

/-- Across a disjoint pair, the graph preserves separation in both directions. -/
theorem across_iff {S T : Set D} (hd : Disjoint S T) :
    B.record.Across S T ↔ SeparatedNhds (Subtype.val '' S) (Subtype.val '' T) := by
  classical
  constructor
  · rintro ⟨f, g, h⟩
    refine ⟨⋃ x ∈ S, B.U x (f x), ⋃ y ∈ T, B.U y (g y),
      isOpen_biUnion fun _ _ ↦ B.isOpen _ _, isOpen_biUnion fun _ _ ↦ B.isOpen _ _, ?_, ?_,
      disjoint_left.mpr ?_⟩
    · rintro _ ⟨x, hx, rfl⟩
      exact mem_iUnion₂.mpr ⟨x, hx, B.mem _ _⟩
    · rintro _ ⟨y, hy, rfl⟩
      exact mem_iUnion₂.mpr ⟨y, hy, B.mem _ _⟩
    intro p hp hq
    obtain ⟨x, hx, hpx⟩ := mem_iUnion₂.mp hp
    obtain ⟨y, hy, hpy⟩ := mem_iUnion₂.mp hq
    have hn : x ≠ y := fun he ↦ disjoint_left.mp hd hx (he.symm ▸ hy)
    let e : B.record.Edge := ⟨x, y, f x, g y, hn, p, hpx, hpy⟩
    exact disjoint_left.mp (h x hx y hy) ((edge_mem_star (e := e)).mpr (.inl ⟨rfl, le_rfl⟩))
      (edge_mem_star.mpr (.inr ⟨rfl, le_rfl⟩))
  rintro ⟨U, W, hu, hw, hs, ht, he⟩
  choose! f hf using fun x (hx : x ∈ S) ↦ B.basis x U hu (hs (mem_image_of_mem _ hx))
  choose! g hg using fun y (hy : y ∈ T) ↦ B.basis y W hw (ht (mem_image_of_mem _ hy))
  refine ⟨f, g, fun x hx y hy ↦ disjoint_left.mpr ?_⟩
  have hn : x ≠ y := fun he ↦ disjoint_left.mp hd hx (he.symm ▸ hy)
  rintro (z | e) hp hq
  · exact hn ((vertex_mem_star.mp hp).symm.trans (vertex_mem_star.mp hq))
  obtain ⟨_, p, hl, hr⟩ := e.ok
  rcases Edge.ends hn (edge_mem_star.mp hp) (edge_mem_star.mp hq) with
    ⟨rfl, rfl, hi, hj⟩ | ⟨rfl, rfl, hi, hj⟩
  · exact disjoint_left.mp he (hf _ hx (B.anti _ hi hl)) (hg _ hy (B.anti _ hj hr))
  exact disjoint_left.mp he (hf _ hx (B.anti _ hj hr)) (hg _ hy (B.anti _ hi hl))

/-- A normal space gives normal graphs on its closed discrete sets. -/
theorem normal [NormalSpace X] (hc : IsClosed D) (hd : IsDiscrete D) :
    NormalSpace B.record.Space := by
  refine B.record.normal_iff.mpr fun S T ht ↦ (B.across_iff ht).mpr ?_
  have h (U : Set D) : IsClosed (Subtype.val '' U) :=
    isClosed_of_subset_discrete_closed (fun _ ⟨x, _, he⟩ ↦ he ▸ x.property) hd hc
  exact normal_separation (h _) (h _) (Set.disjoint_image_of_injective Subtype.val_injective ht)

end TopologyByExample.MooreGraphs.LocalBases
