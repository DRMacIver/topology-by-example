/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverMasks.Codes
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.IndependentSplitting.Uniform
import TopologyByExample.Forcing.Definability.Choice

/-!
# Limits of sequences of bounded codes

Choose an ultrafilter limit of the coded sets and pass to a subsequence
converging to it. Both the limit and the subsequence belong to the model
in which the sequence is given.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing
namespace LaverMasks

open TransitiveModel

open Hechler IndependentSplitting

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S f C : ZFSet.{u}}

private theorem cluster (hc : C ∈ M) (hs : S ∈ M) (hi : IsInfiniteSubOmega S) (hf : f ∈ M) :
    ∃ u ∈ powersetIn M ZFSet.omega, ∀ m ∈ ZFSet.omega,
      ∃ k ∈ S, m ∈ k ∧ Close C (apply f k) u m := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨U, hu⟩ := exists_isUltrafilterIn (N := M)
  have hum := hu.mem
  obtain ⟨e, he, hef, hle⟩ := exists_selector_of_definable hw hs
    (P := fun n k ↦ n ∈ k) (by zfdef) hi.2
  let B (j : ZFSet.{u}) := ZFSet.sep (fun n ↦ Bit C (apply f (apply e n)) j) ZFSet.omega
  have hb (j) (hj : j ∈ ZFSet.omega) : B j ∈ M := by
    have hj' := trans hw hj
    exact sep_mem_of_definable (by unfold Bit; zfdef) hw
  let u := ZFSet.sep (fun j ↦ B j ∈ U) ZFSet.omega
  have hU : u ∈ powersetIn M ZFSet.omega := by
    have hd : Definable1 M (fun j ↦ B j ∈ U) := by
      unfold B Bit
      zfdef
    exact (mem_powersetIn hw).mpr ⟨sep_mem_of_definable hd hw, ZFSet.sep_subset⟩
  have h (j) (hj : j ∈ ZFSet.omega) :
      ∃ A ∈ U, ∀ n ∈ A, n ∈ ZFSet.omega → (Bit C (apply f (apply e n)) j ↔ j ∈ u) := by
    by_cases h : B j ∈ U
    · exact ⟨_, h, fun _ hn _ ↦ iff_of_true (ZFSet.mem_sep.mp hn).2
        (ZFSet.mem_sep.mpr ⟨hj, h⟩)⟩
    refine ⟨_, (hu.ultra _ (hb _ hj) ZFSet.sep_subset).resolve_left h,
      fun n hn hn' ↦ iff_of_false ?_ (fun hu ↦ h (ZFSet.mem_sep.mp hu).2)⟩
    exact fun hn'' ↦ (ZFSet.mem_sdiff.mp hn).2 (ZFSet.mem_sep.mpr ⟨hn', hn''⟩)
  have h0 : ZFSet.omega ∈ U := by
    rcases hu.ultra _ hw (fun _ h ↦ h) with h | h
    · exact h
    obtain ⟨n, hn, -, hh⟩ := hu.often _ h _ ZFSet.omega_zero
    exact ((ZFSet.mem_sdiff.mp hh).2 hn).elim
  have hb' (m : ℕ) : ∃ A ∈ U, ∀ n ∈ A, n ∈ ZFSet.omega →
      Close C (apply f (apply e n)) u (zfNat m) := by
    induction m with
    | zero => exact ⟨_, h0, fun _ _ _ _ hj ↦ (ZFSet.notMem_empty _ hj).elim⟩
    | succ m ih =>
      obtain ⟨A, ha, ha'⟩ := ih
      obtain ⟨D, hd, hd'⟩ := h _ (zfNat_mem_omega m)
      refine ⟨_, hu.inter _ ha _ hd, fun n hn hn' j hj ↦ ?_⟩
      obtain ⟨hna, hnd⟩ := ZFSet.mem_inter.mp hn
      rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
      · exact hd' n hnd hn'
      exact ha' n hna hn' j hj
  refine ⟨_, hU, fun m hm ↦ ?_⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨A, ha, ha'⟩ := hb' m
  obtain ⟨n, hn, hmn, hna⟩ := hu.often _ ha _ hm
  have he' := apply_mem_codomain hef hn
  exact ⟨_, he', (isOrdinal_omega.mem (hi.1 he')).isTransitive _ (hle _ hn) hmn,
    ha' n hna hn⟩

/-- A subsequence converging to an actual limit of the ground model. -/
theorem convergent (hc : C ∈ M) (hs : S ∈ M) (hi : IsInfiniteSubOmega S) (hf : f ∈ M) :
    ∃ R ∈ M, R ⊆ S ∧ IsInfiniteSubOmega R ∧ ∃ u ∈ powersetIn M ZFSet.omega,
      ∀ m ∈ ZFSet.omega, ∃ N ∈ ZFSet.omega, ∀ k ∈ R, N ⊆ k → Close C (apply f k) u m := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨u, hu, ht⟩ := cluster hc hs hi hf
  have hum := (mem_powersetIn hw).mp hu |>.1
  have hd : Definable2 M (fun m k ↦ m ∈ k ∧ Close C (apply f k) u m) := by
    unfold Close Bit
    zfdef
  obtain ⟨g, hg, hgf, hgt⟩ := exists_selector_of_definable hw hs hd ht
  have hrs : ran g ⊆ S := by
    intro k hk
    obtain ⟨m, hm⟩ := mem_ran.mp hk
    exact (ZFSet.pair_mem_prod.mp (hgf.1 hm)).2
  have hkg (n) (hn : n ∈ ZFSet.omega) : apply g n ∈ ran g :=
    mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hn)⟩
  refine ⟨_, ran_mem hg, hrs, ⟨fun _ h ↦ hi.1 (hrs h),
    fun m hm ↦ ⟨_, hkg _ hm, (hgt _ hm).1⟩⟩, _, hu, fun m hm ↦ ?_⟩
  obtain ⟨N, hN, hgt'⟩ := exists_omega_bound_finite ((finite_of_mem_omega hm).image (apply g))
    (by
      rintro _ ⟨n, hn, rfl⟩
      exact hi.1 (hrs (hkg n (isOrdinal_omega.isTransitive _ hm hn))))
  refine ⟨N, hN, fun k hk hNk ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_ran.mp hk
  have hn' := (ZFSet.pair_mem_prod.mp (hgf.1 hn)).1
  obtain rfl := (apply_eq_of_mem (isFunction_of_isFunc hgf) hn).symm
  exact (hgt n hn').2.mono (omega_subset_of_not_mem hn' hm fun h ↦
    ZFSet.mem_irrefl _ (hNk (hgt' _ ⟨n, h, rfl⟩)))

end LaverMasks

end TopologyByExample.Forcing
