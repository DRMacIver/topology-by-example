/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OldReals.GroundFamily
import TopologyByExample.Forcing.Model.Naturals

/-!
# Ground relations and their paired codes

A relation on the natural numbers is in the ground model if and only if its code is
an old real. Thus domination by ground functions and localisation by ground slaloms
give the principle for the family of old reals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

universe u

namespace TopologyByExample.Forcing.OldReals

open TransitiveModel PartitionTight TreePoset FormulaMeta

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : ZFSet.{u}}

/-- Separate the paired codes of the members of a ground relation. -/
private theorem codesGraph_of_mem (ht : T ∈ V) : CodesGraph (powersetIn V ZFSet.omega) T := by
  have hu : Uniform.{u} fun _ _ ρ ↦ ∃ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega,
      ρ 1 = numPair n k ∧ ZFSet.pair n k ∈ ρ 0 := by uform_auto [term_numPair]
  have hd : Definable1 V fun q ↦ ∃ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega,
      q = numPair n k ∧ ZFSet.pair n k ∈ T :=
    ((uniform_toDefinablePred hu V).spec ht).of_iff fun _ _ ↦ Iff.rfl
  refine ⟨_, (mem_powersetIn omega_mem).mpr ⟨sep_mem_of_definable hd omega_mem,
    ZFSet.sep_subset⟩, forall_mem_omega.mpr fun n ↦ forall_mem_omega.mpr fun k ↦ ?_⟩
  simp only [ZFSet.mem_sep, exists_mem_omega, numPair_zfNat, zfNat_mem_omega, true_and,
    zfNat_injective.eq_iff, Nat.pair_eq_pair]
  exact ⟨fun ⟨_, _, ⟨e₁, e₂⟩, h⟩ ↦ e₁ ▸ e₂ ▸ h, fun h ↦ ⟨_, _, ⟨rfl, rfl⟩, h⟩⟩

/-- Recover a relation on natural numbers from its ground code by separation. -/
private theorem mem_of_codesGraph (h : CodesGraph (powersetIn V ZFSet.omega) T)
    (hs : T ⊆ ZFSet.prod ZFSet.omega ZFSet.omega) : T ∈ V := by
  obtain ⟨s, hsV, hc⟩ := h
  have hu : Uniform.{u} fun _ _ ρ ↦ numPair (ρ 1) (ρ 2) ∈ ρ 0 := by uform_auto [term_numPair]
  have hd : Definable2 V fun n k ↦ numPair n k ∈ s :=
    ((uniform_toDefinablePred hu V).spec (trans (powersetIn_mem omega_mem) hsV)).of_iff
      fun _ _ ↦ Iff.rfl
  convert pairSep_mem hd omega_mem omega_mem using 1
  ext z
  rw [ZFSet.mem_pairSep]
  constructor
  · intro hz
    obtain ⟨n, hn, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
    exact ⟨n, hn, k, hk, rfl, (hc n hn k hk).mpr hz⟩
  · rintro ⟨n, hn, k, hk, rfl, h⟩
    exact (hc n hn k hk).mp h

/-- The old reals witness the principle when the old functions still dominate and
their small subfamilies are localised by old slaloms. -/
public theorem OldIn.of_extension {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    (h : V ⊆ W) (ho : powersetIn V ZFSet.omega ∈ W) (hf : omegaFunsIn V ∈ W)
    (hd : IsDominatingIn W (omegaFunsIn V))
    (hl : ∀ A ∈ W, A ⊆ omegaFunsIn V → HasInjectionIn W A (aleph1In W) →
      ∃ T ∈ V, LocalizesIn W A T) : OldIn W := by
  have hs : ∀ s ∈ powersetIn V ZFSet.omega, s ⊆ ZFSet.omega :=
    fun _ hs ↦ ((mem_powersetIn omega_mem).mp hs).2
  refine ⟨_, ho, ?_, (arithmeticFamily_iff hs).mpr ?_, ?_, ?_⟩
  · exact fun s hs' ↦ (mem_powersetIn omega_mem).mpr ⟨trans ho hs', hs s hs'⟩
  · have e : reals (powersetIn V ZFSet.omega) = reals V := Set.ext fun S ↦
      (mem_powersetIn omega_mem).trans (and_iff_left (natSet_subset S))
    rw [e]
    exact arithClosed_reals
  · intro g hg
    obtain ⟨f, hf', hgf⟩ := hd.2 g hg
    obtain ⟨hV, hfun⟩ := mem_omegaFunsIn.mp hf'
    exact ⟨_, mem_omegaFunsIn.mpr ⟨trans hf hf', hfun⟩, codesGraph_of_mem hV, hgf⟩
  · intro A ha hA hi hc
    obtain ⟨T, ht, hT⟩ := hl A ha (fun f hfa ↦ by
      have hfun := (mem_omegaFunsIn.mp (hA hfa)).2
      exact mem_omegaFunsIn.mpr ⟨mem_of_codesGraph (hc f hfa) hfun.1, hfun⟩) hi
    exact ⟨_, h ht, codesGraph_of_mem ht, hT⟩

end TopologyByExample.Forcing.OldReals
