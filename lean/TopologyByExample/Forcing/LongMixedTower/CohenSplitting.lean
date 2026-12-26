/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Ground
public import TopologyByExample.Forcing.Layer017
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.CohenSymmetry.FiniteMeet
import TopologyByExample.Forcing.CohenSymmetry.Names
import TopologyByExample.Forcing.Layer010
import TopologyByExample.Forcing.Layer016
import TopologyByExample.Forcing.Layer018
import all TopologyByExample.Forcing.SplittingCompacta.Cohen

/-!
# An eventually splitting sequence of Cohen reals

After `ω₁` Cohen reals are added to any model, the sequence of these reals eventually splits every
infinite set of natural numbers: a name for such a set uses only countably many of the reals, and
every other real splits the set.

The proof is adapted from `TopologyByExample.Forcing.SplittingCompacta.Cohen`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta

open TransitiveModel CohenSymmetry Hechler

/-- **Cohen reals.** After `ω₁` Cohen reals are added to any model there is an eventually splitting
sequence of length `ω₁`. -/
theorem cohenPoset_exists_eventuallySplits (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (aleph1In M.carrier) aleph1In_mem) G) :
    ∃ A ∈ (M.extend _ hG).carrier,
      EventuallySplits (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  have hκ : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  let P := cohenPoset M.carrier (aleph1In M.carrier) hκ
  let V := (M.extend P hG).carrier
  have hccc : HasCCC M.carrier P := cohenPoset_hasCCC hκ
  have hsub : M.carrier ⊆ V := subset_genericExtension P hG.one_mem
  have hg : genericSet P G ∈ V := genericSet_mem_genericExtension P hG.toIsFilter
  have hgm {p : ZFSet.{u}} : p ∈ genericSet P G ↔ p ∈ G := mem_genericSet hG.subset
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hωM : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  let r := ZFSet.sep (fun z ↦ ∃ p ∈ genericSet P G, ZFSet.pair z (zfNat 1) ∈ p)
    (ZFSet.prod (aleph1In M.carrier) ZFSet.omega)
  have hr : r ∈ V := sep_mem_of_definable (by zfdef) (prod_mem (hsub hκ) hω)
  refine ⟨r, hr, ?_⟩
  rintro _ ⟨τ, hτ, hτn, rfl⟩ hinf
  obtain ⟨F, hF, -, hFm⟩ := ccc_nice_antichain_map M P hωM hτ hτn
  have hAP := antichainsIn_mem P
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hωM hAP).mp hF
  have hff := isFunction_of_isFunc hFf
  have hFp {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) : ZFSet.pair n (apply F n) ∈ F :=
    pair_apply_mem hff ((dom_eq_of_isFunc hFf).symm ▸ hn)
  have hFA {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) :=
    (mem_antichainsIn P).mp (apply_mem_codomain hFf hn)
  -- the coordinates which the name uses
  let U := ZFSet.sUnion (ran F)
  have hUM : U ∈ M.carrier := sUnion_mem (ran_mem hFM)
  have hran {A : ZFSet.{u}} (hA : A ∈ ran F) : ∃ n ∈ ZFSet.omega.{u}, A = apply F n := by
    obtain ⟨n, hn⟩ := mem_ran.mp hA
    exact ⟨n, (ZFSet.pair_mem_prod.mp (hFf.1 hn)).1, (apply_eq_of_mem hff hn).symm⟩
  have hUc : IsCountableIn M.carrier U := by
    refine isCountableIn_sUnion_of_isCountableIn (ran_mem hFM) ?_ fun A hA ↦ ?_
    · refine hasInjectionIn_of_hasSurjectionIn (ran_mem hFM) hωM ⟨F, hFM, ⟨fun z hz ↦ ?_, hFf.2⟩,
        fun y hy ↦ ?_⟩
      · obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩
      · obtain ⟨x, hx⟩ := mem_ran.mp hy
        exact ⟨x, (ZFSet.pair_mem_prod.mp (hFf.1 hx)).1, hx⟩
    · obtain ⟨n, hn, rfl⟩ := hran hA
      exact hccc _ (hFA hn).1 (hFA hn).2
  have hUP : U ⊆ P.P := fun q hq ↦ by
    obtain ⟨A, hA, hqA⟩ := ZFSet.mem_sUnion.mp hq
    obtain ⟨n, hn, rfl⟩ := hran hA
    exact (hFA hn).2.1 hqA
  obtain ⟨hWM, hWκ, hWc⟩ := (mem_cntSubsetsIn hκ).mp (coordinates_countable hκ hUM hUc hUP)
  obtain ⟨ξ, hξ, hWξ⟩ := exists_bound_of_isCountableIn_aleph1 hWM hWκ hWc
  refine ⟨ξ, hξ, fun i hi hξi ↦ ?_⟩
  have hiW {n u k : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) (hu : u ∈ apply F n) :
      ZFSet.pair i k ∉ dom u := fun h ↦ by
    obtain ⟨b, hb⟩ := mem_dom.mp h
    refine ZFSet.mem_asymm hξi (hWξ _ (mem_dom.mpr ⟨k, mem_dom.mpr ⟨b, ZFSet.mem_sUnion.mpr
      ⟨u, ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨n, hFp hn⟩, hu⟩, hb⟩⟩⟩))
  have hiM := trans hκ hi
  -- some large member of the set receives a prescribed value
  have key (v : ZFSet.{u}) (hv : v ∈ zfNat.{u} 2) (m : ZFSet.{u}) (hm : m ∈ ZFSet.omega.{u}) :
      ∃ q ∈ G, ∃ n ∈ ZFSet.omega, m ∈ n ∧
      (∃ A ∈ antichainsIn M.carrier P, ZFSet.pair n A ∈ F ∧ ∃ u ∈ A, u ⊆ q) ∧
        ZFSet.pair (ZFSet.pair i n) v ∈ q := by
    have hvM : v ∈ M.carrier := trans (trans omega_mem (zfNat_mem_omega 2)) hv
    have hmM := trans hωM hm
    refine meets_of_cofinal hG (by zfdef) fun p hp ↦ ?_
    have hpP := hG.subset hp
    obtain ⟨k, hk, -, hkn⟩ := exists_undecided hκ hpP i hm
    obtain ⟨n, hnω, hkn', hn⟩ := hinf k hk
    obtain ⟨hmn, hnd⟩ := hkn n hnω hkn'
    obtain ⟨u, hu, huG⟩ := (hFm n hnω _ hG).mp hn
    obtain ⟨t, ht, htp, htu⟩ := hG.directed hp huG
    obtain ⟨q, hq, hpq, huq, hb⟩ := exists_extension hκ hpP (hG.subset huG)
      ⟨t, hG.subset ht, htp, htu⟩ hi hnω hv hnd (hiW hnω hu)
    exact ⟨q, hq, (cohenPoset_le_iff hκ).mpr ⟨hq, hpP, hpq⟩, n, hnω, hmn, ⟨_,
      apply_mem_codomain hFf hnω, hFp hnω, u, hu, huq⟩, hb⟩
  have hread {q n A u : ZFSet.{u}} (hq : q ∈ G) (hn : n ∈ ZFSet.omega) (hA : ZFSet.pair n A ∈ F)
      (hu : u ∈ A) (huq : u ⊆ q) : n ∈ val G τ := by
    obtain rfl := apply_eq_of_mem hff hA
    have huP := (hFA hn).2.1 hu
    exact (hFm n hn _ hG).mpr ⟨u, hu, hG.upward hq huP
      ((cohenPoset_le_iff hκ).mpr ⟨hG.subset hq, huP, huq⟩)⟩
  constructor <;> intro m hm
  · obtain ⟨q, hq, n, hn, hmn, ⟨A, -, hA, u, hu, huq⟩, hb⟩ :=
      key (zfNat 1) (zfNat_mem_iff.mpr (by omega)) m hm
    exact ⟨n, hn, hmn, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩, q, hgm.mpr hq, hb⟩, hread hq hn hA hu huq⟩
  · obtain ⟨q, hq, n, hn, hmn, ⟨A, -, hA, u, hu, huq⟩, hb⟩ :=
      key (zfNat 0) (zfNat_mem_iff.mpr (by omega)) m hm
    refine ⟨n, hn, hmn, fun h ↦ ?_, hread hq hn hA hu huq⟩
    obtain ⟨-, p, hp, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨t, ht, htp, htq⟩ := hG.directed (hgm.mp hp) hq
    have := ((mem_cohenPoset_P hκ).mp (hG.subset ht)).2.2.1.2 _ _ _
      (((cohenPoset_le_iff hκ).mp htp).2.2 h) (((cohenPoset_le_iff hκ).mp htq).2.2 hb)
    exact absurd (zfNat_injective this) (by omega)

end TopologyByExample.Forcing.SplittingCompacta
