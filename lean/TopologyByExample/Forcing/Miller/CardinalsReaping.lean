/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Dominating
public import TopologyByExample.Forcing.Cardinals.DominatingSentence
public import TopologyByExample.Forcing.Cohen.Dominating
public import TopologyByExample.Forcing.Principles.Miller
public import TopologyByExample.Forcing.Sequence.BinaryAll
import TopologyByExample.Forcing.Definability.Choice

/-!
# The bounding number from Miller reaping

For each member of the reaping family choose a function which always
takes a larger value in that member. A common bound would split each
member by the alternating intervals used in the proof of 𝔰 ≤ 𝔡.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace MillerReapingIn

private theorem next_points {B : ZFSet.{u}} (hB : B ∈ M)
    (hinf : ∀ b ∈ B, IsInfiniteSubOmega b) :
    ∃ F ∈ M, ZFSet.IsFunc B (omegaFunsIn M) F ∧
      ∀ b ∈ B, ∀ n ∈ ZFSet.omega, apply (apply F b) n ∈ b ∧ n ∈ apply (apply F b) n := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  let P (b f : ZFSet.{u}) := ∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
    ZFSet.pair n m ∈ f → m ∈ b ∧ n ∈ m
  have hd : Definable2 M P :=
    (Delta0Pred.ball_const ht hw (Delta0Pred.ball_const ht hw
      ((Delta0Pred.pair_mem ht hn 1 0 3).imp
        ((Delta0Pred.mem hn 0 2).and (Delta0Pred.mem hn 1 0))))).toDefinable
  obtain ⟨F, hF, hf, he⟩ := exists_selector_of_definable hB omegaFunsIn_mem hd (by
    intro b hb
    obtain ⟨hs, hu⟩ := hinf b hb
    obtain ⟨f, hm, hfn, h⟩ := exists_selector_of_definable hw (ht hB hb)
      (P := fun n m ↦ n ∈ m) (DefinablePred.mem hn 0 1) hu
    have hff : ZFSet.IsFunc ZFSet.omega ZFSet.omega f := by
      refine ⟨fun p hp ↦ ?_, hfn.2⟩
      obtain ⟨n, hn', m, hm', rfl⟩ := ZFSet.mem_prod.mp (hfn.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hn', hs hm'⟩
    refine ⟨f, mem_omegaFunsIn.mpr ⟨hm, hff⟩, fun n ha _ _ hp ↦ ?_⟩
    rw [← apply_eq_of_mem (isFunction_of_isFunc hfn) hp]
    exact ⟨apply_mem_codomain hfn ha, h n ha⟩)
  refine ⟨F, hF, hf, fun b hb n ha ↦ ?_⟩
  have hfn := (mem_omegaFunsIn.mp (apply_mem_codomain hf hb)).2
  exact he b hb n ha _ (apply_mem_codomain hfn ha)
    (pair_apply_mem (isFunction_of_isFunc hfn) ((dom_eq_of_isFunc hfn).symm ▸ ha))

theorem alternating {g : ZFSet.{u}} (hg : g ∈ omegaFunsIn M) :
    ∃ S ∈ powersetIn M ZFSet.omega, ∀ i j : ℕ, rndIterNat g i ≤ j →
      j < rndIterNat g (i + 1) → (zfNat.{u} j ∈ S ↔ i % 2 = 0) := by
  obtain ⟨hm, hf⟩ := mem_omegaFunsIn.mp hg
  have hs := singleton_mem hm
  have hi := hasInjectionIn_trans hs omega_mem aleph1In_mem (isCountableIn_singleton hm)
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  have hsub : ({g} : ZFSet.{u}) ⊆ omegaFunsIn M := fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hg
  obtain ⟨C, hC, -, hc, hr⟩ := rnd_build_split_family hs hi hsub
  obtain ⟨S, hS, he⟩ := hr g (ZFSet.mem_singleton.mpr rfl)
  refine ⟨S, (mem_powersetIn omega_mem).mpr ⟨trans hC hS, (hc S hS).1⟩, fun i j hlo hhi ↦ ?_⟩
  rw [he]
  refine ⟨?_, fun h ↦ ⟨i, h, hlo, hhi⟩⟩
  rintro ⟨k, heven, hle, hlt⟩
  have hmono : StrictMono (rndIterNat g) := fun _ _ h ↦ rndIterNat_strictMono hf h
  rcases lt_trichotomy i k with h | rfl | h
  · exact (not_le.mpr hhi ((hmono.monotone h).trans hle)).elim
  · exact heven
  exact (not_le.mpr hlt ((hmono.monotone h).trans hlo)).elim

/-- A reaping family of size at most ℵ₁ supplies an unbounded family of
functions of size at most ℵ₁. -/
theorem boundingNumberEqAleph1In (h : MillerReapingIn M) : BoundingNumberEqAleph1In M := by
  obtain ⟨B, hB, hi, hinf, hr⟩ := h
  obtain ⟨F, hF, hf, hp⟩ := next_points hB hinf
  have hi' := hasInjectionIn_trans (ran_mem hF) hB aleph1In_mem
    (hasInjectionIn_ran_of_func hB hF hf) hi
  refine ⟨ran F, ran_mem hF, hi', fun _ hx ↦ ?_, fun g hg ↦ ?_⟩
  · obtain ⟨b, hb⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hf.1 hb)).2
  obtain ⟨S, hS, hcol⟩ := alternating hg
  obtain ⟨b, hb, hmono⟩ := hr S hS
  have hfb := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hb)
  refine ⟨apply F b, mem_ran.mpr ⟨b, hfb⟩, ?_⟩
  rintro ⟨N, hN, hle⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hN
  have hG := (mem_omegaFunsIn.mp hg).2
  have hit (i : ℕ) (hki : k ≤ i) : ∃ y ∈ b, y ∈ S ↔ i % 2 = 0 := by
    obtain ⟨hy, hny⟩ := hp b hb _ (zfNat_mem_omega (rndIterNat g i))
    obtain ⟨j, hj⟩ := mem_omega_iff.mp ((hinf b hb).1 hy)
    obtain ⟨m, hm, hnext⟩ := rndIterNat_step hG i
    have hupper := hle _ (zfNat_mem_omega (rndIterNat g i))
      (zfNat_subset_iff.mpr (hki.trans (rndIterNat_ge_self hG i)))
    rw [hj, hm, zfNat_subset_iff] at hupper
    rw [hj, zfNat_mem_iff] at hny
    refine ⟨_, hy, ?_⟩
    rw [hj]
    exact hcol i j hny.le (by omega)
  rcases hmono with hsub | hdisj
  · obtain ⟨y, hy, he⟩ := hit (2 * k + 1) (by omega)
    have := he.mp (hsub hy)
    omega
  obtain ⟨y, hy, he⟩ := hit (2 * k) (by omega)
  have hem : y ∈ b ∩ S := ZFSet.mem_inter.mpr ⟨hy, he.mpr (by omega)⟩
  rw [hdisj] at hem
  exact ZFSet.notMem_empty _ hem

/-- Miller reaping precludes Martin's axiom for ℵ₁ dense sets. -/
theorem not_martinAxiomAleph1In (h : MillerReapingIn M) : ¬ MartinAxiomAleph1In M :=
  fun hma ↦ martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In hma
    h.boundingNumberEqAleph1In

end MillerReapingIn

end TopologyByExample.Forcing
