/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.AlexandrovDiscrete

/-!
# Locally Relatively Compact Alexandrov Spaces are Countably Paracompact

This module proves that every locally relatively compact Alexandrov-discrete topological space is
countably paracompact (`countablyParacompactSpace_of_alexandrovDiscrete_locallyRelativelyCompact`).

Given a countable open cover `U = {u₀, u₁, …}`, we define `Vₙ` to be the union of the minimal open
neighbourhoods `minOpen x` over all `x` whose least cover index is `n`. For any point `z`, pick an
open neighbourhood `W ∋ z` whose closure is compact; then `closure W ⊆ ⋃_{k < N} uₖ` for some `N`.
If `y ∈ Vₘ ∩ W` with `y ∈ minOpen x`, then every open neighbourhood of `x` contains `minOpen x`
and hence meets `W` at `y`, so `x ∈ closure W`, forcing `m < N`. Thus `W` meets only finitely many
`Vₘ`.

This file was written by Antigravity (Google DeepMind's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample

universe u

/-- Every locally relatively compact Alexandrov-discrete space is countably paracompact. -/
theorem countablyParacompactSpace_of_alexandrovDiscrete_locallyRelativelyCompact
    {X : Type u} [TopologicalSpace X] [AlexandrovDiscrete X] [LocallyRelativelyCompactSpace X] :
    CountablyParacompactSpace X := by
  classical
  refine ⟨fun U hUc hUo hUcov ↦ ?_⟩
  rcases eq_empty_or_nonempty U with rfl | hUne
  · refine ⟨∅, fun _ h ↦ h.elim, ?_, fun x ↦ ⟨univ, univ_mem, toFinite _⟩, fun _ h ↦ h.elim⟩
    simpa using hUcov
  obtain ⟨u, hu_range⟩ := hUc.exists_eq_range hUne
  have hu_mem : ∀ n : ℕ, u n ∈ U := fun n ↦ hu_range ▸ mem_range_self n
  have hu_open : ∀ n : ℕ, IsOpen (u n) := fun n ↦ hUo (u n) (hu_mem n)
  have hu_cov : ∀ x : X, ∃ n : ℕ, x ∈ u n := fun x ↦ by
    have hx : x ∈ ⋃₀ U := by rw [hUcov]; exact mem_univ x
    obtain ⟨s, hsU, hxs⟩ := mem_sUnion.mp hx
    rw [hu_range] at hsU
    obtain ⟨n, rfl⟩ := hsU
    exact ⟨n, hxs⟩
  let minOpen : X → Set X := fun x ↦ ⋂₀ {O : Set X | IsOpen O ∧ x ∈ O}
  have hmin_open : ∀ x : X, IsOpen (minOpen x) := fun x ↦
    isOpen_sInter fun _ hO ↦ hO.1
  have hmin_mem : ∀ x : X, x ∈ minOpen x := fun x ↦
    mem_sInter.mpr fun _ hO ↦ hO.2
  have hmin_sub : ∀ {x : X} {O : Set X}, IsOpen O → x ∈ O → minOpen x ⊆ O :=
    fun hOo hxO ↦ sInter_subset_of_mem ⟨hOo, hxO⟩
  let idx : X → ℕ := fun x ↦ Nat.find (hu_cov x)
  have hidx_mem : ∀ x : X, x ∈ u (idx x) := fun x ↦ Nat.find_spec (hu_cov x)
  have hidx_min : ∀ (x : X) (k : ℕ), k < idx x → x ∉ u k := fun x k hk ↦
    Nat.find_min (hu_cov x) hk
  let V : ℕ → Set X := fun n ↦ ⋃₀ {s : Set X | ∃ x : X, idx x = n ∧ s = minOpen x}
  have hVo : ∀ n, IsOpen (V n) := fun n ↦
    isOpen_sUnion (by rintro _ ⟨x, _, rfl⟩; exact hmin_open x)
  have hVsub : ∀ n, V n ⊆ u n := fun n y hy ↦ by
    obtain ⟨_, ⟨x, rfl, rfl⟩, hyx⟩ := mem_sUnion.mp hy
    exact hmin_sub (hu_open (idx x)) (hidx_mem x) hyx
  have hVcov : ⋃₀ range V = univ := by
    ext x
    simp only [mem_sUnion, mem_range, mem_univ, iff_true]
    exact ⟨V (idx x), ⟨idx x, rfl⟩, mem_sUnion.mpr ⟨minOpen x, ⟨x, rfl, rfl⟩, hmin_mem x⟩⟩
  have hVlf : LocallyFinite (fun v : range V ↦ (v : Set X)) := by
    intro z
    obtain ⟨W, hWo, hzW, hWcomp⟩ :=
      LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure z
    have hcovW : closure W ⊆ ⋃ n : ℕ, u n := fun x _ ↦
      mem_iUnion.mpr (hu_cov x)
    obtain ⟨t, ht⟩ := hWcomp.elim_finite_subcover u hu_open hcovW
    let N : ℕ := t.sup id + 1
    refine ⟨W, hWo.mem_nhds hzW, ?_⟩
    have hsub : {v : range V | ((v : Set X) ∩ W).Nonempty} ⊆
        (fun n ↦ (⟨V n, mem_range_self n⟩ : range V)) '' (Finset.range N : Set ℕ) := by
      rintro ⟨v, ⟨m, rfl⟩⟩ ⟨y, hyV, hyW⟩
      obtain ⟨_, ⟨x, rfl, rfl⟩, hyx⟩ := mem_sUnion.mp hyV
      have hxcl : x ∈ closure W := by
        rw [mem_closure_iff]
        intro O hOo hxO
        exact ⟨y, hmin_sub hOo hxO hyx, hyW⟩
      have hxU := ht hxcl
      simp only [mem_iUnion, exists_prop] at hxU
      obtain ⟨k, hkt, hxk⟩ := hxU
      have hle : idx x ≤ k := Nat.find_min' (hu_cov x) hxk
      have hklt : k < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) hkt)
      exact ⟨idx x, Finset.mem_coe.mpr (Finset.mem_range.mpr (lt_of_le_of_lt hle hklt)), rfl⟩
    exact ((Finset.range N).finite_toSet.image _).subset hsub
  refine ⟨range V, ?_, hVcov, hVlf, ?_⟩
  · rintro _ ⟨n, rfl⟩; exact hVo n
  · rintro _ ⟨n, rfl⟩; exact ⟨u n, hu_mem n, hVsub n⟩

end TopologyByExample
