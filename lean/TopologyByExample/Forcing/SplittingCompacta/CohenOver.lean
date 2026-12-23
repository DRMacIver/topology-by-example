/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingCompacta.Cohen
public import TopologyByExample.Forcing.SplittingCompacta.Over
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.CohenSymmetry.FiniteMeet
import TopologyByExample.Forcing.CohenSymmetry.Names
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Examples.CountablyClosedForcing
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer016
import TopologyByExample.Forcing.Layer017
import TopologyByExample.Forcing.Layer018
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SplittingCompacta.Extension
import all TopologyByExample.Forcing.SplittingCompacta.Cohen
import all TopologyByExample.Forcing.SplittingCompacta.Over

/-!
# Cohen reals split with supports over the ground model

The extension by Cohen reals splits with supports over the ground model. The proof is that for the
assumption on splitting reals with supports, with the property of the ground model recorded in the
conclusion.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta

open TransitiveModel CohenSymmetry

variable {κ : ZFSet.{u}}

/-- **Cohen reals.** The extension splits with supports over the ground model if the continuum is at
most `κ`. -/
theorem cohenPoset_splittingOver (M : CTM.{u}) (hκ : κ ∈ M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier κ hκ) G)
    (hc : HasInjectionIn (M.extend _ hG).carrier
      (powersetIn (M.extend _ hG).carrier ZFSet.omega) κ) :
    SplittingOver M.carrier (M.extend _ hG).carrier := by
  let P := cohenPoset M.carrier κ hκ
  let V := (M.extend P hG).carrier
  have hccc : HasCCC M.carrier P := cohenPoset_hasCCC hκ
  obtain ⟨s, hs, hsf, hsa⟩ := exists_support hκ
  have hsub : M.carrier ⊆ V := subset_genericExtension P hG.one_mem
  have hg : genericSet P G ∈ V := genericSet_mem_genericExtension P hG.toIsFilter
  have hgm {p : ZFSet.{u}} : p ∈ genericSet P G ↔ p ∈ G := mem_genericSet hG.subset
  have hPM := P.P_mem
  have ho : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hO := prod_mem ho ho
  have hAnt := antichainsIn_mem P
  have H : Supports M.carrier V P.P κ s (genericSet P G) :=
    { sub := hsub
      aleph := ccc_aleph1In_eq M P hccc hG
      P_mem := hPM
      κ_mem := hκ
      s_mem := hs
      s_func := hsf
      g_mem := hg
      names := by
        rintro _ ⟨τ, hτ, hτn, rfl⟩ -
        obtain ⟨F, hF, -, h⟩ := ccc_nice_antichain_map M P hO hτ hτn
        obtain ⟨hFM, hFf⟩ := (mem_funsIn hO hAnt).mp hF
        refine ⟨F, hFM, ⟨fun z hz ↦ ?_, hFf.2⟩, fun e he ↦ ?_⟩
        · obtain ⟨x, hx, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hz)
          obtain ⟨hA, hA'⟩ := (mem_antichainsIn P).mp hA
          exact ZFSet.pair_mem_prod.mpr ⟨hx, (mem_cntSubsetsIn hPM).mpr
            ⟨hA, hA'.1, hccc A hA hA'⟩⟩
        · simp only [hgm]
          exact h e he G hG }
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  let r := ZFSet.sep (fun z ↦ ∃ p ∈ genericSet P G, ZFSet.pair z (zfNat 1) ∈ p)
    (ZFSet.prod κ ZFSet.omega)
  have hr : r ∈ V := sep_mem_of_definable (by zfdef) (prod_mem (hsub hκ) hω)
  refine H.splittingOver hr hc fun W hW ↦ ?_
  obtain ⟨hWM, hWκ, -⟩ := (mem_cntSubsetsIn hκ).mp hW
  let Q := cohenPoset M.carrier W hWM
  let i₀ := inclusion hκ hWM hWκ
  have hGW : IsGeneric Q (i₀.preimage G) := i₀.preimage_isGeneric hG
  have hGWm {p : ZFSet.{u}} : p ∈ i₀.preimage G ↔ p ∈ G ∧ dom (dom p) ⊆ W := by
    constructor
    · rintro ⟨hp, h⟩
      rw [show apply i₀.fn p = p from apply_id hp] at h
      exact ⟨h, ((sub_poset hκ hWM hWκ).mp hp).2⟩
    · rintro ⟨h, hp⟩
      have hp := (sub_poset hκ hWM hWκ).mpr ⟨hG.subset h, hp⟩
      exact ⟨hp, by rwa [show apply i₀.fn p = p from apply_id hp]⟩
  refine ⟨(M.extend Q hGW).carrier, inferInstance, subset_genericExtension Q hGW.one_mem,
    ⟨_, genericSet_mem_genericExtension Q hGW.toIsFilter, fun p ↦ ?_⟩, ?_⟩
  · rw [mem_genericSet hGW.subset, hGWm, hgm]
    refine and_congr_right fun hp ↦ ?_
    rw [hsa p (hG.subset hp)]
    exact (and_iff_right (hG.subset hp)).symm
  rintro _ ⟨τ, hτ, hτn, rfl⟩ hDω hinf i hi hiW m hm
  have hωM : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨F, hF, -, hFm⟩ := ccc_nice_antichain_map M Q hωM hτ hτn
  have hAQ := antichainsIn_mem Q
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hωM hAQ).mp hF
  have hiM := trans hκ hi
  have hmM := trans hωM hm
  -- Some large member of the set receives a prescribed value.
  have key (v : ZFSet.{u}) (hv : v ∈ zfNat.{u} 2) : ∃ q ∈ G, ∃ n ∈ ZFSet.omega, m ∈ n ∧
      (∃ A ∈ antichainsIn M.carrier Q, ZFSet.pair n A ∈ F ∧ ∃ u ∈ A, u ⊆ q) ∧
        ZFSet.pair (ZFSet.pair i n) v ∈ q := by
    have hvM : v ∈ M.carrier := trans (trans omega_mem (zfNat_mem_omega 2)) hv
    refine meets_of_cofinal hG (by zfdef) fun p hp ↦ ?_
    have hpP := hG.subset hp
    obtain ⟨k, hk, -, hkn⟩ := exists_undecided hκ hpP i hm
    obtain ⟨n, hn, hkn'⟩ := hinf k hk
    have hnω := hDω hn
    obtain ⟨hmn, hnd⟩ := hkn n hnω hkn'
    obtain ⟨u, hu, huG⟩ := (hFm n hnω _ hGW).mp hn
    obtain ⟨huG, huW⟩ := hGWm.mp huG
    obtain ⟨t, ht, htp, htu⟩ := hG.directed hp huG
    obtain ⟨q, hq, hpq, huq, hb⟩ := exists_extension hκ hpP (hG.subset huG)
      ⟨t, hG.subset ht, htp, htu⟩ hi hnω hv hnd fun h ↦ hiW (huW (mem_dom.mpr ⟨n, h⟩))
    exact ⟨q, hq, (cohenPoset_le_iff hκ).mpr ⟨hq, hpP, hpq⟩, n, hnω, hmn, ⟨_,
      apply_mem_codomain hFf hnω, pair_apply_mem (isFunction_of_isFunc hFf)
        ((dom_eq_of_isFunc hFf).symm ▸ hnω), u, hu, huq⟩, hb⟩
  have hread {q n A u : ZFSet.{u}} (hq : q ∈ G) (hn : n ∈ ZFSet.omega) (hA : ZFSet.pair n A ∈ F)
      (hu : u ∈ A) (huq : u ⊆ q) : n ∈ val (i₀.preimage G) τ := by
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hFf) hA
    have huQ := ((mem_antichainsIn Q).mp (apply_mem_codomain hFf hn)).2.1 hu
    have huP := (sub_poset hκ hWM hWκ).mp huQ
    exact (hFm n hn _ hGW).mpr ⟨u, hu, hGWm.mpr ⟨hG.upward hq huP.1
      ((cohenPoset_le_iff hκ).mpr ⟨hG.subset hq, huP.1, huq⟩), huP.2⟩⟩
  constructor
  · obtain ⟨q, hq, n, hn, hmn, ⟨A, -, hA, u, hu, huq⟩, hb⟩ :=
      key (zfNat 1) (zfNat_mem_iff.mpr (by omega))
    exact ⟨n, hread hq hn hA hu huq, hmn, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩, q, hgm.mpr hq, hb⟩⟩
  · obtain ⟨q, hq, n, hn, hmn, ⟨A, -, hA, u, hu, huq⟩, hb⟩ :=
      key (zfNat 0) (zfNat_mem_iff.mpr (by omega))
    refine ⟨n, hread hq hn hA hu huq, hmn, fun h ↦ ?_⟩
    obtain ⟨-, p, hp, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨t, ht, htp, htq⟩ := hG.directed (hgm.mp hp) hq
    have := ((mem_cohenPoset_P hκ).mp (hG.subset ht)).2.2.1.2 _ _ _
      (((cohenPoset_le_iff hκ).mp htp).2.2 h) (((cohenPoset_le_iff hκ).mp htq).2.2 hb)
    exact absurd (zfNat_injective this) (by omega)

/-- After adding `ℵ₂` Cohen reals to a model of CH the extension splits with supports over it. -/
theorem cohenPoset_aleph2_splittingOver (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) G) :
    SplittingOver M.carrier (M.extend _ hG).carrier := by
  refine cohenPoset_splittingOver M aleph2In_mem hG ?_
  have h := (cohenPoset_aleph2_continuumEqAleph2_of_ch M hCH hG).2
  rwa [ccc_aleph2In_eq M _ (cohenPoset_hasCCC aleph2In_mem) hG] at h

end TopologyByExample.Forcing.SplittingCompacta
