/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingCompacta.RandomPart
import all TopologyByExample.Forcing.SplittingCompacta.RandomPart
import all TopologyByExample.Forcing.SplittingCompacta.Random
import all TopologyByExample.Forcing.Examples.CichonCohen
import all TopologyByExample.Forcing.Examples.CichonInternal
import all TopologyByExample.Forcing.Examples.CohenAndRandomTheory
import all TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.Examples.RandomCichonBase
import all TopologyByExample.Forcing.RandomExtension.Splitting
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer018

/-!
# Digits of random reals and submodels

Let `G` be generic for the forcing which adds random digits at the coordinates in `κ`, and let `W`
be a subset of `κ` in the ground model. The extension by the coordinates in `W` contains the digits
at the coordinates in `W`. It contains the part of a set of the extension whose names use only
coordinates in `W`. A random real with digits outside `W` takes both values infinitely often on
each infinite set of integers of the extension by the coordinates in `W`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomDiamond

open TransitiveModel SplittingCompacta

variable (M : CTM.{u}) {κ π : ZFSet.{u}}

/-- The coordinates at which the generic sequence takes the value `1`. -/
def ones (hκ : κ ∈ M.carrier) (hωκ : ZFSet.omega ⊆ κ) (G : Set ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ p ∈ genericSet (randomPoset M.carrier κ hκ hωκ) G,
    ∃ e ∈ funsIn M.carrier ZFSet.omega κ, ∃ T ∈ powersetIn M.carrier rndBinSeqs,
      p = ZFSet.pair e T ∧ ∃ j ∈ ZFSet.omega, ZFSet.pair j x ∈ e ∧
        ∀ s ∈ T, ZFSet.pair j (zfNat 0) ∉ s) κ

theorem ones_mem (hκ : κ ∈ M.carrier) (hωκ : ZFSet.omega ⊆ κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hωκ) G) :
    ones M hκ hωκ G ∈ (M.extend _ hG).carrier := by
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hω : ZFSet.omega.{u} ∈ (M.extend _ hG).carrier := omega_mem
  have hκV := hsub hκ
  have hg : genericSet (randomPoset M.carrier κ hκ hωκ) G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have hEV := hsub (funsIn_mem omega_mem hκ)
  have hTV := hsub (powersetIn_mem (rndBinSeqs_mem (M := M.carrier)))
  have h0V : zfNat.{u} 0 ∈ (M.extend _ hG).carrier := trans hω (zfNat_mem_omega 0)
  exact sep_mem_of_definable (by zfdef) hκV

/-- The digits of a random real at the coordinates in `W` are computed in the extension by the
coordinates in `W`. -/
theorem one_mem_rndReal_iff (hκ : κ ∈ M.carrier) (hωκ : ZFSet.omega ⊆ κ) (hπ : π ∈ M.carrier)
    (hπi : IsInjection (ZFSet.prod κ ZFSet.omega) κ π) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hωκ) G) {W : ZFSet.{u}} (hW : W ∈ M.carrier)
    (hωW : ZFSet.omega ⊆ W) (hWκ : W ⊆ κ) {i n x : ZFSet.{u}} (hi : i ∈ κ)
    (hn : n ∈ ZFSet.omega) (hx : ZFSet.pair (ZFSet.pair i n) x ∈ π) (hxW : x ∈ W) :
    ZFSet.pair n (zfNat 1) ∈ rndReal M hκ hωκ π G i ↔
      x ∈ ones M hW hωW ((randomInclusion hκ hωκ hW hωW hWκ).preimage G) := by
  have hGW := (randomInclusion hκ hωκ hW hωW hWκ).preimage_isGeneric hG
  obtain ⟨hr, h1, h0⟩ := rndReal_mem_cantorRealsIn M hκ hωκ hπ hπi hi hG
  have hrf := (mem_cantorRealsIn.mp hr).2
  have hQ {p : ZFSet.{u}} (hp : p ∈ (randomInclusion hκ hωκ hW hωW hWκ).preimage G) : p ∈ G :=
    ((mem_preimage_randomInclusion hκ hωκ hW hωW hWκ hG.subset).mp hp).1
  constructor
  · intro h
    obtain ⟨hD, hDd⟩ := rnd_decide_bit_dense (M := M.carrier) hW hωW hxW
    obtain ⟨p, hpG, hpD⟩ := hGW.meets_dense _ hD hDd
    obtain ⟨-, e, he, T, hT, rfl, j, hj, hjx, hb | hb⟩ := ZFSet.mem_sep.mp hpD
    · exact ZFSet.mem_sep.mpr ⟨hxW, _, (mem_genericSet hGW.subset).mpr hpG, e, he, T, hT, rfl, j,
        hj, hjx, hb⟩
    · exact (zfNat_zero_ne_one ((isFunction_of_isFunc hrf).2 _ _ _
        (h0 e T j n x (hQ hpG) hj hn hx hjx hb) h)).elim
  · intro h
    obtain ⟨-, p, hp, e, -, T, -, rfl, j, hj, hjx, hb⟩ := ZFSet.mem_sep.mp h
    exact h1 e T j n x (hQ ((mem_genericSet hGW.subset).mp hp)) hj hn hx hjx hb

