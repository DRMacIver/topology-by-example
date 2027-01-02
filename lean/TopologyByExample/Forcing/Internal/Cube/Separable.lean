/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.OldOpens
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Cardinals.Powerset
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The density of a binary cube inside a transitive model

Given a real code for each coordinate, a finite set of natural numbers distinguishes
the codes of any given finite family of coordinates. Prescribing values for the resulting
finite patterns suffices to meet every basic neighbourhood. The construction gives a
countable dense set in the model. Conversely, a dense set distinguishes each pair of
coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {I F e : ZFSet.{u}}

/-- A finite set of bit positions distinguishes any finite family of distinct reals. -/
private theorem distinguishing_bits (hI : I ∈ M)
    (hi : IsInjection I (powersetIn M ZFSet.omega) e) (hF : F ∈ finSubsetsIn M I) :
    ∃ K ∈ finSubsetsIn M ZFSet.omega,
      ∀ i ∈ F, ∀ j ∈ F, apply e i ∩ K = apply e j ∩ K → i = j := by
  have hFs := subset_of_mem_finSubsetsIn hI hF
  have hs (i) (hi' : i ∈ F) : apply e i ⊆ ZFSet.omega :=
    ((mem_powersetIn omega_mem).mp (apply_mem_codomain hi.1 (hFs hi'))).2
  let S := {i | i ∈ F}
  have hp : ∀ p ∈ S ×ˢ S, ∃ n ∈ ZFSet.omega,
      (n ∈ apply e p.1 ↔ n ∈ apply e p.2) → p.1 = p.2 := by
    rintro ⟨i, j⟩ ⟨hif, hjf⟩
    change ∃ n ∈ ZFSet.omega, (n ∈ apply e i ↔ n ∈ apply e j) → i = j
    by_contra! hn
    have he : apply e i = apply e j := ZFSet.ext fun n ↦
      ⟨fun h ↦ (hn n (hs i hif h)).1.mp h, fun h ↦ (hn n (hs j hjf h)).1.mpr h⟩
    exact (hn _ ZFSet.omega_zero).2 (hi.apply_inj (hFs hif) (hFs hjf) he)
  choose! n hn hd using hp
  have hfin := finite_of_mem_finSubsetsIn hI hF
  obtain ⟨K, hK, he⟩ := exists_mem_finSubsetsIn (M := M) omega_mem
    ((hfin.prod hfin).image n) (by rintro _ ⟨p, hp, rfl⟩; exact hn p hp)
  refine ⟨K, hK, fun i hi j hj heq ↦ hd (i, j) ⟨hi, hj⟩ ?_⟩
  have hnK := (he _).mpr ⟨(i, j), ⟨hi, hj⟩, rfl⟩
  have h := ZFSet.ext_iff.mp heq (n (i, j))
  rwa [ZFSet.mem_inter, ZFSet.mem_inter, and_iff_left hnK, and_iff_left hnK] at h

/-- Any prescribed values on a finite family of coordinates can be read from a finite
set of bit positions and a finite list of accepted patterns on those positions. -/
private theorem finite_patterns (hI : I ∈ M)
    (hi : IsInjection I (powersetIn M ZFSet.omega) e) (hF : F ∈ finSubsetsIn M I)
    (x : ZFSet.{u}) :
    ∃ K ∈ finSubsetsIn M ZFSet.omega, ∃ B ∈ finSubsetsIn M (finSubsetsIn M ZFSet.omega),
      ∀ i ∈ F, apply e i ∩ K ∈ B ↔ i ∈ x := by
  obtain ⟨K, hK, hsep⟩ := distinguishing_bits hI hi hF
  have hfin := (finite_of_mem_finSubsetsIn hI hF).sep fun i ↦ i ∈ x
  obtain ⟨B, hB, he⟩ := exists_mem_finSubsetsIn (finSubsetsIn_mem (M := M) omega_mem)
    (hfin.image fun i ↦ apply e i ∩ K) (by
      rintro _ ⟨i, -, rfl⟩
      exact mem_finSubsetsIn_of_subset omega_mem hK fun _ hn ↦ (ZFSet.mem_inter.mp hn).2)
  refine ⟨K, hK, B, hB, fun i hi ↦ (he _).trans ⟨?_, fun hx ↦ ⟨i, ⟨hi, hx⟩, rfl⟩⟩⟩
  rintro ⟨j, ⟨hj, hx⟩, heq⟩
  exact hsep j hj i hi heq ▸ hx

/-- Real codes for the coordinates give a countable dense subset of the cube. -/
theorem separable_of_small (hI : I ∈ M) (hi : Internal.Small M I) :
    Internal.Separable M (powersetIn M I) (opens M I) := by
  obtain ⟨e, heM, hi⟩ := hi
  let K₀ := finSubsetsIn M ZFSet.omega
  let B₀ := finSubsetsIn M K₀
  have hK₀ : K₀ ∈ M := finSubsetsIn_mem omega_mem
  have hB₀ : B₀ ∈ M := finSubsetsIn_mem hK₀
  let P (p y : ZFSet.{u}) := ∀ K ∈ K₀, ∀ B ∈ B₀, p = ZFSet.pair K B →
    ∀ i ∈ I, i ∈ y ↔ apply e i ∩ K ∈ B
  have hp : ∀ p ∈ ZFSet.prod K₀ B₀, ∃ y ∈ powersetIn M I, P p y := by
    intro p hp
    obtain ⟨K, hK, B, hB, rfl⟩ := ZFSet.mem_prod.mp hp
    refine ⟨ZFSet.sep (fun i ↦ apply e i ∩ K ∈ B) I,
      (mem_powersetIn hI).mpr ⟨by in_model, ZFSet.sep_subset⟩,
      fun K' _ B' _ he' i hi ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ZFSet.mem_sep.trans (and_iff_right hi)
  obtain ⟨f, hf, hff, hP⟩ := exists_selector_of_definable (P := P) (prod_mem hK₀ hB₀)
    (powersetIn_mem hI) (by zfdef) hp
  have hc : IsCountableIn M K₀ := isCountableIn_finSubsetsIn_omega
  refine ⟨ran f, (mem_powersetIn (powersetIn_mem hI)).mpr ⟨ran_mem hf, ?_⟩,
    isCountableIn_ran (prod_mem hK₀ hB₀)
      (isCountableIn_prod hK₀ hB₀ hc (isCountableIn_finSubsetsIn hK₀ hc)) hf hff,
    fun x _ U hU hxU ↦ ?_⟩
  · intro y hy
    obtain ⟨p, hp⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hff.1 hp)).2
  · obtain ⟨F, hF, ho⟩ := ((mem_opens hI).mp hU).2 x hxU
    obtain ⟨K, hK, B, hB, he⟩ := finite_patterns hI hi hF x
    have hp : ZFSet.pair K B ∈ ZFSet.prod K₀ B₀ := ZFSet.pair_mem_prod.mpr ⟨hK, hB⟩
    exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hff hp⟩,
      ho _ (apply_mem_codomain hff hp) fun i hif ↦
        (hP _ hp K hK B hB rfl i (subset_of_mem_finSubsetsIn hI hF hif)).trans (he i hif)⟩

/-- Equality on a dense set forces two coordinates to coincide. -/
private theorem dense_separates (hI : I ∈ M) {D i j : ZFSet.{u}}
    (hd : ∀ x ∈ powersetIn M I, Internal.Adherent (opens M I) D x)
    (hi : i ∈ I) (hj : j ∈ I) (he : ∀ x ∈ D, i ∈ x ↔ j ∈ x) : i = j := by
  have hF := insert_mem_finSubsetsIn hI hi (singleton_mem_finSubsetsIn hI hj)
  have hx := singleton_point hI hi
  obtain ⟨z, hz, hc⟩ := hd _ hx _ (cylinder_open hI hF hx) (self_mem_cylinder _ hx)
  have ha := (mem_cylinder.mp hc).2
  have hiz := (ha i (ZFSet.mem_insert _ _)).mpr (ZFSet.mem_singleton.mpr rfl)
  exact (ZFSet.mem_singleton.mp ((ha j
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))).mp ((he z hz).mp hiz))).symm

