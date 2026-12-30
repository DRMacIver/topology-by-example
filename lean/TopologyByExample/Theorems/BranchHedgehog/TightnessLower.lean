/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.CoverGames
public import Mathlib.Topology.CompactOpen
public import Mathlib.Topology.Separation.CompletelyRegular
import all TopologyByExample.Theorems.CoverGames

/-!
# Compact-open tightness bounds the size of k-subcovers

On a completely regular space, separate a compact set from the
complement of a covering member by a map into the unit interval.
A path with distinguishable endpoints in the target then turns
these separators into a closure test for the compact-open topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open Cardinal Cardinals CoverGames
open scoped unitInterval

universe u

variable {X Y : Type u} [TopologicalSpace X] [CompletelyRegularSpace X]
  [TopologicalSpace Y]

theorem compact_separator {K U : Set X} (hk : IsCompact K) (hu : IsOpen U) (hs : K ⊆ U) :
    ∃ f : C(X, I), (∀ x ∈ K, f x = 0) ∧ ∀ x ∉ U, f x = 1 := by
  obtain ⟨V, hv, rfl⟩ := isInducing_stoneCechUnit.isOpen_iff.mp hu
  have hd : Disjoint (stoneCechUnit '' K) Vᶜ :=
    disjoint_compl_right.mono_left (image_subset_iff.mpr hs)
  obtain ⟨g, h₀, h₁, hm⟩ := exists_continuous_zero_one_of_isClosed
    (hk.image continuous_stoneCechUnit).isClosed hv.isClosed_compl hd
  refine ⟨⟨fun x ↦ ⟨g (stoneCechUnit x), hm _⟩,
    (g.continuous.comp continuous_stoneCechUnit).subtype_mk _⟩, ?_, ?_⟩
  · exact fun x hx ↦ Subtype.ext (h₀ (mem_image_of_mem _ hx))
  exact fun x hx ↦ Subtype.ext (h₁ hx)

theorem subcover_le_tightness {γ : I → Y} (hγ : Continuous γ)
    {V : Set Y} (hv : IsOpen V) (h₀ : γ 0 ∈ V) (h₁ : γ 1 ∉ V)
    {A : Set (Set X)} (ha : Legal .compact A) :
    ∃ B ⊆ A, #B ≤ tightness C(X, Y) ∧ Covers .compact B := by
  let S := {f : C(X, Y) | ∃ U ∈ A, ∀ x ∉ U, f x = γ 1}
  let z := ContinuousMap.const X (γ 0)
  have hz : z ∈ closure S := by
    rw [mem_closure_iff_frequently,
      ((basis_sets (𝓝 (γ 0))).nhds_continuousMapConst (X := X)).frequently_iff]
    rintro ⟨K, W⟩ ⟨hk, hw⟩
    obtain ⟨U, hu, hs⟩ := ha.2.2.2 K hk
    obtain ⟨f, hf, hf'⟩ := compact_separator hk (ha.2.1 _ hu) hs
    refine ⟨⟨γ ∘ f, hγ.comp f.continuous⟩, ?_, U, hu, fun x hx ↦ congrArg γ (hf' x hx)⟩
    intro x hx
    change γ (f x) ∈ W
    rw [hf x hx]
    exact mem_of_mem_nhds hw
  obtain ⟨T, ht, hsize, hcl⟩ :=
    (tightness_le_iff (aleph0_le_tightness _)).mp le_rfl S z hz
  choose U hu he using fun f : T ↦ ht f.property
  refine ⟨range U, range_subset_iff.mpr hu, mk_range_le.trans hsize, ?_⟩
  intro K hk
  obtain ⟨f, hm, hf⟩ := mem_closure_iff_nhds.mp hcl _
    (ContinuousMap.eventually_mapsTo hk hv (show MapsTo z K V from fun _ _ ↦ h₀))
  refine ⟨_, mem_range_self (f := U) ⟨f, hf⟩, fun x hx ↦ ?_⟩
  by_contra hn
  exact h₁ (he ⟨f, hf⟩ x hn ▸ hm hx)

end TopologyByExample.BranchHedgehog
