/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingCompacta.Iteration
public import TopologyByExample.Forcing.SplittingCompacta.Over
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer018
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.QSetIteration.Truth
import TopologyByExample.Forcing.SplittingCompacta.Extension
import TopologyByExample.Forcing.SplittingCompacta.IterationSupport
import TopologyByExample.Forcing.SplittingCompacta.NamedExtension
import all TopologyByExample.Forcing.Examples.CichonCohen
import all TopologyByExample.Forcing.Examples.CichonInternal
import all TopologyByExample.Forcing.Examples.CohenAndRandomTheory
import all TopologyByExample.Forcing.Examples.RandomCichonBase
import all TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.RandomEscape.Decide
import all TopologyByExample.Forcing.RandomExtension.Splitting
import all TopologyByExample.Forcing.SplittingCompacta.Iteration
import all TopologyByExample.Forcing.SplittingCompacta.Random
import all TopologyByExample.Forcing.SplittingCompacta.RandomPart
import all TopologyByExample.Forcing.SplittingCompacta.Over

/-!
# Random reals split with supports over the ground model

The extensions by random reals and by the finite-support iteration of random forcing split with
supports over the ground model. The proofs are those for the assumption on splitting reals with
supports, with the property of the ground model recorded in the conclusion.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta

open TransitiveModel

section Random

variable (M : CTM.{u}) {κ π : ZFSet.{u}}