/-- The digits of a random real in terms of the generic sequence. -/
theorem one_mem_rndReal_iff_ones (hκ : κ ∈ M.carrier) (hωκ : ZFSet.omega ⊆ κ) (hπ : π ∈ M.carrier)
    (hπi : IsInjection (ZFSet.prod κ ZFSet.omega) κ π) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hωκ) G) {i n x : ZFSet.{u}} (hi : i ∈ κ)
    (hn : n ∈ ZFSet.omega) (hx : ZFSet.pair (ZFSet.pair i n) x ∈ π) (hxκ : x ∈ κ) :
    ZFSet.pair n (zfNat 1) ∈ rndReal M hκ hωκ π G i ↔ x ∈ ones M hκ hωκ G := by
  rw [one_mem_rndReal_iff M hκ hωκ hπ hπi hG hκ hωκ (fun _ h ↦ h) hi hn hx hxκ]
  have : (randomInclusion hκ hωκ hκ hωκ fun _ h ↦ h).preimage G = G := Set.ext fun p ↦ by
    rw [mem_preimage_randomInclusion hκ hωκ hκ hωκ _ hG.subset]
    refine ⟨And.left, fun hp ↦ ⟨hp, ?_⟩⟩
    exact ((mem_sub_iff hκ hωκ hκ hωκ fun _ h ↦ h).mp (hG.subset hp)).2
  rw [this]

/-- A random real with digits outside `W` takes both values infinitely often on each infinite set
of the extension by the coordinates in `W`. -/
theorem rndReal_splits (hκ : κ ∈ M.carrier) (hωκ : ZFSet.omega ⊆ κ) (hπ : π ∈ M.carrier)
    (hπi : IsInjection (ZFSet.prod κ ZFSet.omega) κ π) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hωκ) G) {W : ZFSet.{u}} (hW : W ∈ M.carrier)
    (hωW : ZFSet.omega ⊆ W) (hWκ : W ⊆ κ) {i : ZFSet.{u}} (hi : i ∈ κ)
    (hiW : ∀ n ∈ ZFSet.omega, apply π (ZFSet.pair i n) ∉ W) {D : ZFSet.{u}}
    (hD : D ∈ (M.extend (randomPoset M.carrier W hW hωW)
      ((randomInclusion hκ hωκ hW hωW hWκ).preimage_isGeneric hG)).carrier)
    (hDi : IsInfiniteSubOmega D) {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) :
    (∃ n ∈ D, m ∈ n ∧ ZFSet.pair n (zfNat 1) ∈ rndReal M hκ hωκ π G i) ∧
      ∃ n ∈ D, m ∈ n ∧ ZFSet.pair n (zfNat 1) ∉ rndReal M hκ hωκ π G i := by
  have hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) (rndReal M hκ hωκ π G i) :=
    (mem_cantorRealsIn.mp (rndReal_mem_cantorRealsIn M hκ hωκ hπ hπi hi hG).1).2
  have key (b : ZFSet.{u}) (hb : b ∈ zfNat.{u} 2) :
      ∃ n ∈ D, m ∈ n ∧ ZFSet.pair n b ∉ rndReal M hκ hωκ π G i := by
    obtain ⟨c, hc, hcn, h⟩ := exists_nullCode_const hD hDi hb
    by_contra! hcon
    exact avoids_nullCode M hκ hωκ hπ hπi hG hW hωW hWκ hi hiW hc hcn (h _ hx ⟨m, hm, hcon⟩)
  refine ⟨?_, key _ (zfNat_mem_iff.mpr (by omega))⟩
  obtain ⟨n, hn, hmn, h⟩ := key (zfNat 0) (zfNat_mem_iff.mpr (by omega))
  refine ⟨n, hn, hmn, ?_⟩
  obtain ⟨b, hb, -⟩ := hx.2 n (hDi.1 hn)
  rcases eq_zero_or_one_of_mem_two (ZFSet.pair_mem_prod.mp (hx.1 hb)).2 with rfl | rfl
  · exact (h hb).elim
  · exact hb

