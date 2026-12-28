/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Iterands
public import TopologyByExample.Forcing.ProperModels.Reals
import TopologyByExample.Forcing.Laver.DominatingReal
import TopologyByExample.Forcing.Mathias.Real
import TopologyByExample.Forcing.Miller.Real

/-!
# The reals added by Miller, Laver and Mathias forcing

Miller forcing adds a function which is not dominated by the ground model. Laver forcing and
Mathias forcing add a function which dominates the ground model. The range of the Mathias real is
an infinite set which no set of the ground model splits. These facts are stated for the iterands of
a countable support iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

variable {N : CTM.{u}}

/-- Miller forcing adds an unbounded function. -/
theorem addsUnbounded_miller : AddsUnbounded N (millerPoset N.carrier) := fun _ hH ↦
  ⟨_, millerReal_mem_omegaFunsIn N hH, fun _ hf ↦ millerReal_unbounded_ground hH hf⟩

/-- Laver forcing adds a dominating function. -/
theorem addsDominating_laver : AddsDominating N (laverPoset N.carrier) := fun _ hH ↦
  ⟨_, laverReal_mem_omegaFunsIn N hH, fun _ hf ↦ laverReal_dominates_ground N hH hf⟩

/-- Mathias forcing adds a dominating function. -/
theorem addsDominating_mathias : AddsDominating N (mathiasPoset N.carrier) := fun _ hH ↦ by
  have hr := Mathias.real_mem_omegaFunsIn N hH
  refine ⟨_, hr, fun f hf ↦ ?_⟩
  obtain ⟨m, hm, h⟩ := Mathias.real_dominates hH hf
  exact ⟨m, hm, fun n hn hmn ↦ (isOrdinal_omega.mem
    (apply_mem_codomain (mem_omegaFunsIn.mp hr).2 hn)).isTransitive _ (h n hn hmn)⟩

/-- Mathias forcing adds an infinite set which the ground model does not split. -/
theorem addsUnsplit_mathias : AddsUnsplit N (mathiasPoset N.carrier) := fun H hH ↦ by
  obtain ⟨hr, hrf⟩ := mem_omegaFunsIn.mp (Mathias.real_mem_omegaFunsIn N hH)
  have hri := isFunction_of_isFunc hrf
  let d := Mathias.real N.carrier H
  have hd {n} (hn : n ∈ ZFSet.omega) : apply d n ∈ ZFSet.omega := apply_mem_codomain hrf hn
  have hran {y} : y ∈ ran d ↔ ∃ n ∈ ZFSet.omega, y = apply d n := by
    refine mem_ran.trans ⟨fun ⟨n, hn⟩ ↦ ⟨n, (ZFSet.pair_mem_prod.mp (hrf.1 hn)).1,
      (apply_eq_of_mem hri hn).symm⟩, ?_⟩
    rintro ⟨n, hn, rfl⟩
    exact ⟨n, pair_apply_mem hri ((dom_eq_of_isFunc hrf).symm ▸ hn)⟩
  have hge (n : ℕ) : zfNat n ⊆ apply d (zfNat n) := by
    induction n with
    | zero => exact fun _ h ↦ (ZFSet.notMem_empty _ h).elim
    | succ n ih =>
      have h := Mathias.real_strictMono hH (zfNat_mem_omega (n + 1))
        (zfNat_mem_iff.mpr n.lt_succ_self)
      obtain ⟨a, ha⟩ := mem_omega_iff.mp (hd (zfNat_mem_omega n))
      obtain ⟨b, hb⟩ := mem_omega_iff.mp (hd (zfNat_mem_omega (n + 1)))
      change apply d _ ∈ apply d _ at h
      rw [ha, hb, zfNat_mem_iff] at h
      rw [ha, zfNat_subset_iff] at ih
      rw [hb, zfNat_subset_iff]
      omega
  have hinf : IsInfiniteSubOmega (ran d) := by
    refine ⟨fun y hy ↦ ?_, fun m hm ↦ ?_⟩
    · obtain ⟨n, hn, rfl⟩ := hran.mp hy
      exact hd hn
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨_, hran.mpr ⟨_, zfNat_mem_omega (m + 1), rfl⟩,
      hge (m + 1) (zfNat_mem_iff.mpr m.lt_succ_self)⟩
  -- A subset of the range which omits a tail of the values is finite.
  have hfin {Y m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) (hY : Y ⊆ ran d)
      (h : ∀ n ∈ ZFSet.omega, m ⊆ n → apply d n ∉ Y) : ¬ IsInfiniteSubOmega Y := by
    rintro ⟨-, hi⟩
    obtain ⟨y, hy, hmy⟩ := hi _ (hd hm)
    obtain ⟨n, hn, rfl⟩ := hran.mp (hY hy)
    refine h n hn ?_ hy
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
    refine zfNat_subset_iff.mpr (le_of_not_gt fun hji ↦ ?_)
    exact ZFSet.mem_asymm hmy
      (Mathias.real_strictMono hH (zfNat_mem_omega i) (zfNat_mem_iff.mpr hji))
  refine ⟨ran d, ran_mem hr, hinf, fun Z hZ ⟨h2, h3⟩ ↦ ?_⟩
  obtain ⟨m, hm, h | h⟩ := Mathias.real_homogeneous hH hZ
  · exact hfin hm (fun _ hy ↦ (ZFSet.mem_sdiff.mp hy).1)
      (fun n hn hmn hy ↦ (ZFSet.mem_sdiff.mp hy).2 (h n hn hmn)) h3
  · exact hfin hm (fun _ hy ↦ (ZFSet.mem_inter.mp hy).1)
      (fun n hn hmn hy ↦ h n hn hmn (ZFSet.mem_inter.mp hy).2) h2

variable {M : CTM.{u}}

/-- The Miller iterands add unbounded functions. -/
theorem supplies_miller_addsUnbounded : Supplies (millerIterSpec M) AddsUnbounded :=
  supplies_miller.mono fun _ _ h ↦ h ▸ addsUnbounded_miller

/-- The Laver iterands add dominating functions. -/
theorem supplies_laver_addsDominating : Supplies (laverIterSpec M) AddsDominating :=
  supplies_laver.mono fun _ _ h ↦ h ▸ addsDominating_laver

/-- The Mathias iterands add dominating functions. -/
theorem supplies_mathias_addsDominating : Supplies (mathiasIterSpec M) AddsDominating :=
  supplies_mathias.mono fun _ _ h ↦ h ▸ addsDominating_mathias

/-- The Mathias iterands add unsplit sets. -/
theorem supplies_mathias_addsUnsplit : Supplies (mathiasIterSpec M) AddsUnsplit :=
  supplies_mathias.mono fun _ _ h ↦ h ▸ addsUnsplit_mathias

end TopologyByExample.Forcing.ProperIteration
