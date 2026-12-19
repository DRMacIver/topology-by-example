/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcHulls
public import TopologyByExample.Theorems.DispersionPathCardinality
import all TopologyByExample.Theorems.ArcDispersionTraces
import TopologyByExample.Theorems.TinyBundle061

/-!
# Counting sequences on a dispersion set

An embedded arc distinguishes its endpoints even by sequences in a dispersion set.
This modifies Evgenii Pavlov's argument with traces of open sets. For arbitrary
infinite dispersion sets counting sequences can yield a smaller exponent than
counting subsets. With unique sequential limits, one sequence per point suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter Cardinal
open scoped unitInterval

namespace TopologyByExample.ArcSize

variable {X : Type*} [TopologicalSpace X] {D : Set X}

/-- Families of sequences from any dispersion set distinguish the points of an
arc-connected space, without a separation assumption. -/
theorem injective [ArcConnectedSpace X] (hd : IsTotallyDisconnected Dᶜ) :
    Function.Injective fun x : X ↦
      {u : ℕ → D | Tendsto (fun i ↦ (u i).val) atTop (𝓝 x)} := by
  intro x y h
  by_contra hne
  obtain ⟨p, hp⟩ := ArcConnectedSpace.exists_arc x y hne
  have h₀ : (0 : I) ∈ closure (p ⁻¹' D) := by
    refine mem_closure_iff.mpr fun U hu hU ↦ ?_
    obtain ⟨V, hv, rfl⟩ := hp.isInducing.isOpen_iff.mp hu
    obtain ⟨t, ht, ht'⟩ := ArcDispersionTraces.meets p hp hd hv (by simpa using hU)
    exact ⟨t, ht, ht'⟩
  obtain ⟨v, hv, hl⟩ := mem_closure_iff_seq_limit.mp h₀
  let u : ℕ → D := fun n ↦ ⟨p (v n), hv n⟩
  have hx : Tendsto (p ∘ v) atTop (𝓝 x) := by
    simpa only [p.source] using (p.continuous.tendsto _).comp hl
  have hy : Tendsto (p ∘ v) atTop (𝓝 y) := (Set.ext_iff.mp h u).mp hx
  have h₁ : Tendsto v atTop (𝓝 1) := hp.tendsto_nhds_iff.mpr (by rwa [p.target])
  exact zero_ne_one (tendsto_nhds_unique hl h₁)

/-- The sequence bound for arc connectedness with an arbitrary dispersion set. -/
theorem bound [ArcConnectedSpace X] (hd : IsTotallyDisconnected Dᶜ) :
    #X ≤ 2 ^ (#D ^ ℵ₀) := by
  refine (mk_le_of_injective (injective hd)).trans_eq ?_
  rw [mk_set, mk_arrow, lift_uzero, mk_nat, lift_aleph0]

/-- Under unique sequential limits the union of all nontrivial path components
is no larger than the set of sequences on the dispersion set. -/
theorem path_bound [UniqueSequentialLimitsSpace X] (hd : IsTotallyDisconnected Dᶜ) :
    #{x : X | ∃ y, Joined x y ∧ x ≠ y} ≤ #D ^ ℵ₀ := by
  have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  have h (x : {x : X | ∃ y, Joined x y ∧ x ≠ y}) :
      ∃ f : ℕ → D, Tendsto (fun n ↦ (f n).val) atTop (𝓝 x.val) := by
    obtain ⟨y, hj, he⟩ := x.property
    obtain ⟨u, hu, hl⟩ := DispersionPathDensity.mem_seqClosure hd hj he
    exact ⟨fun n ↦ ⟨u n, hu n⟩, hl⟩
  choose f hf using h
  have hi : Function.Injective f := by
    intro x y he
    have hx := hf x
    rw [he] at hx
    exact Subtype.ext (UniqueSequentialLimitsSpace.eq_of_tendsto hx (hf y))
  refine (mk_le_of_injective hi).trans_eq ?_
  rw [mk_arrow, lift_uzero, mk_nat, lift_aleph0]

/-- Two-sided bounds for nondegenerate path-connected spaces with unique
sequential limits, without a countability requirement on the dispersion set. -/
theorem path_bounds [UniqueSequentialLimitsSpace X] [PathPreconnectedSpace X] [Nontrivial X]
    (hd : IsTotallyDisconnected Dᶜ) : 𝔠 ≤ #X ∧ #X ≤ #D ^ ℵ₀ := by
  have h : {x : X | ∃ y, Joined x y ∧ x ≠ y} = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨y, hy⟩ := exists_ne x
    exact ⟨y, PathPreconnectedSpace.joined x y, hy.symm⟩
  refine ⟨le_of_not_gt fun he ↦ ?_, by simpa only [h, mk_univ] using path_bound hd⟩
  obtain ⟨x, y, hne⟩ := exists_pair_ne X
  exact hne ((SatH.totallyPathDisconnectedSpace_of_uniqueSequentialLimits_of_mk_lt_continuum
    he).eq_of_joined x y (PathPreconnectedSpace.joined x y))

end TopologyByExample.ArcSize