/-- **Random reals.** The extension splits with supports over the ground model if the continuum is
at most `κ`. -/
theorem randomPoset_splittingOver (hκ : κ ∈ M.carrier) (hωκ : ZFSet.omega ⊆ κ)
    (hπ : π ∈ M.carrier) (hπi : IsInjection (ZFSet.prod κ ZFSet.omega) κ π)
    (hπω : ∀ z x, ZFSet.pair z x ∈ π → x ∉ ZFSet.omega) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hωκ) G)
    (hc : HasInjectionIn (M.extend _ hG).carrier
      (powersetIn (M.extend _ hG).carrier ZFSet.omega) κ) :
    SplittingOver M.carrier (M.extend _ hG).carrier := by
  let P := randomPoset M.carrier κ hκ hωκ
  let V := (M.extend P hG).carrier
  have hccc : HasCCC M.carrier P := randomPoset_hasCCC hκ hωκ
  obtain ⟨s, hs, hsf, hsa⟩ := exists_support M hκ hωκ hπ hπi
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
  have hωM : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hκω := prod_mem hκ hωM
  have hωV := hsub hωM
  have hκV := hsub hκ
  have hκωV := hsub hκω
  have hπV := hsub hπ
  have hEV := hsub (funsIn_mem hωM hκ)
  have hTV := hsub (powersetIn_mem (rndBinSeqs_mem (M := M.carrier)))
  have h0V : zfNat.{u} 0 ∈ V := trans hωV (zfNat_mem_omega 0)
  let r := ZFSet.sep (fun z ↦ ∃ i ∈ κ, ∃ n ∈ ZFSet.omega, z = ZFSet.pair i n ∧
    ∃ p ∈ genericSet P G, ∃ e ∈ funsIn M.carrier ZFSet.omega κ,
      ∃ T ∈ powersetIn M.carrier rndBinSeqs, p = ZFSet.pair e T ∧ ∃ j ∈ ZFSet.omega,
        ∃ a ∈ ZFSet.prod κ ZFSet.omega, a = ZFSet.pair i n ∧ ∃ x ∈ κ, ZFSet.pair a x ∈ π ∧
          ZFSet.pair j x ∈ e ∧ ∀ s ∈ T, ZFSet.pair j (zfNat 0) ∉ s) (ZFSet.prod κ ZFSet.omega)
  have hr : r ∈ V := sep_mem_of_definable (by zfdef) hκωV
  have hrm {i n : ZFSet.{u}} (hi : i ∈ κ) (hn : n ∈ ZFSet.omega) :
      ZFSet.pair i n ∈ r ↔ ZFSet.pair n (zfNat 1) ∈ rndReal M hκ hωκ π G i := by
    rw [pair_one_mem_rndReal M hκ hωκ hn, ZFSet.mem_sep]
    constructor
    · rintro ⟨-, i', -, n', -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · exact fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩, i, hi, n, hn, rfl, h⟩
  refine H.splittingOver hr hc fun W₀ hW₀ ↦ ?_
  have hW₀M := ((mem_cntSubsetsIn hκ).mp hW₀).1
  let W := ZFSet.sep (fun x ↦ ∀ i ∈ κ, ∀ n ∈ ZFSet.omega,
    ZFSet.pair (ZFSet.pair i n) x ∈ π → i ∈ W₀) κ
  have hW : W ∈ M.carrier := sep_mem_of_definable (by zfdef) hκ
  have hωW : ZFSet.omega ⊆ W := fun x hx ↦
    ZFSet.mem_sep.mpr ⟨hωκ hx, fun i _ n _ h ↦ (hπω _ _ h hx).elim⟩
  have hWκ : W ⊆ κ := ZFSet.sep_subset
  let Q := randomPoset M.carrier W hW hωW
  let i₀ := randomInclusion hκ hωκ hW hωW hWκ
  have hGW : IsGeneric Q (i₀.preimage G) := i₀.preimage_isGeneric hG
  refine ⟨(M.extend Q hGW).carrier, inferInstance, subset_genericExtension Q hGW.one_mem,
    ⟨_, genericSet_mem_genericExtension Q hGW.toIsFilter, fun p ↦ ?_⟩, ?_⟩
  · rw [mem_genericSet hGW.subset, mem_preimage_randomInclusion hκ hωκ hW hωW hWκ hG.subset, hgm]
    refine and_congr_right fun hp ↦ ?_
    have hpP := hG.subset hp
    obtain ⟨e, -, T, -, rfl, hei, -⟩ := (mem_randomPoset_P hκ hωκ).mp hpP
    refine Iff.trans ?_ (and_iff_right hpP).symm
    constructor
    · rintro ⟨e', T', he, h⟩ i hi
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨hi, n, hn, x, hx, hπx⟩ := (hsa _ _ hpP i).mp hi
      exact (ZFSet.mem_sep.mp (h hx)).2 i hi n hn hπx
    · refine fun h ↦ ⟨e, T, rfl, fun x hx ↦ ?_⟩
      obtain ⟨j, hj⟩ := mem_ran.mp hx
      exact ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hei.1.1 hj)).2, fun i hi n hn hπx ↦
        h ((hsa _ _ hpP i).mpr ⟨hi, n, hn, x, hx, hπx⟩)⟩
  intro D hD hDω hinf i hi hiW m hm
  have hDi : IsInfiniteSubOmega D := ⟨hDω, hinf⟩
  have hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) (rndReal M hκ hωκ π G i) :=
    ((mem_cantorRealsIn (M := V)).mp (rndReal_mem_cantorRealsIn M hκ hωκ hπ hπi hi hG).1).2
  have key (b : ZFSet.{u}) (hb : b ∈ zfNat.{u} 2) :
      ∃ n ∈ D, m ∈ n ∧ ZFSet.pair n b ∉ rndReal M hκ hωκ π G i := by
    obtain ⟨c, hc, hcn, h⟩ := exists_nullCode_const hD hDi hb
    by_contra! hcon
    refine avoids_nullCode M hκ hωκ hπ hπi hG hW hωW hWκ hi (fun n hn hW' ↦ ?_) hc hcn
      (h _ hx ⟨m, hm, hcon⟩)
    have hin := ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩
    exact hiW ((ZFSet.mem_sep.mp hW').2 i hi n hn (pair_apply_mem (isFunction_of_isFunc hπi.1)
      ((dom_eq_of_isFunc hπi.1).symm ▸ hin)))
  constructor
  · obtain ⟨n, hn, hmn, h⟩ := key (zfNat 0) (zfNat_mem_iff.mpr (by omega))
    refine ⟨n, hn, hmn, (hrm hi (hDω hn)).mpr ?_⟩
    obtain ⟨b, hb, -⟩ := hx.2 n (hDω hn)
    rcases eq_zero_or_one_of_mem_two (ZFSet.pair_mem_prod.mp (hx.1 hb)).2 with rfl | rfl
    · exact (h hb).elim
    · exact hb
  · obtain ⟨n, hn, hmn, h⟩ := key (zfNat 1) (zfNat_mem_iff.mpr (by omega))
    exact ⟨n, hn, hmn, fun h' ↦ h ((hrm hi (hDω hn)).mp h')⟩

