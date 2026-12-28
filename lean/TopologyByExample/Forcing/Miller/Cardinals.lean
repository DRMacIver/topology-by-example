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
# Internal cardinal consequences of Miller approximation

Apply approximation to a constant family of tests. A witness must exceed
each test at some coordinate. To rule out a small eventually dominating
family, enlarge it by taking upper bounds with all constant functions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace MillerApproximationIn

/-- Every family of tests of size at most ℵ₁ misses a function for the
pointwise order. -/
theorem exists_escape (h : MillerApproximationIn M) {D : ZFSet.{u}} (hD : D ∈ M)
    (hs : D ⊆ omegaFunsIn M) (hi : HasInjectionIn M D (aleph1In M)) :
    ∃ d ∈ omegaFunsIn M, ∀ b ∈ D, ∃ n ∈ ZFSet.omega, apply b n ∈ apply d n := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hA := funsIn_mem hw (powersetIn_mem hw)
  obtain ⟨F, hF, hf, he⟩ := exists_selector_of_definable hA (powersetIn_mem omegaFunsIn_mem)
    (P := fun _ y ↦ y = D) (DefinablePred.eq_const hD 1)
    fun _ _ ↦ ⟨D, (mem_powersetIn omegaFunsIn_mem).mpr ⟨hD, hs⟩, rfl⟩
  obtain ⟨d, hd, hd'⟩ := h F hF hf (fun a ha ↦ by rw [he a ha]; exact hi)
  obtain ⟨a, ha, hh⟩ := hd' ∅ ((mem_powersetIn hw).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩)
  rw [he a ha] at hh
  refine ⟨d, hd, fun b hb ↦ ?_⟩
  obtain ⟨n, hn, hn', -⟩ := hh b hb
  exact ⟨n, hn, hn'⟩

/-- Under CH one could use all functions as tests, including the
function produced by approximation. -/
theorem not_chIn (h : MillerApproximationIn M) : ¬ CHIn M := by
  intro hCH
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hp := prod_mem hw hw
  have hs : omegaFunsIn M ⊆ powersetIn M (ZFSet.prod ZFSet.omega ZFSet.omega) := by
    intro f hf
    obtain ⟨hm, hF⟩ := mem_omegaFunsIn.mp hf
    exact (mem_powersetIn hp).mpr ⟨hm, hF.1⟩
  have hi := hasInjectionIn_trans omegaFunsIn_mem (powersetIn_mem hw) aleph1In_mem
    (hasInjectionIn_trans omegaFunsIn_mem (powersetIn_mem hp) (powersetIn_mem hw)
      (hasInjectionIn_of_subset omegaFunsIn_mem hs)
      (hasInjectionIn_powersetIn_of_hasInjectionIn hp hw hasInjectionIn_omega_prod_omega)) hCH
  obtain ⟨d, hd, ht⟩ := h.exists_escape omegaFunsIn_mem (fun _ hz ↦ hz) hi
  obtain ⟨n, -, hn⟩ := ht d hd
  exact ZFSet.mem_irrefl _ hn

theorem upper {k z : ZFSet.{u}} (hk : k ∈ ZFSet.omega) (hz : z ∈ ZFSet.omega) :
    ∃ m ∈ ZFSet.omega, k ⊆ m ∧ z ⊆ m := by
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hz
  exact ⟨_, zfNat_mem_omega (max i j), zfNat_subset_iff.mpr (le_max_left _ _),
    zfNat_subset_iff.mpr (le_max_right _ _)⟩

private def Above (f k n m : ZFSet.{u}) : Prop :=
  k ⊆ m ∧ ∀ z ∈ ZFSet.omega, ZFSet.pair n z ∈ f → z ⊆ m

private theorem above_def (f k n m : ℕ) :
    Delta0Pred M (fun ρ ↦ Above (ρ f) (ρ k) (ρ n) (ρ m)) := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  exact (Delta0Pred.subset ht hn k m).and (Delta0Pred.ball_const ht omega_mem
    ((Delta0Pred.pair_mem ht hn (n + 1) 0 (f + 1)).imp
      (Delta0Pred.subset ht hn 0 (m + 1))))

private theorem exists_above {f k : ZFSet.{u}} (hf : f ∈ omegaFunsIn M)
    (hk : k ∈ ZFSet.omega) :
    ∃ g ∈ omegaFunsIn M, ∀ n ∈ ZFSet.omega, Above f k n (apply g n) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨hfm, hF⟩ := mem_omegaFunsIn.mp hf
  have hdef : Definable2 M (Above f k) :=
    (((above_def 0 1 2 3).spec hfm).spec (trans hw hk)).toDefinable
  obtain ⟨g, hg, hG, h⟩ := exists_selector_of_definable hw hw hdef (by
    intro n hn
    obtain ⟨m, hm, hkm, hfm⟩ := upper hk (apply_mem_codomain hF hn)
    exact ⟨m, hm, hkm, fun z _ hz ↦ apply_eq_of_mem (isFunction_of_isFunc hF) hz ▸ hfm⟩)
  exact ⟨g, mem_omegaFunsIn.mpr ⟨hg, hG⟩, h⟩

