/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Networks
public import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Data.Nat.Pairing
import Mathlib.Tactic.TypeStar

/-!
# Finite blocks with numbered levels

Partition a space into finite blocks and assign a natural number to each point.
Suppose each point has arbitrarily small neighbourhoods meeting other blocks
only above any prescribed level. This controls point-finite refinements,
discrete layers, networks and the size of Lindelöf subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.TwinApex

variable {X ι : Type*} [TopologicalSpace X] (label : X → ι) (height : X → ℕ)
  (hf : ∀ i, {x | label x = i}.Finite)
  (near : ∀ x k, {y | label y = label x ∨ k < height y} ∈ 𝓝 x)

include hf near

private theorem countablyMetacompact : CountablyMetacompactSpace X where
  pointFinite_refinement U hc ho hu := by
    have hall (x : X) : ∃ u : U, x ∈ u.val := by
      obtain ⟨u, h, hm⟩ := mem_sUnion.mp (show x ∈ ⋃₀ U by rw [hu]; exact mem_univ _)
      exact ⟨⟨u, h⟩, hm⟩
    choose f h using hall
    have := hc.to_subtype
    obtain ⟨n, hn⟩ := Countable.exists_injective_nat U
    let keep (u : U) := {x | u ∈ f '' {y | label y = label x} ∨ n u < height x}
    let V (u : U) := u.val ∩ interior (keep u)
    refine ⟨range V, ?_, eq_univ_of_forall fun x ↦ ?_, ?_, ?_⟩
    · rintro _ ⟨u, rfl⟩
      exact (ho _ u.property).inter isOpen_interior
    · refine mem_sUnion.mpr ⟨V (f x), mem_range_self _, h x, mem_interior_iff_mem_nhds.mpr ?_⟩
      apply mem_of_superset (near x (n (f x)))
      rintro y (e | hy)
      · exact Or.inl ⟨x, e.symm, rfl⟩
      exact Or.inr hy
    · intro x
      have ht : (f '' {y | label y = label x} ∪ n ⁻¹' Iio (height x)).Finite :=
        ((hf _).image f).union ((finite_Iio _).preimage hn.injOn)
      apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
      apply (ht.image V).subset
      rintro _ ⟨⟨_, u, rfl⟩, hx, rfl⟩
      have hmem : x ∈ keep u := interior_subset hx.2
      exact ⟨u, hmem, rfl⟩
    · rintro _ ⟨u, rfl⟩
      exact ⟨u.val, u.property, inter_subset_left⟩

private theorem network : SigmaLocallyFiniteNetwork X := by
  let layer (k : ℕ) := (fun y ↦ ({y} : Set X)) '' {y | height y = k}
  refine ⟨layer, ?_, ?_⟩
  · intro x U _ hx
    exact ⟨{x}, mem_iUnion.mpr ⟨height x, x, rfl, rfl⟩, rfl, singleton_subset_iff.mpr hx⟩
  intro k x
  refine ⟨_, near x k, ?_⟩
  apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
  apply ((hf (label x)).image fun y ↦ ({y} : Set X)).subset
  rintro _ ⟨⟨_, y, hy, rfl⟩, ⟨z, hz, hn⟩, rfl⟩
  obtain rfl : z = y := hz
  exact ⟨z, hn.resolve_right (not_lt.mpr (le_of_eq hy)), rfl⟩

private theorem discrete : SigmaDiscreteSpace X := by
  choose f hi using fun i ↦ countable_iff_exists_injOn.mp (hf i).countable
  let colour (x : X) := Nat.pair (height x) (f (label x) x)
  refine ⟨fun n ↦ {x | colour x = n}, eq_univ_of_forall fun x ↦
    mem_iUnion.mpr ⟨colour x, rfl⟩, fun n ↦ isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_⟩
  intro x hx
  obtain ⟨U, hs, ho, hm⟩ := mem_nhds_iff.mp (near x (height x))
  refine ⟨U, ho, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨hm, hx⟩)⟩
  rintro y ⟨hy, hy'⟩
  obtain ⟨he, he'⟩ := Nat.pair_eq_pair.mp (show colour y = colour x from Eq.trans hy' (Eq.symm hx))
  have e := (hs hy).resolve_right (not_lt.mpr he.le)
  rw [e] at he'
  exact hi (label x) e rfl he'

private theorem small (S : Set X) (h : IsLindelof S) : S.Countable := by
  have hc (k : ℕ) : (S ∩ {y | height y = k}).Countable := by
    let V (x : X) := interior {y | label y = label x ∨ k < height y}
    obtain ⟨T, ht, hs⟩ := h.elim_countable_subcover V (fun _ ↦ isOpen_interior)
      (fun y _ ↦ mem_iUnion.mpr ⟨y, mem_interior_iff_mem_nhds.mpr (near y k)⟩)
    apply (ht.biUnion fun x _ ↦ (hf (label x)).countable).mono
    rintro y ⟨hy, he⟩
    obtain ⟨x, hx, hm⟩ := mem_iUnion₂.mp (hs hy)
    exact mem_iUnion₂.mpr ⟨x, hx, (interior_subset hm).resolve_right (not_lt.mpr (le_of_eq he))⟩
  apply (countable_iUnion hc).mono
  intro y hy
  exact mem_iUnion.mpr ⟨height y, hy, rfl⟩

/-- When low levels can be avoided outside one's own finite block, the space has
a point-finite refinement of every countable open cover and a σ-locally finite
network. It is σ-discrete and every Lindelöf subspace is countable. -/
theorem finite_block_levels :
    CountablyMetacompactSpace X ∧ SigmaLocallyFiniteNetwork X ∧ SigmaDiscreteSpace X ∧
      ∀ S : Set X, IsLindelof S → S.Countable :=
  ⟨countablyMetacompact label height hf near, network label height hf near,
    discrete label height hf near, small label height hf near⟩

end TopologyByExample.TwinApex