/-- **Supports.** To each subset `S` in the extension of a set `O` of the ground model belongs a
relation of the ground model which assigns to each member of `O` a countable set of coordinates.
The extension by the coordinates in `W` contains `S ∩ I` if the sets assigned to the members of `I`
are contained in `W`. -/
theorem exists_supports (hκ : κ ∈ M.carrier) (hωκ : ZFSet.omega ⊆ κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hωκ) G) {O S : ZFSet.{u}} (hO : O ∈ M.carrier)
    (hS : S ∈ (M.extend _ hG).carrier) (hSO : S ⊆ O) :
    ∃ R ∈ M.carrier, (∀ z ∈ O, IsCountableIn M.carrier (ZFSet.sep (fun x ↦ ZFSet.pair z x ∈ R) κ)) ∧
      (∀ μ ∈ M.carrier, μ.IsOrdinal → ZFSet.omega ⊆ μ → HasInjectionIn M.carrier O μ →
        HasInjectionIn M.carrier (ZFSet.sep (fun x ↦ ∃ z ∈ O, ZFSet.pair z x ∈ R) κ) μ) ∧
      ∀ I ∈ M.carrier, I ⊆ O → ∀ W, ∀ (hW : W ∈ M.carrier) (hωW : ZFSet.omega ⊆ W) (hWκ : W ⊆ κ),
        (∀ z ∈ I, ∀ x ∈ κ, ZFSet.pair z x ∈ R → x ∈ W) →
        S ∩ I ∈ (M.extend (randomPoset M.carrier W hW hωW)
          ((randomInclusion hκ hωκ hW hωW hWκ).preimage_isGeneric hG)).carrier := by
  let P := randomPoset M.carrier κ hκ hωκ
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨τ, hτ, hτn, rfl⟩ := hS
  obtain ⟨F, hF, -, hFi⟩ := ccc_nice_antichain_map M P hO hτ hτn
  have hAnt := antichainsIn_mem P
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hO hAnt).mp hF
  have hE := funsIn_mem hω hκ
  have hT := powersetIn_mem (rndBinSeqs_mem (M := M.carrier))
  have hOκ := prod_mem hO hκ
  let R := ZFSet.sep (fun w ↦ ∃ z ∈ O, ∃ x ∈ κ, w = ZFSet.pair z x ∧
    ∃ A ∈ antichainsIn M.carrier P, ZFSet.pair z A ∈ F ∧ ∃ p ∈ A,
      ∃ e ∈ funsIn M.carrier ZFSet.omega κ, ∃ T ∈ powersetIn M.carrier rndBinSeqs,
        p = ZFSet.pair e T ∧ ∃ j ∈ ZFSet.omega, ZFSet.pair j x ∈ e) (ZFSet.prod O κ)
  have hR : R ∈ M.carrier := sep_mem_of_definable (by zfdef) hOκ
  have hRm {z x : ZFSet.{u}} (hz : z ∈ O) (hx : x ∈ κ) : ZFSet.pair z x ∈ R ↔
      ∃ p ∈ apply F z, ∃ e ∈ funsIn M.carrier ZFSet.omega κ,
        ∃ T ∈ powersetIn M.carrier rndBinSeqs, p = ZFSet.pair e T ∧
          ∃ j ∈ ZFSet.omega, ZFSet.pair j x ∈ e := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, z', -, x', -, he, A, -, hA, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rwa [apply_eq_of_mem (isFunction_of_isFunc hFf) hA]
    · exact fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hx⟩, z, hz, x, hx, rfl, _,
        apply_mem_codomain hFf hz, pair_apply_mem (isFunction_of_isFunc hFf)
          ((dom_eq_of_isFunc hFf).symm ▸ hz), h⟩
  refine ⟨R, hR, fun z hz ↦ ?_, fun μ hμ ho hωμ hOμ ↦ ?_, fun I hI hIO W hW hωW hWκ hIW ↦ ?_⟩
  · have hzM := trans hO hz
    obtain ⟨e, he, -, -, hes⟩ := exists_antichain_support hκ hωκ (apply_mem_codomain hFf hz)
    refine hasInjectionIn_trans (sep_mem_of_definable (by zfdef) hκ)
      (ran_mem ((mem_funsIn hω hκ).mp he).1) hω (hasInjectionIn_of_subset
        (sep_mem_of_definable (by zfdef) hκ) fun x hx ↦ ?_) (countable_ran hκ he)
    obtain ⟨hxκ, hx⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨p, hp, e', -, T, -, rfl, j, -, hj⟩ := (hRm hz hxκ).mp hx
    exact hes e' T hp (mem_ran.mpr ⟨j, hj⟩)
  · obtain ⟨hJ, hJ1⟩ := randomPoset_support_card_le (M := M.carrier) hκ hωκ hO hμ ho hωμ hOμ hF
    have hN : ZFSet.sep (fun x ↦ ∃ z ∈ O, ZFSet.pair z x ∈ R) κ ∈ M.carrier :=
      sep_mem_of_definable (by zfdef) hκ
    refine hasInjectionIn_trans hN hJ hμ (hasInjectionIn_of_subset hN fun x hx ↦ ?_) hJ1
    obtain ⟨hxκ, z, hz, hx⟩ := ZFSet.mem_sep.mp hx
    exact ZFSet.mem_sep.mpr ⟨hxκ, z, hz, (hRm hz hxκ).mp hx⟩
  · let Q := randomPoset M.carrier W hW hωW
    have hGW := (randomInclusion hκ hωκ hW hωW hWκ).preimage_isGeneric hG
    have hMN : M.carrier ⊆ (M.extend Q hGW).carrier := subset_genericExtension Q hGW.one_mem
    have hg : genericSet Q ((randomInclusion hκ hωκ hW hωW hWκ).preimage G) ∈
      (M.extend Q hGW).carrier := genericSet_mem_genericExtension Q hGW.toIsFilter
    have hFN := hMN hFM
    have hAN := hMN hAnt
    have hIN := hMN hI
    have he : val G τ ∩ I = ZFSet.sep (fun z ↦ ∃ A ∈ antichainsIn M.carrier P,
        ZFSet.pair z A ∈ F ∧ ∃ q ∈ A,
          q ∈ genericSet Q ((randomInclusion hκ hωκ hW hωW hWκ).preimage G)) I := by
      refine ZFSet.ext fun z ↦ ?_
      rw [ZFSet.mem_inter, ZFSet.mem_sep, and_comm]
      refine and_congr_right fun hzI ↦ ?_
      have hz := hIO hzI
      rw [hFi z hz G hG]
      constructor
      · rintro ⟨q, hq, hqG⟩
        refine ⟨_, apply_mem_codomain hFf hz, pair_apply_mem (isFunction_of_isFunc hFf)
          ((dom_eq_of_isFunc hFf).symm ▸ hz), q, hq, (mem_genericSet hGW.subset).mpr ?_⟩
        rw [mem_preimage_randomInclusion hκ hωκ hW hωW hWκ hG.subset]
        obtain ⟨e, he, T, hT, rfl, hei, -⟩ := (mem_randomPoset_P hκ hωκ).mp (hG.subset hqG)
        refine ⟨hqG, e, T, rfl, fun y hy ↦ ?_⟩
        obtain ⟨j, hj⟩ := mem_ran.mp hy
        obtain ⟨hjω, hyκ⟩ := ZFSet.pair_mem_prod.mp (hei.1.1 hj)
        exact hIW z hzI y hyκ ((hRm hz hyκ).mpr ⟨_, hq, e, he, T, hT, rfl, j, hjω, hj⟩)
      · rintro ⟨A, -, hA, q, hq, hqG⟩
        rw [mem_genericSet hGW.subset, mem_preimage_randomInclusion hκ hωκ hW hωW hWκ hG.subset]
          at hqG
        exact ⟨q, by rwa [apply_eq_of_mem (isFunction_of_isFunc hFf) hA], hqG.1⟩
    rw [he]
    exact sep_mem_of_definable (by zfdef) hIN

end TopologyByExample.Forcing.RandomDiamond
