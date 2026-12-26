/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.Cardinals.CountableFunctions
public import TopologyByExample.Forcing.Cardinals.CountableUnions
public import TopologyByExample.Forcing.Cardinals.LimitPlusFinite
public import TopologyByExample.Forcing.HighSplitting.Family

/-!
# An assignment of thresholds to the levels

A transitive model contains a relation between countable ordinals and natural numbers which bounds
the numbers admitted at each level, while every number is admitted at arbitrarily large levels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

private theorem column {M : Set ZFSet.{u}} [TransitiveModel M]
    {A n : ZFSet.{u}} (hA : A ∈ M) (hn : n ∈ M) :
    HasInjectionIn M A (ZFSet.prod A {n}) := by
  let B := ZFSet.prod A {n}
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  have hS := TransitiveModel.singleton_mem hn
  have hB := TransitiveModel.prod_mem hA hS
  let g := ZFSet.sep (fun z ↦ ∃ x ∈ A, ∃ y ∈ B, z = ZFSet.pair x y ∧
    ∃ b ∈ ({n} : ZFSet), y = ZFSet.pair x b) (ZFSet.prod A B)
  have hg : g ∈ M := by
    refine TransitiveModel.sep_mem_of_definable ?_ (TransitiveModel.prod_mem hA hB)
    exact DefinablePred.bex_const hT hA (DefinablePred.bex_const hT hB
      ((Delta0Pred.isPair hT hN 1 0 2).toDefinable.and
        (DefinablePred.bex_const hT hS (Delta0Pred.isPair hT hN 2 0 1).toDefinable)))
  have he {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ g) : y = ZFSet.pair x n := by
    obtain ⟨_, _, _, _, _, he, b, hb, h'⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rwa [ZFSet.mem_singleton.mp hb] at h'
  refine ⟨g, hg, ⟨fun _ h ↦ (ZFSet.mem_sep.mp h).1, ?_⟩, ?_⟩
  · intro x hx
    have h : ZFSet.pair x n ∈ B := ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mpr rfl⟩
    exact ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, h⟩, x, hx,
      _, h, rfl, n, ZFSet.mem_singleton.mpr rfl, rfl⟩, fun _ h ↦ he h⟩
  exact fun _ _ _ _ _ _ h k ↦ (ZFSet.pair_inj.mp ((he h).symm.trans (he k))).1

/-- Every threshold is admitted at arbitrarily large countable ordinals. -/
theorem exists_colors (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ C ∈ M, BoundedColors (aleph1In M) C ∧ ∀ N ∈ ZFSet.omega, ∀ β ∈ aleph1In M,
      ∃ γ ∈ aleph1In M, β ∈ γ ∧ ZFSet.pair γ N ∈ C := by
  let H := aleph1In M
  let D := ZFSet.prod H ZFSet.omega
  have hH : H ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hD : D ∈ M := TransitiveModel.prod_mem hH hW
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  obtain ⟨f, hfM, hf⟩ := hasInjectionIn_infinite_ord_prod_omega hH isOrdinal_aleph1In
    omega_subset_aleph1In
  let C := ZFSet.sep (fun z ↦ ∃ i ∈ H, ∃ n ∈ ZFSet.omega, z = ZFSet.pair i n ∧
    ∃ x ∈ H, ∃ p ∈ D, p = ZFSet.pair x n ∧ ∃ w ∈ f, w = ZFSet.pair p i) D
  have hc : C ∈ M := by
    refine TransitiveModel.sep_mem_of_definable ?_ hD
    exact DefinablePred.bex_const hT hH (DefinablePred.bex_const hT hW
      ((Delta0Pred.isPair hT hN 1 0 2).toDefinable.and
        (DefinablePred.bex_const hT hH (DefinablePred.bex_const hT hD
          ((Delta0Pred.isPair hT hN 1 2 0).toDefinable.and
            (DefinablePred.bex_const hT hfM (Delta0Pred.isPair hT hN 1 4 0).toDefinable))))))
  have unpack {i n} (h : ZFSet.pair i n ∈ C) :
      ∃ x, ZFSet.pair x n ∈ D ∧ ZFSet.pair (ZFSet.pair x n) i ∈ f := by
    obtain ⟨_, _, _, _, _, e, x, _, p, hp, rfl, w, hw, rfl⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact ⟨x, hp, hw⟩
  refine ⟨C, hc, ?_, ?_⟩
  · intro i hi
    by_cases h : ∃ n ∈ ZFSet.omega, ZFSet.pair i n ∈ C
    · obtain ⟨n, hn, h⟩ := h
      obtain ⟨x, hx, hfx⟩ := unpack h
      refine ⟨insert n n, ZFSet.omega_succ hn, ?_⟩
      intro m _ hm
      obtain ⟨y, hy, hfy⟩ := unpack hm
      exact ZFSet.mem_insert_iff.mpr (Or.inl (ZFSet.pair_inj.mp
        (hf.2 _ hy _ hx i hi hfy hfx)).2)
    exact ⟨_, zfNat_mem_omega 0, fun n hn h' ↦ (h ⟨n, hn, h'⟩).elim⟩
  intro n hn β hβ
  have hnM := hT hW hn
  have hbM := hT hH hβ
  have hs := TransitiveModel.prod_mem hH (TransitiveModel.singleton_mem hnM)
  have hb := TransitiveModel.insert_mem hbM hbM
  by_contra h
  apply not_isCountableIn_aleph1In (M := M)
  refine isCountableIn_of_hasInjectionIn hH hb
    (hasInjectionIn_trans hH hs hb (column hH hnM) ?_)
    (isCountableIn_insert hbM hbM (isCountableIn_of_mem_aleph1In hβ))
  refine hasInjectionIn_of_isInjection_restrict hfM hf hs ?_ hb ?_ ?_
  · intro z hz
    obtain ⟨x, hx, n', hn', rfl⟩ := ZFSet.mem_prod.mp hz
    rw [ZFSet.mem_singleton.mp hn']
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩
  · intro z hz
    exact (ZFSet.mem_insert_iff.mp hz).elim (fun he ↦ he.symm ▸ hβ)
      (fun hz ↦ isOrdinal_aleph1In.subset_of_mem hβ hz)
  intro z hz
  obtain ⟨x, hx, n', hn', rfl⟩ := ZFSet.mem_prod.mp hz
  rw [ZFSet.mem_singleton.mp hn']
  have hx' : ZFSet.pair x n ∈ D := ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩
  obtain ⟨γ, hγ, -⟩ := hf.1.2 _ hx'
  have hg := (ZFSet.pair_mem_prod.mp (hf.1.1 hγ)).2
  refine ⟨γ, ZFSet.mem_insert_iff.mpr ?_, hγ⟩
  refine ((isOrdinal_aleph1In.mem hg).subset_iff_eq_or_mem (isOrdinal_aleph1In.mem hβ)).mp ?_
  apply ((isOrdinal_aleph1In.mem hβ).notMem_iff_subset (isOrdinal_aleph1In.mem hg)).mp
  exact fun hlt ↦ h ⟨γ, hg, hlt, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hg, hn⟩,
    γ, hg, n, hn, rfl, x, hx, _, hx', rfl, _, hγ, rfl⟩⟩

assert_standard_axioms exists_colors

end TopologyByExample.Forcing.Singular