private theorem exists_table {D : ZFSet.{u}} (hD : D ∈ M) (hs : D ⊆ omegaFunsIn M) :
    ∃ G ∈ M, ZFSet.IsFunc (ZFSet.prod D ZFSet.omega) (omegaFunsIn M) G ∧
      ∀ f ∈ D, ∀ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
        k ⊆ apply (apply G (ZFSet.pair f k)) n ∧
          apply f n ⊆ apply (apply G (ZFSet.pair f k)) n := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  let R (p g : ZFSet.{u}) := ∃ f ∈ D, ∃ k ∈ ZFSet.omega, p = ZFSet.pair f k ∧
    ∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, ZFSet.pair n m ∈ g → Above f k n m
  have hdef : Definable2 M R :=
    (Delta0Pred.bex_const ht hD (Delta0Pred.bex_const ht hw
      ((Delta0Pred.isPair ht hn 1 0 2).and (Delta0Pred.ball_const ht hw
        (Delta0Pred.ball_const ht hw ((Delta0Pred.pair_mem ht hn 1 0 5).imp
          (above_def 3 2 1 0))))))).toDefinable
  obtain ⟨G, hg, hG, hr⟩ := exists_selector_of_definable (prod_mem hD hw) omegaFunsIn_mem hdef (by
    intro p hp
    obtain ⟨f, hf, k, hk, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨g, hg, ha⟩ := exists_above (hs hf) hk
    refine ⟨g, hg, f, hf, k, hk, rfl, fun n h m _ hm ↦ ?_⟩
    rw [← apply_eq_of_mem (isFunction_of_isFunc (mem_omegaFunsIn.mp hg).2) hm]
    exact ha n h)
  refine ⟨G, hg, hG, fun f hf k hk n h ↦ ?_⟩
  have hp := ZFSet.pair_mem_prod.mpr ⟨hf, hk⟩
  obtain ⟨_, _, _, _, he, ha⟩ := hr _ hp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  have hf' := (mem_omegaFunsIn.mp (hs hf)).2
  have hg' := (mem_omegaFunsIn.mp (apply_mem_codomain hG hp)).2
  have hb := ha n h _ (apply_mem_codomain hg' h)
    (pair_apply_mem (isFunction_of_isFunc hg') ((dom_eq_of_isFunc hg').symm ▸ h))
  exact ⟨hb.1, hb.2 _ (apply_mem_codomain hf' h)
    (pair_apply_mem (isFunction_of_isFunc hf') ((dom_eq_of_isFunc hf').symm ▸ h))⟩

theorem prefix_bound {d : ZFSet.{u}} (hd : d ∈ omegaFunsIn M) {N : ZFSet.{u}}
    (hN : N ∈ ZFSet.omega) : ∃ k ∈ ZFSet.omega, ∀ n ∈ N, apply d n ⊆ k := by
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hN
  clear hN
  induction i with
  | zero => exact ⟨∅, ZFSet.omega_zero, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  | succ i ih =>
    obtain ⟨j, hj, hb⟩ := ih
    obtain ⟨k, hk, hjk, hdk⟩ := upper hj
      (apply_mem_codomain (mem_omegaFunsIn.mp hd).2 (zfNat_mem_omega i))
    refine ⟨k, hk, fun n hn ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hn with rfl | h
    · exact hdk
    exact fun _ hx ↦ hjk (hb _ h hx)

/-- Enlarge the tests by taking upper bounds with every constant to
escape each test infinitely often. -/
theorem not_dominatingNumberEqAleph1In (h : MillerApproximationIn M) :
    ¬ DominatingNumberEqAleph1In M := by
  rintro ⟨D, hD, hi, hs, hdom⟩
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hp := prod_mem hD hw
  obtain ⟨G, hg, hG, hb⟩ := exists_table hD hs
  have hr : HasInjectionIn M (ran G) (ZFSet.prod D ZFSet.omega) := by
    have hf := (isFunction_of_isFunc hG).isFunc_dom_ran
    rw [dom_eq_of_isFunc hG] at hf
    refine hasInjectionIn_of_hasSurjectionIn (ran_mem hg) hp ⟨G, hg, hf, fun b hbr ↦ ?_⟩
    obtain ⟨p, hpb⟩ := mem_ran.mp hbr
    exact ⟨p, (ZFSet.pair_mem_prod.mp (hG.1 hpb)).1, hpb⟩
  have hi' := hasInjectionIn_trans (ran_mem hg) hp aleph1In_mem hr
    (hasInjectionIn_trans hp (prod_mem aleph1In_mem hw) aleph1In_mem
      (hasInjectionIn_prod_map hD hw aleph1In_mem hw hi (hasInjectionIn_refl hw))
      (hasInjectionIn_infinite_ord_prod_omega aleph1In_mem isOrdinal_aleph1In
        omega_subset_aleph1In))
  have hs' : ran G ⊆ omegaFunsIn M := by
    intro b hbr
    obtain ⟨p, hpb⟩ := mem_ran.mp hbr
    exact (ZFSet.pair_mem_prod.mp (hG.1 hpb)).2
  obtain ⟨d, hd, he⟩ := h.exists_escape (ran_mem hg) hs' hi'
  obtain ⟨f, hf, N, hN, hle⟩ := hdom d hd
  obtain ⟨k, hk, hdk⟩ := prefix_bound hd hN
  have hp' := ZFSet.pair_mem_prod.mpr ⟨hf, hk⟩
  have hm := pair_apply_mem (isFunction_of_isFunc hG) ((dom_eq_of_isFunc hG).symm ▸ hp')
  obtain ⟨n, hn, hlt⟩ := he _ (mem_ran.mpr ⟨_, hm⟩)
  obtain ⟨hk', hf'⟩ := hb f hf k hk n hn
  apply ZFSet.mem_irrefl (apply (apply G (ZFSet.pair f k)) n)
  by_cases hsmall : n ∈ N
  · exact hk' (hdk _ hsmall hlt)
  have hsub : N ⊆ n := by
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
    exact zfNat_subset_iff.mpr (le_of_not_gt (mt zfNat_mem_iff.mpr hsmall))
  exact hf' (hle n hn hsub hlt)

end MillerApproximationIn

end TopologyByExample.Forcing
