/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Connected
public import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Topology.ContinuousMap.Basic

/-!
# Disjoint choices on nonconstant paths

Every value of a nonconstant map from a connected locally path connected
space admits a short path on which the map varies. For a finite list we
can require disjoint neighbourhoods of the selected values.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {ι X T : Type}

theorem distinct_choices [Finite ι] {U : ι → Set X} (h : ∀ i, (U i).Infinite) :
    ∃ x : ι → X, (∀ i, x i ∈ U i) ∧ Function.Injective x := by
  classical
  let := Fintype.ofFinite ι
  suffices ∀ s : Finset ι, ∃ x : ι → X, (∀ i, x i ∈ U i) ∧ InjOn x s by
    simpa using this Finset.univ
  intro s
  induction s using Finset.induction_on with
  | empty =>
    choose x hx using fun i ↦ (h i).nonempty
    exact ⟨x, hx, by simp⟩
  | @insert i s hi ih =>
    obtain ⟨x, hx, hinj⟩ := ih
    obtain ⟨z, hz, hz'⟩ := (h i).exists_notMem_finite (finite_range x)
    let y : ι → X := Function.update x i z
    have he (j : ι) (hj : j ∈ s) : y j = x j :=
      Function.update_of_ne (show j ≠ i from fun e ↦ hi (e ▸ hj)) z x
    refine ⟨y, ?_, ?_⟩
    · intro j
      by_cases hj : j = i
      · simpa [y, hj] using hz
      simpa [y, hj] using hx j
    rw [Finset.coe_insert, injOn_insert (show i ∉ (s : Set ι) from hi)]
    refine ⟨fun j hj k hk h ↦ hinj hj hk ((he j hj).symm.trans (h.trans (he k hk))), ?_⟩
    rintro ⟨j, hj, he'⟩
    exact hz' ⟨j, by simpa [he j hj, show y i = z from Function.update_self _ _ _] using he'⟩

variable [TopologicalSpace X] [T2Space X]

theorem separate_choices [Finite ι] {U : ι → Set X} (h : ∀ i, (U i).Infinite) :
    ∃ (x : ι → X) (V : ι → Set X), (∀ i, x i ∈ U i ∧ V i ∈ 𝓝 (x i)) ∧
      Pairwise fun i j ↦ Disjoint (V i) (V j) := by
  obtain ⟨x, hx, hi⟩ := distinct_choices h
  obtain ⟨V, hv, hd⟩ := (finite_range x).t2_separation
  exact ⟨x, V ∘ x, fun i ↦ ⟨hx i, (hv _).2.mem_nhds (hv _).1⟩,
    fun i j hij ↦ hd (mem_range_self i) (mem_range_self j) (hi.ne hij)⟩

variable [TopologicalSpace T] [LocallyPathConnectedSpace T] [PreconnectedSpace T]

theorem varying_path {b : C(T, X)} (hb : (range b).Nontrivial)
    {x : X} (hx : x ∈ range b) {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ d : C(I, T), b (d 0) ≠ b (d 1) ∧ ∀ t, b (d t) ∈ U := by
  by_contra! h
  have ho : IsOpen (b ⁻¹' {x}) := by
    apply isOpen_iff_mem_nhds.mpr
    intro t ht
    change b t = x at ht
    have hs : b ⁻¹' U ∈ 𝓝 t := b.continuous.continuousAt (ht.symm ▸ hu)
    filter_upwards [pathComponentIn_mem_nhds hs] with s hs
    obtain ⟨γ, hγ⟩ := hs
    change b s = x
    rw [← ht]
    by_contra hn
    obtain ⟨u, he⟩ := h γ.toContinuousMap (by simpa using Ne.symm (show b s ≠ b t from hn))
    exact he (hγ u)
  obtain ⟨t, rfl⟩ := hx
  have hcl : IsClopen (b ⁻¹' {b t}) :=
    ⟨isClosed_singleton.preimage b.continuous, ho⟩
  have hall := hcl.eq_univ ⟨t, rfl⟩
  have he (u : T) : b u = b t := (show u ∈ b ⁻¹' {b t} by rw [hall]; trivial)
  obtain ⟨_, ⟨u, rfl⟩, _, ⟨v, rfl⟩, hne⟩ := hb
  exact hne ((he u).trans (he v).symm)

end TopologyByExample.FixedPointIndex