/-- The coordinates inject into the power set of any dense subset. -/
theorem coordinates_inject (hI : I ∈ M) {D : ZFSet.{u}} (hD : D ∈ M)
    (hd : ∀ x ∈ powersetIn M I, Internal.Adherent (opens M I) D x) :
    HasInjectionIn M I (powersetIn M D) := by
  let P (i S : ZFSet.{u}) := ∀ z ∈ D, z ∈ S ↔ i ∈ z
  refine hasInjectionIn_of_selector (P := P) hI (powersetIn_mem hD) (by zfdef) ?_ ?_
  · intro i hi
    exact ⟨ZFSet.sep (fun z ↦ i ∈ z) D,
      (mem_powersetIn hD).mpr ⟨by in_model, ZFSet.sep_subset⟩,
      fun _ hz ↦ ZFSet.mem_sep.trans (and_iff_right hz)⟩
  · intro i hi j hj S _ hsi hsj
    exact dense_separates hI hd hi hj fun z hz ↦ (hsi z hz).symm.trans (hsj z hz)

/-- A binary cube is separable exactly when it has at most continuum many coordinates. -/
theorem separable_iff_small (hI : I ∈ M) :
    Internal.Separable M (powersetIn M I) (opens M I) ↔ Internal.Small M I := by
  refine ⟨?_, separable_of_small hI⟩
  rintro ⟨D, hD, hc, hd⟩
  have hDM := trans (powersetIn_mem (powersetIn_mem hI)) hD
  exact hasInjectionIn_trans hI (powersetIn_mem hDM) (powersetIn_mem omega_mem)
    (coordinates_inject hI hDM hd) (hasInjectionIn_powersetIn_of_hasInjectionIn hDM omega_mem hc)

/-- The internal cube on `ω₁` is separable in every transitive model. -/
theorem separable_alephOne (M : Set ZFSet.{u}) [TransitiveModel M] :
    Internal.Separable M (powersetIn M (aleph1In M)) (opens M (aleph1In M)) :=
  separable_of_small aleph1In_mem (hasInjectionIn_cardSuccIn_powersetIn omega_mem)

end TopologyByExample.Forcing.InternalCube
