/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverMasks.Codes
public import TopologyByExample.Forcing.LaverBlocks.Windows
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Localizing the bounded codes

The tail of a Laver iteration localizes the codes at the bounds given
by the first generic real. Keep only entries no greater than the bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing
namespace LaverMasks

open TransitiveModel

open PartitionForcing ProperPreservation AgreementSlalom

variable {L M V W : Set ZFSet.{u}} [TransitiveModel L] [TransitiveModel M]
  [TransitiveModel V] [TransitiveModel W] {C d x : ZFSet.{u}}

/-- Codes for the true set occur in a slalom in the first extension.
The sequence of widths is already in the ground model. -/
theorem localize (hVW : V ⊆ W) (h : Localizes L V W)
    (hc : C ∈ W) (hi : IsInjection (finSubsetsIn M ZFSet.omega) ZFSet.omega C)
    (hd : d ∈ omegaFunsIn V) (hx : x ∈ W) :
    ∃ w ∈ omegaFunsIn L, ∃ A ∈ V, IsFunction A ∧ dom A = ZFSet.omega ∧
      ∀ n ∈ ZFSet.omega, apply A n ⊆ insert (apply d n) (apply d n) ∧
        HasInjectionIn V (apply A n) (apply w n) ∧
        ∃ i ∈ apply A n, Records C x (apply d n) i := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨hdV, hf⟩ := mem_omegaFunsIn.mp hd
  have hdW := hVW hdV
  have hp : Definable2 W (fun n i ↦ Records C x (apply d n) i) := by
    unfold Records Room Close Bit
    zfdef
  obtain ⟨f, hfw, hff, hr⟩ := exists_selector_of_definable (hVW hω) (hVW hω) hp
    fun n hn ↦ exists_records hi x (apply_mem_codomain hf hn)
  let F := ZFSet.pairSep (fun n i ↦ i ⊆ apply d n) ZFSet.omega ZFSet.omega
  have hF : F ∈ V := pairSep_mem (by zfdef) hω hω
  have hs : F ⊆ ZFSet.prod ZFSet.omega ZFSet.omega := by
    intro p hp
    obtain ⟨n, hn, i, hi, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hi⟩
  have hsub (n i) (ha : ZFSet.pair n i ∈ F) : i ∈ insert (apply d n) (apply d n) := by
    obtain ⟨hn, hi, he⟩ := pair_mem_pairSep.mp ha
    exact ZFSet.mem_insert_iff.mpr (((isOrdinal_omega.mem hi).subset_iff_eq_or_mem
      (isOrdinal_omega.mem (apply_mem_codomain hf hn))).mp he)
  obtain ⟨γ, hγ⟩ := exists_width_succ (L := L)
  obtain ⟨S, hS, hfs⟩ := h _ γ hγ (fun k ↦ ⟨k, fun n hn ↦ by omega⟩)
    (fun n ↦ by omega) _ omega_mem F hF hs
    (fun n ↦ (finite_of_mem_omega (ZFSet.omega_succ
      (apply_mem_codomain hf (zfNat_mem_omega n)))).subset fun _ hh ↦ hsub _ _ hh)
    f hfw hff (by
      intro p hp
      obtain ⟨n, hn, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hp)
      have he := (hr n hn).1
      rw [apply_eq_of_mem (isFunction_of_isFunc hff) hp] at he
      exact pair_mem_pairSep.mpr ⟨hn, hi, he⟩)
  have hSV := hS.mem
  let P (n a : ZFSet.{u}) := ∀ i ∈ ZFSet.omega, i ∈ a ↔
    ZFSet.pair n i ∈ F ∧ ZFSet.pair n i ∈ S
  have hd' : Definable2 V P := by unfold P; zfdef
  obtain ⟨A, hA, hAf, ha⟩ := exists_selector_of_definable hω (powersetIn_mem hω) hd' fun n hn ↦
    ⟨ZFSet.sep (fun i ↦ ZFSet.pair n i ∈ F ∧ ZFSet.pair n i ∈ S) ZFSet.omega,
      (mem_powersetIn hω).mpr ⟨sep_mem_of_definable (by have := trans hω hn; zfdef) hω,
      ZFSet.sep_subset⟩, fun i hi ↦ ZFSet.mem_sep.trans (and_iff_right hi)⟩
  refine ⟨γ, mem_omegaFunsIn.mpr ⟨hγ.mem, hγ.func⟩, A, hA, isFunction_of_isFunc hAf,
    dom_eq_of_isFunc hAf, fun n hn ↦ ?_⟩
  have he := (mem_powersetIn hω).mp (apply_mem_codomain hAf hn)
  refine ⟨fun i hi ↦ hsub n i ((ha n hn i (he.2 hi)).mp hi).1, ?_, apply f n, ?_, hr n hn⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [apply_eq_of_mem (isFunction_of_isFunc hγ.func) (hγ.val n)]
    apply (hasInjectionIn_iff_size he.1 (trans hω (zfNat_mem_omega _))
      (size_zfNat _ ▸ ENat.natCast_ne_top _)).mpr
    rw [size_zfNat]
    exact (Set.encard_le_encard (show {i | i ∈ apply A (zfNat n)} ⊆ slice S n from
      fun i hi ↦ ((ha _ hn i (he.2 hi)).mp hi).2)).trans (hS.bound n)
  apply (ha n hn _ (apply_mem_codomain hff hn)).mpr
  exact ⟨pair_mem_pairSep.mpr ⟨hn, apply_mem_codomain hff hn, (hr n hn).1⟩,
    hfs (pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hn))⟩

end LaverMasks

end TopologyByExample.Forcing