/-- Adding `ℵ₂` random reals gives an extension which splits with supports over the ground model
if its continuum is `ℵ₂`. -/
theorem randomPoset_aleph2_splittingOver {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier (aleph2In M.carrier) aleph2In_mem
      (omega_subset_alephNatIn 2)) G)
    (hc : ContinuumEqAleph2In (M.extend _ hG).carrier) :
    SplittingOver M.carrier (M.extend _ hG).carrier := by
  obtain ⟨π, hπ, hπi, hπω⟩ := exists_digits (M := M.carrier) aleph2In_mem
    isCardinalIn_aleph2In fun _ h ↦ h
  refine randomPoset_splittingOver M aleph2In_mem _ hπ hπi hπω hG ?_
  have h := hc.2
  rwa [ccc_aleph2In_eq M _ (randomPoset_hasCCC _ _) hG] at h

end Random

end TopologyByExample.Forcing.SplittingCompacta

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel CohenSymmetry TopologyByExample.Forcing.SplittingCompacta

variable {M : CTM.{u}} {b : Book M} {I : ZFSet.{u}}

/-- **The finite-support iteration of random forcing.** The extension splits with supports over
the ground model if the continuum is at most `ℵ₂`. -/
theorem fsRandom_splittingOver (h : Bits b I) {G : Set ZFSet.{u}}
    (hG : IsGeneric (b.poset (ZFSet.mem_insert _ _)) G)
    (hc : ContinuumEqAleph2In (M.extend _ hG).carrier) :
    SplittingOver M.carrier (M.extend _ hG).carrier := by
  let P := b.poset (ZFSet.mem_insert _ _)
  let V := (M.extend P hG).carrier
  obtain ⟨π, hπ, hi, -⟩ := exists_digits (M := M.carrier) aleph2In_mem
    isCardinalIn_aleph2In fun _ h ↦ h
  obtain ⟨s, hs, hsf, hsl⟩ := exists_support b hπ hi
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M b.book_mem b.func _ (ZFSet.mem_insert _ _)
  have hsub : M.carrier ⊆ V := subset_genericExtension P hG.one_mem
  have hg : genericSet P G ∈ V := genericSet_mem_genericExtension P hG.toIsFilter
  have hgm {p : ZFSet.{u}} : p ∈ genericSet P G ↔ p ∈ G := mem_genericSet hG.subset
  have hPM : P.P ∈ M.carrier := P.P_mem
  have ho : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hO := prod_mem ho ho
  have hAnt := antichainsIn_mem P
  have H : Supports M.carrier V P.P (aleph2In M.carrier) s (genericSet P G) :=
    { sub := hsub
      aleph := ccc_aleph1In_eq M P hccc hG
      P_mem := hPM
      κ_mem := h2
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
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hωV := hsub hω
  have h2V := hsub h2
  have h1V := hsub ho
  have hD := prod_mem h2V hωV
  have hπV := hsub hπ
  have hIV := hsub h.mem
  have hz := zfNat_mem_omega.{u} 0
  have h1 : zfNat.{u} 1 ∈ zfNat 2 := mem_zfNat_two.mpr (.inr rfl)
  have h0 : zfNat.{u} 0 ∈ zfNat 2 := mem_zfNat_two.mpr (.inl rfl)
  have hcV : ZFSet.pair (zfNat.{u} 0) (zfNat 1) ∈ V :=
    pair_mem (trans hωV hz) (trans hωV (zfNat_mem_omega 1))
  let r := ZFSet.sep (fun z ↦ ∃ i ∈ aleph2In M.carrier, ∃ n ∈ ZFSet.omega, z = ZFSet.pair i n ∧
    ∃ β ∈ aleph2In M.carrier, ZFSet.pair (ZFSet.pair i n) β ∈ π ∧ ∃ ξ ∈ aleph1In M.carrier,
      ZFSet.pair (ZFSet.pair β (ZFSet.pair (zfNat 0) (zfNat 1))) ξ ∈ I ∧
        ∃ t ∈ genericSet P G, ZFSet.pair β ξ ∈ t) (ZFSet.prod (aleph2In M.carrier) ZFSet.omega)
  have hr : r ∈ V := sep_mem_of_definable (by zfdef) hD
  have hrm {i n : ZFSet.{u}} (hi' : i ∈ aleph2In M.carrier) (hn : n ∈ ZFSet.omega) :
      ZFSet.pair i n ∈ r ↔ tag I (apply π (ZFSet.pair i n)) (zfNat 1) ∈ G := by
    have hx := ZFSet.pair_mem_prod.mpr ⟨hi', hn⟩
    have hβ := apply_mem_codomain hi.1 hx
    have hξ := ZFSet.pair_mem_prod.mpr ⟨hβ, ZFSet.pair_mem_prod.mpr ⟨hz, h1⟩⟩
    have ht := tag_mem h.spec (ZFSet.mem_insert _ _) hβ h1
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, i', -, n', -, he, β, -, hβπ, ξ, -, hξI, t, htG, hβt⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      have htG := hgm.mp htG
      refine hG.upward htG ht (le_of_subset b (ZFSet.mem_insert _ _) (hG.subset htG) ht
        fun z hz ↦ ?_)
      rw [tag, apply_eq_of_mem (isFunction_of_isFunc hi.1) hβπ,
        apply_eq_of_mem (isFunction_of_isFunc h.func) hξI] at hz
      exact ZFSet.mem_singleton.mp hz ▸ hβt
    · intro htG
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hi', hn⟩, i, hi', n, hn, rfl, _, hβ,
        pair_apply_mem (isFunction_of_isFunc hi.1) ((dom_eq_of_isFunc hi.1).symm ▸ hx), _,
        apply_mem_codomain h.func hξ, pair_apply_mem (isFunction_of_isFunc h.func)
          ((dom_eq_of_isFunc h.func).symm ▸ hξ), _, hgm.mpr htG, ZFSet.mem_singleton.mpr rfl⟩
  refine H.splittingOver_of_names hr ?_ ?_
  · have h := hc.2
    rwa [ccc_aleph2In_eq M P hccc hG] at h
  intro W hW N Within X hX L hL Y hY hXW hLW hYW a ha haW j hj γ hγ δ hδ
  have hN := prod_mem hO hPM
  have hfix : ∀ F, F = X ∨ F = L ∨ F = Y →
      ∀ e ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
      ∀ p ∈ fsDomain M.carrier (aleph2In M.carrier), ZFSet.pair e p ∈ F → ∀ n ∈ ZFSet.omega,
        ∀ c : Change M, c.toBook = b → c.atStage = apply π (ZFSet.pair a n) → c.Links p p := by
    intro F hF e he p hp hpF n hn c hcb hcs
    have hF' : Within F := by rcases hF with rfl | rfl | rfl <;> assumption
    refine hsl p hp a ha (fun has ↦ haW ?_) n hn c hcb hcs
    exact hF' e he p hp hpF _ (apply_mem_codomain hsf hp) (pair_apply_mem
      (isFunction_of_isFunc hsf) ((dom_eq_of_isFunc hsf).symm ▸ hp)) has
  have key {v : ZFSet.{u}} (hv : v ∈ zfNat 2) := fun hinf m hm ↦
    exists_diff h hπ hi ha hv ho hG ((mem_powersetIn hN).mp hX).1 ((mem_powersetIn hN).mp hL).1
      ((mem_powersetIn hN).mp hY).1 (trans ho hj) (trans ho hγ) (trans ho hδ) hfix hinf (N := m) hm
  intro hinf m hm
  constructor
  · obtain ⟨n, hn, hmn, hd, ht⟩ := key h1 hinf m hm
    exact ⟨n, hn, hmn, hd, (hrm ha hn).mpr ht⟩
  · obtain ⟨n, hn, hmn, hd, ht⟩ := key h0 hinf m hm
    refine ⟨n, hn, hmn, hd, fun hr ↦ ?_⟩
    exact zfNat_zero_ne_one (h.tag_unique (apply_mem_codomain hi.1
      (ZFSet.pair_mem_prod.mpr ⟨ha, hn⟩)) hG h0 h1 ht ((hrm ha hn).mp hr))

end TopologyByExample.Forcing.RandomEscape
