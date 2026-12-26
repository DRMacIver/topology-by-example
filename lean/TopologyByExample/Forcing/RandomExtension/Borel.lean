/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomExtension.Model
public import TopologyByExample.Forcing.Universe.Borel
import all TopologyByExample.Forcing.Universe.Borel
import all TopologyByExample.Forcing.RandomExtension.Model
import TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.FSRandom.Cichon
import TopologyByExample.Forcing.Internal.Naturals

/-!
# Borel's conjecture after adding random reals

Borel's conjecture, in the form `BorelIn`, still fails in an extension with the same `ℵ₁` in which
every function from `ω` to `ω` is eventually dominated by an old one. A family which can be guessed
along a function can be guessed along every smaller function, as the family is nested. In
particular random reals preserve a failure of the conjecture. This is applied to two ground models,
one of Martin's axiom for σ-centred posets and one given by a finite-support iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver. The proof of `exists_ctm_model7b_predicts` is adapted from
`Forcing/Examples/SigmaCentredModel7b.lean`, written by Gemini (Google's AI model).
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-! ### Extensions without unbounded reals -/

section Extension

open BorelIn

/-- A failure of Borel's conjecture persists in every larger model with the same `ℵ₁` in which
each function from `ω` to `ω` is eventually dominated by an old one. -/
theorem not_borelIn_of_bounding {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    (hs : M ⊆ N) (h1 : aleph1In N = aleph1In M)
    (hb : ∀ g ∈ omegaFunsIn N, ∃ f ∈ omegaFunsIn M, EventuallyLe g f) (h : ¬ BorelIn M) :
    ¬ BorelIn N := by
  refine fun hN ↦ h fun X hX hXs hc hle hn hp ↦ ?_
  have hXN : X ⊆ omegaFunsIn N := fun x hx ↦
    let ⟨hx, hf⟩ := mem_omegaFunsIn.mp (hXs hx)
    mem_omegaFunsIn.mpr ⟨hs hx, hf⟩
  have hcN : IsCountableIn N X := by
    refine hN X (hs hX) hXN ?_ hle hn fun f hf ↦ ?_
    · obtain ⟨e, he, hei⟩ := hc
      exact ⟨e, hs he, h1.symm ▸ hei⟩
    obtain ⟨f, rfl, hfN⟩ := exists_code_in hf
    obtain ⟨f', hf', hff'⟩ := hb _ hf
    obtain ⟨f', rfl, hfM⟩ := exists_code_in hf'
    obtain ⟨N₀, hN₀⟩ := eventuallyLe_code.mp hff'
    obtain ⟨g, hg, k, hk, hgk⟩ := hp _ hf'
    obtain ⟨g, rfl, hgM⟩ := exists_code_in hg
    obtain ⟨k, rfl, hkM⟩ := exists_code_in hk
    obtain ⟨g', hg', hgs⟩ := predict_at_slower (hs hX) hXN hn hfN (hs hfM) (hs hgM)
    obtain ⟨k', hk', hks⟩ := predict_at_slower (hs hX) hXN hn hfN (hs hfM) (hs hkM)
    refine ⟨_, code_mem_iff.mpr hg', _, code_mem_iff.mpr hk', fun x hx ↦ ?_⟩
    obtain ⟨a, rfl, -⟩ := exists_code_in (hXs hx)
    have hx' := hgk _ hx
    simp only [forall_mem_omega, exists_mem_omega, apply_code, zfNat_subset_iff,
      zfNat_injective.eq_iff] at hx' ⊢
    intro m
    obtain ⟨n, hmn, h⟩ := hx' (max m N₀)
    have hfn := hN₀ n ((le_max_right _ _).trans hmn)
    exact ⟨n, (le_max_left _ _).trans hmn, h.imp (hgs a hx n hfn) (hks a hx n hfn)⟩
  by_contra hu
  obtain ⟨e, he, hei⟩ : HasInjectionIn M (aleph1In M) X :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hX omega_mem hu
  exact not_isCountableIn_aleph1In (M := N) (isCountableIn_of_hasInjectionIn aleph1In_mem (hs hX)
    ⟨e, hs he, h1.symm ▸ hei⟩ hcN)

end Extension

/-- Adding random reals preserves the failure of Borel's conjecture. -/
theorem randomPoset_not_borelIn (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (hω : ZFSet.omega.{u} ⊆ κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G) (h : ¬ BorelIn M.carrier) :
    ¬ BorelIn (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier :=
  not_borelIn_of_bounding (subset_genericExtension _ hG.one_mem)
    (ccc_aleph1In_eq M _ (randomPoset_hasCCC hκ hω) hG)
    (randomPoset_omega_omega_bounding M hκ hω hG) h

/-! ### The two ground models -/

/-- Martin's axiom for σ-centred posets and the failure of CH give `cov(ℳ) > ℵ₁`. -/
theorem martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In {M : Set ZFSet.{u}}
    [TransitiveModel M] (hMA : MartinAxiomSigmaCentredIn M) (hCH : ¬ CHIn M) :
    ¬ MeagreCoveringEqAleph1In M :=
  not_meagreCoveringEqAleph1In_of_countable_forcing fun P hP D hD hDi hDd ↦
    hMA P (isSigmaCentredIn_of_isCountableIn P hP) D hD
      (fun h ↦ hCH (hasInjectionIn_trans (powersetIn_mem omega_mem) hD aleph1In_mem h hDi)) hDd

/-- The random extension of a ground model in which Borel's conjecture fails. -/
private theorem exists_random_extension_not_borelIn (M : CTM.{u})
    (hc : HasInjectionIn M.carrier (powersetIn M.carrier ZFSet.omega) (aleph2In M.carrier))
    (hS : ExistsBinarySouslinTreeIn M.carrier) (hB : ¬ BorelIn M.carrier) :
    ∃ N : CTM.{u}, RandomProfile N ∧ ¬ BorelIn N.carrier ∧
      (BoundingNumberEqAleph1In N.carrier ↔ BoundingNumberEqAleph1In M.carrier) ∧
      (DominatingNumberEqAleph1In N.carrier ↔ DominatingNumberEqAleph1In M.carrier) ∧
      (PowerAleph1EqContinuumIn N.carrier ↔
        HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
          (aleph2In M.carrier)) := by
  obtain ⟨G, hG, -⟩ := exists_generic M (randomAleph2 M) (randomAleph2 M).one_mem_P
  exact ⟨M.extend _ hG, randomAleph2_profile M hG hc hS, randomPoset_not_borelIn M _ _ hG hB,
    randomPoset_boundingNumberEqAleph1In_iff M _ _ hG,
    randomPoset_dominatingNumberEqAleph1In_iff M _ _ hG, randomAleph2_power_iff M hG hc⟩

/-- Random reals over a model of `ℵ₁ < 𝔟` in which Borel's conjecture fails, with `2^ℵ₁ = 𝔠`. -/
theorem exists_ctm_random_over_large_bounding_not_borelIn :
    ∃ N : CTM.{u}, RandomProfile N ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ DominatingNumberEqAleph1In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      ¬ BorelIn N.carrier := by
  obtain ⟨M, hS, hMA, hCH, hc, hp, -, -, hb, -⟩ := exists_ctm_model7a_st_ma_sigma_centred.{u}
  obtain ⟨N, hN, hB, hbN, hdN, hpN⟩ := exists_random_extension_not_borelIn M hc.2 hS
    (not_borelIn_of_not_meagreCoveringEqAleph1In
      (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hMA hCH))
  exact ⟨N, hN, fun h ↦ hb (hbN.mp h),
    fun h ↦ hb (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In (hdN.mp h)),
    hpN.mpr ((power_iff_of_continuum hc).mpr hp), hB⟩

/-! ### The finite-support iteration

At each stage the conditions are countable ordinals which carry a finite sequence of naturals as
part of a stem. Choose for each `k` a condition whose sequence takes the value `k` at `0`. These
conditions are pairwise incompatible. If `g n` is the `k` whose condition enters the generic filter
at stage `α + n`, then by genericity `g` agrees infinitely often with every function of the model
at stage `α`. Every family of `ℵ₁` functions appears at some stage `α`. -/

section Iteration

open BorelIn

/-- Conditions whose stems take prescribed values at `0`. -/
private theorem exists_stem_fun {M : Set ZFSet.{u}} [TransitiveModel M] {e : ZFSet.{u}}
    (he : e ∈ M) (hs : IsSurjection (aleph1In M)
      (ZFSet.prod (ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega))
        (aleph1In M)) e) :
    ∃ c ∈ M, ZFSet.IsFunc ZFSet.omega (aleph1In M) c ∧ ∀ k : ℕ, ∃ t ∈ finSeqs ZFSet.omega,
      ZFSet.pair ∅ (zfNat k) ∈ t ∧
        ZFSet.pair (apply c (zfNat k)) (ZFSet.pair (ZFSet.pair ∅ t) ∅) ∈ e := by
  let S := ZFSet.prod (b3FinSubsetsIn M ZFSet.omega) (finSeqs ZFSet.omega)
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hT : finSeqs ZFSet.omega ∈ M := finSeqs_mem_of_mem hW
  have hS : S ∈ M := prod_mem (b3FinSubsetsIn_mem hW) hT
  have hSO : ZFSet.prod S (aleph1In M) ∈ M := prod_mem hS aleph1In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
  have h0F : (∅ : ZFSet.{u}) ∈ b3FinSubsetsIn M ZFSet.omega :=
    (mem_b3FinSubsetsIn hW).mpr ⟨empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩
  have hP : Definable2 M (fun k ξ ↦ ∃ t ∈ finSeqs ZFSet.omega, ∃ s ∈ S,
      ∃ q ∈ ZFSet.prod S (aleph1In M), s = ZFSet.pair ∅ t ∧ q = ZFSet.pair s ∅ ∧
        ZFSet.pair ∅ k ∈ t ∧ ZFSet.pair ξ q ∈ e) := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ t ∈ ρ 2, ∃ s ∈ ρ 3, ∃ q ∈ ρ 4,
        s = ZFSet.pair (ρ 5) t ∧ q = ZFSet.pair s (ρ 5) ∧ ZFSet.pair (ρ 5) (ρ 0) ∈ t ∧
          ZFSet.pair (ρ 1) q ∈ ρ 6) :=
      PureDelta0.bex 2 (PureDelta0.bex 4 (PureDelta0.bex 6 ((PureDelta0.isPair 8 2 1).and
        ((PureDelta0.isPair 1 8 0).and ((PureDelta0.pair_mem 8 3 2).and
          (PureDelta0.pair_mem 4 0 9))))))
    exact (h.toDefinable2 (M := M) [finSeqs ZFSet.omega, S, ZFSet.prod S (aleph1In M), ∅, e]
      (by simp [hT, hS, hSO, empty_mem M, he])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨c, hc, hcf, hcs⟩ := exists_selector_of_definable hW aleph1In_mem hP
    (forall_mem_omega.mpr fun k ↦ by
      have ht : ({ZFSet.pair ∅ (zfNat.{u} k)} : ZFSet.{u}) ∈ finSeqs ZFSet.omega := by
        refine mem_finSeqs.mpr ⟨zfNat 1, zfNat_mem_omega 1, fun z hz ↦ ?_, fun i hi ↦ ?_⟩
        · rw [ZFSet.mem_singleton.mp hz]
          exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff (m := 0).mpr Nat.one_pos, zfNat_mem_omega k⟩
        · obtain ⟨i, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 1) hi)
          obtain rfl : i = 0 := Nat.lt_one_iff.mp (zfNat_mem_iff.mp hi)
          exact ⟨zfNat k, ZFSet.mem_singleton.mpr rfl, fun y hy ↦
            (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2⟩
      have hsS := ZFSet.pair_mem_prod.mpr ⟨h0F, ht⟩
      have hq := ZFSet.pair_mem_prod.mpr ⟨hsS, h01⟩
      obtain ⟨ξ, hξ, hξe⟩ := hs.2 _ hq
      exact ⟨ξ, hξ, _, ht, _, hsS, _, hq, rfl, rfl, ZFSet.mem_singleton.mpr rfl, hξe⟩)
  refine ⟨c, hc, hcf, fun k ↦ ?_⟩
  obtain ⟨t, ht, s, -, q, -, rfl, rfl, hk, hq⟩ := hcs _ (zfNat_mem_omega k)
  exact ⟨t, ht, hk, hq⟩

/-- The generic filter meets the guess of a function from the model at stage `α`. -/
private theorem exists_guess (M : CTM.{u}) {book α s c : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hgood : ∀ γ ∈ aleph2In M.carrier,
      FSStageGood M.carrier γ (fsIterLe M.carrier book γ) (apply book γ))
    (hα : α ∈ aleph2In M.carrier) (hs : s ∈ M.carrier)
    (hsf : ZFSet.IsFunc ZFSet.omega (aleph2In M.carrier) s)
    (hlt : ∀ m n : ℕ, m < n → apply s (zfNat.{u} m) ∈ apply s (zfNat.{u} n))
    (hsub : ∀ n : ℕ, α ⊆ apply s (zfNat.{u} n)) (hc : c ∈ M.carrier)
    (hcf : ZFSet.IsFunc ZFSet.omega (aleph1In M.carrier) c) {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hb hbf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G)
    (hGα : IsGeneric (fsIterPoset M.carrier book hb hbf α (ZFSet.mem_insert_of_mem _ hα))
      {p | p ∈ G ∧ p ∈ fsDomain M.carrier α}) {a : ℕ → ℕ}
    (ha : BorelIn.code.{u} a ∈ (M.extend _ hGα).carrier) (N : ℕ) :
    ∃ n, N ≤ n ∧ ∃ p ∈ G, ZFSet.pair (apply s (zfNat n)) (apply c (zfNat (a n))) ∈ p := by
  have hω2Ins := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  have hαIns := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  have hαSub : α ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα
  let P := fsIterPoset M.carrier book hb hbf (aleph2In M.carrier) hω2Ins
  let Q := fsIterPoset M.carrier book hb hbf α hαIns
  let W := ZFSet.omega.{u}
  have hW : W ∈ M.carrier := omega_mem
  have hWW : ZFSet.prod W W ∈ M.carrier := prod_mem hW hW
  obtain ⟨τ, hτ, hτn, hτa⟩ := ha
  obtain ⟨F, hF, -, hFs⟩ := ccc_nice_antichain_map M Q hWW hτ hτn
  have hA : antichainsIn M.carrier Q ∈ M.carrier := antichainsIn_mem Q
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hWW hA).mp hF
  let E := ZFSet.sep (fun p ↦ ∃ n ∈ W, ∃ k ∈ W, ∃ z ∈ ZFSet.prod W W, z = ZFSet.pair n k ∧
    zfNat N ⊆ n ∧ (∃ A ∈ antichainsIn M.carrier Q, ZFSet.pair z A ∈ F ∧
      ∃ w ∈ A, ZFSet.pair p w ∈ P.le) ∧ ∃ i ∈ aleph2In M.carrier, ZFSet.pair n i ∈ s ∧
        ∃ ξ ∈ aleph1In M.carrier, ZFSet.pair k ξ ∈ c ∧ ZFSet.pair i ξ ∈ p) P.P
  have hE : E ∈ M.carrier := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ n ∈ ρ 1, ∃ k ∈ ρ 1, ∃ z ∈ ρ 2,
        z = ZFSet.pair n k ∧ ρ 3 ⊆ n ∧ (∃ A ∈ ρ 4, ZFSet.pair z A ∈ ρ 5 ∧
          ∃ w ∈ A, ZFSet.pair (ρ 0) w ∈ ρ 6) ∧ ∃ i ∈ ρ 7, ZFSet.pair n i ∈ ρ 8 ∧
            ∃ ξ ∈ ρ 9, ZFSet.pair k ξ ∈ ρ 10 ∧ ZFSet.pair i ξ ∈ ρ 0) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 4 ((PureDelta0.isPair 2 1 0).and
        ((PureDelta0.subset 6 2).and ((PureDelta0.bex 7 ((PureDelta0.pair_mem 1 0 9).and
          (PureDelta0.bex 0 (PureDelta0.pair_mem 5 0 11)))).and
            (PureDelta0.bex 10 ((PureDelta0.pair_mem 3 0 12).and
              (PureDelta0.bex 13 ((PureDelta0.pair_mem 3 0 15).and
                (PureDelta0.pair_mem 1 0 5))))))))))
    exact sep_mem_of_definable ((h.toDefinable1 (M := M.carrier) [W, ZFSet.prod W W, zfNat N,
      antichainsIn M.carrier Q, F, P.le, aleph2In M.carrier, s, aleph1In M.carrier, c]
      (by simp [hW, hWW, hA, hFM, P.le_mem, hs, hc, aleph1In_mem, aleph2In_mem,
        TransitiveModel.trans hW (zfNat_mem_omega N)])).of_iff fun _ _ ↦ Iff.rfl) P.P_mem
  by_contra hno
  obtain ⟨r, hr, -, hrE⟩ := b3_exists_cond_avoiding_of_generic P hG hG.one_mem hE
    fun p hp hpG ↦ by
      obtain ⟨-, n, hn, k, hk, z, hz, rfl, hNn, ⟨A, -, hzA, w, hw, hpw⟩, i, -, hni, ξ, -, hkξ,
        hiξ⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      refine hno ⟨n, zfNat_subset_iff.mp hNn, p, hpG, ?_⟩
      have hAF := apply_eq_of_mem (isFunction_of_isFunc hFf) hzA
      have hwQ : w ∈ Q.P := ((mem_antichainsIn Q).mp (hAF ▸ apply_mem_codomain hFf hz)).2.1 hw
      have hwG : w ∈ G := hG.upward hpG
        (fsDomain_mono (TransitiveModel.trans aleph2In_mem hα) aleph2In_mem hαSub hwQ) hpw
      have hak : a n = k := pair_code.mp (hτa ▸ (hFs _ hz _ hGα).mpr ⟨w, hAF ▸ hw, hwG, hwQ⟩)
      rw [hak, apply_eq_of_mem (isFunction_of_isFunc hsf) hni,
        apply_eq_of_mem (isFunction_of_isFunc hcf) hkξ]
      exact hiξ
  have hrP : r ∈ fsDomain M.carrier (aleph2In M.carrier) := hG.subset hr
  have hrα := (fsIter_stage_filter_basic M hb hbf hα (hgood α hα) hG).2.2.2.2.2 r hr
  obtain ⟨L, hL⟩ := fsRandom_exists_bound_dom_seq hlt hrP
  let n := max N L
  have hz : ZFSet.pair (zfNat.{u} n) (zfNat (a n)) ∈ ZFSet.prod W W :=
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩
  obtain ⟨w, hw, hwG⟩ := (hFs _ hz _ hGα).mp (hτa ▸ pair_code.mpr rfl)
  obtain ⟨v, hv, hvr, hvw⟩ := hGα.toIsFilter.directed hrα hwG
  obtain ⟨hr', -, hr'v, hr'r⟩ := fsIter_compat_of_le_restrict hω2Ins hαIns hαSub hrP hv.2 hvr
  have hγ := apply_mem_codomain hsf (zfNat_mem_omega n)
  have hξ := apply_mem_codomain hcf (zfNat_mem_omega (a n))
  have hfresh : apply s (zfNat n) ∉ dom (v ∪ (r \ restrict r α)) := fun h ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp h
    rcases ZFSet.mem_union.mp hy with hy | hy
    · exact ZFSet.mem_irrefl _ (hsub n (ZFSet.pair_mem_prod.mp
        (((mem_fsDomain (TransitiveModel.trans aleph2In_mem hα)).mp hv.2).2.1 hy)).1)
    · exact hL n (le_max_right _ _) (mem_dom.mpr ⟨y, (ZFSet.mem_sdiff.mp hy).1⟩)
  obtain ⟨hq, hqr', -⟩ := fsIter_insert_fresh_le M hb hbf hgood hr' hγ hξ hfresh
  have hvw' : P.Le v w := (fsIter_le_iff_of_mem hω2Ins hαIns hαSub hv.2 hwG.2).mpr hvw
  refine hrE _ hq (P.le_trans hqr' hr'r) (ZFSet.mem_sep.mpr ⟨hq, _, zfNat_mem_omega n, _,
    zfNat_mem_omega (a n), _, hz, rfl, zfNat_subset_iff.mpr (le_max_left _ _),
    ⟨_, apply_mem_codomain hFf hz, pair_apply_mem (isFunction_of_isFunc hFf)
      ((dom_eq_of_isFunc hFf).symm ▸ hz), w, hw, P.le_trans hqr' (P.le_trans hr'v hvw')⟩,
    _, hγ, pair_apply_mem (isFunction_of_isFunc hsf)
      ((dom_eq_of_isFunc hsf).symm ▸ zfNat_mem_omega n), _, hξ,
    pair_apply_mem (isFunction_of_isFunc hcf)
      ((dom_eq_of_isFunc hcf).symm ▸ zfNat_mem_omega (a n)), ZFSet.mem_insert _ _⟩)

/-- After the finite-support iteration of the stem forcings, every family of `ℵ₁` functions is
predicted along every function. -/
private theorem book7b_exists_predicts (M : CTM.{u}) {book e : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (he : e ∈ M.carrier) (hes : IsSurjection (aleph1In M.carrier)
      (ZFSet.prod (ZFSet.prod (b3FinSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega))
        (aleph1In M.carrier)) e)
    (hgood : ∀ γ ∈ aleph2In M.carrier,
      b3FSStage7bGood M.carrier e γ (fsIterLe M.carrier book γ) (apply book γ) ∧
        FSStageGood M.carrier γ (fsIterLe M.carrier book γ) (apply book γ)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hb hbf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ∀ X ∈ (M.extend _ hG).carrier, X ⊆ omegaFunsIn (M.extend _ hG).carrier →
      HasInjectionIn (M.extend _ hG).carrier X (aleph1In (M.extend _ hG).carrier) →
      ∀ f : ℕ → ℕ, BorelIn.code.{u} f ∈ (M.extend _ hG).carrier →
        ∃ g : ℕ → ℕ, BorelIn.code.{u} g ∈ (M.extend _ hG).carrier ∧ Predicts X f g := by
  have hω2Ins := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  let P := fsIterPoset M.carrier book hb hbf (aleph2In M.carrier) hω2Ins
  let K := (M.extend P hG).carrier
  have hMK : M.carrier ⊆ K := subset_genericExtension P hG.one_mem
  intro X hX hXs hXc f hf
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hWW : ZFSet.prod ZFSet.omega.{u} ZFSet.omega ∈ M.carrier := prod_mem hW hW
  have hfc : IsCountableIn K {BorelIn.code.{u} f} := isCountableIn_of_isFiniteIn (singleton_mem hf)
    (isFiniteIn_insert hf (empty_mem K) isFiniteIn_empty)
  have hfX : ({code f} : ZFSet.{u}) ∈ K := singleton_mem hf
  obtain ⟨α, hα, hXα⟩ := fsIter_aleph1_subset_stage M hb hbf hWW
    (hasInjectionIn_trans hWW hW aleph1In_mem hasInjectionIn_omega_prod_omega
      (hasInjectionIn_of_subset hW omega_subset_aleph1In)) hG (union_mem hX hfX)
    (fun x hx ↦ by
      have hx' : x ∈ omegaFunsIn K := (ZFSet.mem_union.mp hx).elim (fun h ↦ hXs h) fun h ↦
        ZFSet.mem_singleton.mp h ▸ code_mem_iff.mpr hf
      obtain ⟨h, h'⟩ := mem_omegaFunsIn.mp hx'
      exact (mem_powersetIn (hMK hWW)).mpr ⟨h, h'.1⟩)
    (hasInjectionIn_union_aleph1 hX hfX hXc (hasInjectionIn_trans hfX omega_mem aleph1In_mem hfc
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)))
  have hαIns := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  let Q := fsIterPoset M.carrier book hb hbf α hαIns
  have hGα : IsGeneric Q {p | p ∈ G ∧ p ∈ fsDomain M.carrier α} :=
    fsIter_generic_restrict hb hbf hω2Ins hαIns (isOrdinal_aleph2In.isTransitive _ hα) hG
  let L := (M.extend Q hGα).carrier
  have hfL : code f ∈ L := hXα _ (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_singleton.mpr rfl)))
  obtain ⟨s, hs, hsf, -, -, hlt, hsub⟩ := exists_fsRandom_succSeq hα
  obtain ⟨c, hc, hcf, hcs⟩ := exists_stem_fun he hes
  have huniq (n j k : ℕ) (hj : ∃ p ∈ G, ZFSet.pair (apply s (zfNat n)) (apply c (zfNat j)) ∈ p)
      (hk : ∃ p ∈ G, ZFSet.pair (apply s (zfNat n)) (apply c (zfNat k)) ∈ p) : j = k := by
    have hγ := apply_mem_codomain hsf (zfNat_mem_omega n)
    have hGγ := fsIter_generic_restrict hb hbf hω2Ins (ZFSet.mem_insert_of_mem _ hγ)
      (isOrdinal_aleph2In.isTransitive _ hγ) hG
    obtain ⟨-, hH1, -, -, hdir, -⟩ := fsIter_stage_filter_basic M hb hbf hγ (hgood _ hγ).2 hG
    have hp := b3_all_generics_of_local7bGood M hb hbf hγ he (apply_mem_codomain hbf hγ)
      (hgood _ hγ).1 hGγ hGγ.one_mem
    have hH (i : ℕ) (hi : ∃ p ∈ G, ZFSet.pair (apply s (zfNat n)) (apply c (zfNat i)) ∈ p) :
        apply c (zfNat i) ∈ ZFSet.sep (fun ξ ↦ ∃ p ∈ genericSet P G,
          ZFSet.pair (apply s (zfNat n)) ξ ∈ p) (aleph1In M.carrier) :=
      ZFSet.mem_sep.mpr ⟨apply_mem_codomain hcf (zfNat_mem_omega i),
        hi.imp fun p hp ↦ ⟨(mem_genericSet hG.subset).mpr hp.1, hp.2⟩⟩
    obtain ⟨ζ, hζ, hζj, hζk⟩ := hdir _ (hH j hj) _ (hH k hk)
    have hζ1 := hH1 hζ
    obtain ⟨y, hy, -⟩ := hes.1.2 ζ hζ1
    obtain ⟨st, hst, η, hη, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hes.1.1 hy)).2
    obtain ⟨s', hs', t', ht', rfl⟩ := ZFSet.mem_prod.mp hst
    have h0F : (∅ : ZFSet.{u}) ∈ b3FinSubsetsIn M.carrier ZFSet.omega :=
      (mem_b3FinSubsetsIn hW).mpr ⟨empty_mem _, ZFSet.empty_subset _, isFiniteIn_empty⟩
    have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
    have hin (i : ℕ) (hi : ZFSet.pair ζ (apply c (zfNat i)) ∈ fsEvalRel M.carrier
        (apply book (apply s (zfNat n))) (genericSet (fsIterPoset M.carrier book hb hbf
          (apply s (zfNat n)) (ZFSet.mem_insert_of_mem _ hγ))
            {p | p ∈ G ∧ p ∈ fsDomain M.carrier (apply s (zfNat n))})) :
        ZFSet.pair ∅ (zfNat i) ∈ t' := by
      obtain ⟨t, ht, hit, hte⟩ := hcs i
      exact (hp.2.2.2.2.2.1 ζ hζ1 _ (apply_mem_codomain hcf (zfNat_mem_omega i)) hi ∅ h0F t ht ∅
        h01 hte s' hs' t' ht' η hη hy).2 hit
    obtain ⟨m, -, ht'f⟩ := mem_finSeqs.mp ht'
    exact zfNat_injective ((isFunction_of_isFunc ht'f).2 _ _ _ (hin j hζj) (hin k hζk))
  have hGK : genericSet P G ∈ (M.extend P hG).carrier :=
    genericSet_mem_genericExtension P hG.toIsFilter
  have hR : Definable2 K (fun n k ↦ ∀ j ∈ ZFSet.omega, (∃ p ∈ genericSet P G,
      ∃ i ∈ aleph2In M.carrier, ZFSet.pair n i ∈ s ∧ ∃ ξ ∈ aleph1In M.carrier,
        ZFSet.pair j ξ ∈ c ∧ ZFSet.pair i ξ ∈ p) → j = k) := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ j ∈ ρ 2, (∃ p ∈ ρ 3, ∃ i ∈ ρ 4,
        ZFSet.pair (ρ 0) i ∈ ρ 5 ∧ ∃ ξ ∈ ρ 6, ZFSet.pair j ξ ∈ ρ 7 ∧ ZFSet.pair i ξ ∈ p) →
          j = ρ 1) :=
      PureDelta0.ball 2 ((PureDelta0.bex 4 (PureDelta0.bex 6 ((PureDelta0.pair_mem 3 0 8).and
        (PureDelta0.bex 9 ((PureDelta0.pair_mem 3 0 11).and (PureDelta0.pair_mem 1 0 2)))))).imp
          (PureDelta0.eq 0 2))
    exact (h.toDefinable2 (M := K) [ZFSet.omega, genericSet P G, aleph2In M.carrier, s,
      aleph1In M.carrier, c] (by simp [hMK hW, hMK hs, hMK hc, hMK aleph1In_mem,
        hMK aleph2In_mem, K, hGK])).of_iff
      fun _ _ ↦ Iff.rfl
  have hread (n j : ℕ) : (∃ p ∈ genericSet P G, ∃ i ∈ aleph2In M.carrier,
      ZFSet.pair (zfNat n) i ∈ s ∧ ∃ ξ ∈ aleph1In M.carrier, ZFSet.pair (zfNat j) ξ ∈ c ∧
        ZFSet.pair i ξ ∈ p) ↔
      ∃ p ∈ G, ZFSet.pair (apply s (zfNat n)) (apply c (zfNat j)) ∈ p := by
    constructor
    · rintro ⟨p, hp, i, -, hi, ξ, -, hξ, h⟩
      rw [apply_eq_of_mem (isFunction_of_isFunc hsf) hi,
        apply_eq_of_mem (isFunction_of_isFunc hcf) hξ]
      exact ⟨p, (mem_genericSet hG.subset).mp hp, h⟩
    · rintro ⟨p, hp, h⟩
      exact ⟨p, (mem_genericSet hG.subset).mpr hp, _, apply_mem_codomain hsf (zfNat_mem_omega n),
        pair_apply_mem (isFunction_of_isFunc hsf)
          ((dom_eq_of_isFunc hsf).symm ▸ zfNat_mem_omega n), _,
        apply_mem_codomain hcf (zfNat_mem_omega j), pair_apply_mem (isFunction_of_isFunc hcf)
          ((dom_eq_of_isFunc hcf).symm ▸ zfNat_mem_omega j), h⟩
  obtain ⟨g, hg, hgs⟩ := choose_fun hR fun n ↦ by
    simp only [forall_mem_omega, hread, zfNat_injective.eq_iff]
    by_cases h : ∃ k : ℕ, ∃ p ∈ G, ZFSet.pair (apply s (zfNat n)) (apply c (zfNat k)) ∈ p
    · obtain ⟨k, hk⟩ := h
      exact ⟨k, fun j hj ↦ huniq n j k hj hk⟩
    · exact ⟨0, fun j hj ↦ (h ⟨j, hj⟩).elim⟩
  simp only [forall_mem_omega, hread, zfNat_injective.eq_iff] at hgs
  refine ⟨g, hg, fun a ha N ↦ ?_⟩
  have haL : code a ∈ L := hXα _ (ZFSet.mem_union.mpr (Or.inl ha))
  have hcomp : BorelIn.code.{u} (fun n ↦ a (f n)) ∈ L := by
    have hD : Definable2 L (fun n k ↦ ∃ m ∈ ZFSet.omega, ZFSet.pair n m ∈ code f ∧
        ZFSet.pair m k ∈ code a) :=
      ((PureDelta0.bex 2 ((PureDelta0.pair_mem 1 0 4).and
        (PureDelta0.pair_mem 0 2 5))).toDefinable2 (M := L) [ZFSet.omega, code f, code a]
          (by simp [omega_mem (M := L), hfL, haL])).of_iff fun _ _ ↦ Iff.rfl
    obtain ⟨b, hb, hbs⟩ := choose_fun hD fun n ↦
      ⟨a (f n), _, zfNat_mem_omega (f n), pair_code.mpr rfl, pair_code.mpr rfl⟩
    simp only [exists_mem_omega, pair_code] at hbs
    have : b = fun n ↦ a (f n) := funext fun n ↦ by
      obtain ⟨m, h, h'⟩ := hbs n
      exact h'.symm.trans (congrArg a h.symm)
    exact this ▸ hb
  obtain ⟨n, hn, h⟩ := exists_guess M hb hbf (fun γ hγ ↦ (hgood γ hγ).2) hα hs hsf hlt hsub hc hcf
    hG hGα hcomp N
  exact ⟨n, hn, hgs n _ h⟩

end Iteration

/-- A model of `ℵ₁ < 𝔰`, `ℵ₁ < 𝔟` and `𝔠 = ℵ₂ < 2^ℵ₁` with a Souslin tree, in which every family
of `ℵ₁` functions is predicted along every function. -/
private theorem exists_ctm_model7b_predicts :
    ∃ M : CTM.{u}, ExistsBinarySouslinTreeIn M.carrier ∧
      ¬ SplittingNumberEqAleph1In M.carrier ∧ ¬ BoundingNumberEqAleph1In M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧ ¬ PowerAleph1EqContinuumIn M.carrier ∧
      ∀ X ∈ M.carrier, X ⊆ omegaFunsIn M.carrier →
        HasInjectionIn M.carrier X (aleph1In M.carrier) →
        ∀ f : ℕ → ℕ, BorelIn.code.{u} f ∈ M.carrier →
          ∃ g : ℕ → ℕ, BorelIn.code.{u} g ∈ M.carrier ∧ BorelIn.Predicts X f g := by
  -- Step 1: `M₁ = L[Add(ω₁, ℵ₃)]` with `CH`, `ST`, `ℵ₃ ↪ 𝒫(ω₁)`, and `|𝒫(ω₂)| ≤ ℵ₅`.
  obtain ⟨M₀, _, hGCH₀, _, hD₀⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH₀
  obtain ⟨S₀, hS₀M, hS₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD₀
  let pos1 := addOmega1Poset M₀.carrier (aleph3In M₀.carrier) aleph3In_mem
  have hClosed₁ : IsCountablyClosedIn M₀.carrier pos1 :=
    addOmega1Poset_isCountablyClosed aleph3In_mem
  have hcc₁ : HasAleph2CC M₀.carrier pos1 := addOmega1Poset_aleph2_cc_of_ch hCH₀ aleph3In_mem
  obtain ⟨G₁, hG₁, _⟩ := exists_generic M₀ pos1 pos1.one_mem_P
  let M₁ := M₀.extend pos1 hG₁
  have : TransitiveModel M₁.carrier := M₁.model
  have hCH₁ : CHIn M₁.carrier := countablyClosed_preserves_chIn M₀ pos1 hClosed₁ hG₁ hCH₀
  have hS₁M : S₀ ∈ M₁.carrier := subset_genericExtension pos1 hG₁.one_mem hS₀M
  have hS₁ : IsBinarySouslinTreeIn M₁.carrier S₀ :=
    countablyClosed_preserves_souslin_tree M₀ pos1 hClosed₁ hG₁ hS₀M hS₀
  have h3Eq₁ : aleph3In M₁.carrier = aleph3In M₀.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephNat M₀ pos1 hClosed₁ hcc₁ hG₁ 3
  have h3ToPow1₁ : HasInjectionIn M₁.carrier (aleph3In M₁.carrier)
      (TransitiveModel.powersetIn M₁.carrier (aleph1In M₁.carrier)) :=
    h3Eq₁.symm ▸ addOmega1Poset_adds_kappa_subsets M₀ aleph3In_mem hG₁
  -- Step 2: Run the length-`ω₂` FS iteration of `M(U_α) × 𝔻_α` over `M₁`!
  obtain ⟨eStems, heM, heSurj, he0⟩ := b3_exists_eStems (M := M₁.carrier)
  obtain ⟨book, hBookM, hBookFunc, hBookAll⟩ := b3_exists_book7b M₁ hCH₁ heM heSurj he0
  let hω2Ins : aleph2In M₁.carrier ∈ insert (aleph2In M₁.carrier) (aleph2In M₁.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M₁.carrier book hBookM hBookFunc (aleph2In M₁.carrier) hω2Ins
  have hCCC₂ : HasCCC M₁.carrier P₂ :=
    fsIter_hasCCC M₁ hBookM hBookFunc (aleph2In M₁.carrier) hω2Ins
  obtain ⟨G₂, hG₂, _⟩ := exists_generic M₁ P₂ P₂.one_mem_P
  let M₂ := M₁.extend P₂ hG₂
  have : TransitiveModel M₂.carrier := M₂.model
  have hSub12 : M₁.carrier ⊆ M₂.carrier := subset_genericExtension P₂ hG₂.one_mem
  have h1Eq : aleph1In M₂.carrier = aleph1In M₁.carrier := ccc_aleph1In_eq M₁ P₂ hCCC₂ hG₂
  have h2Eq : aleph2In M₂.carrier = aleph2In M₁.carrier := ccc_aleph2In_eq M₁ P₂ hCCC₂ hG₂
  have h3Eq : aleph3In M₂.carrier = aleph3In M₁.carrier := ccc_alephNatIn_eq M₁ P₂ hCCC₂ hG₂ 3
  -- (1) `ST` preserved by Kunen VII Ex. H10!
  have hST : ExistsBinarySouslinTreeIn M₂.carrier :=
    ⟨S₀, hSub12 hS₁M, fsIter_sigmaCentred_preserves_binarySouslinTree M₁ hBookM hBookFunc
      (fun β hβ2 hGood Gβ hGβ =>
        (b3_fsIter_isSigmaCentred_iff M₁ hBookM hBookFunc (ZFSet.mem_insert_of_mem _ hβ2)
          (apply_mem_codomain hBookFunc hβ2) hGood.1).mp (hBookAll β hβ2).2.2.1 Gβ hGβ)
      hω2Ins hG₂ hS₁M hS₁⟩
  have hNotS1 : ¬ SplittingNumberEqAleph1In M₂.carrier :=
    b3_book7b_not_splittingNumberEqAleph1In M₁ hBookM hBookFunc heM heSurj.1
      (fun α hα2 => ⟨(hBookAll α hα2).1, (hBookAll α hα2).2.2.2⟩) hG₂
  have hNotB1 : ¬ BoundingNumberEqAleph1In M₂.carrier :=
    b3_book7b_not_boundingNumberEqAleph1In M₁ hBookM hBookFunc heM heSurj.1
      (fun α hα2 => ⟨(hBookAll α hα2).1, (hBookAll α hα2).2.2.2⟩) hG₂
  -- (4) `¬ CH` and (5) `𝔠 = ℵ₂`!
  have hNotCH : ¬ CHIn M₂.carrier := fun hCH => hNotB1 (chIn_implies_boundingNumberEqAleph1In hCH)
  have hPowWLe2 : HasInjectionIn M₂.carrier
      (TransitiveModel.powersetIn M₂.carrier ZFSet.omega) (aleph2In M₂.carrier) :=
    h2Eq.symm ▸ b3_ch_ccc_powerset_omega_bound M₁ P₂ hCCC₂ aleph2In_mem
      (omega_subset_alephNatIn 2) (b3_hasInjectionIn_funsIn_omega_aleph2_of_ch hCH₁)
      hasInjectionIn_fsDomain_aleph2 hG₂
  have hC2 : ContinuumEqAleph2In M₂.carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph1In_mem hNotCH, hPowWLe2⟩
  -- (6) `¬ (2^{ℵ₁} = 𝔠)` (`ℵ₃ ↪ 𝒫(ω₁)` preserved from `M₁`, while `𝒫(ω) ↪ ℵ₂`)!
  have hNotPow1 : ¬ PowerAleph1EqContinuumIn M₂.carrier := by
    intro hEq1
    obtain ⟨e3, he3M, he3Inj⟩ := h3ToPow1₁
    have h3ToPow1₂ : HasInjectionIn M₂.carrier (aleph3In M₂.carrier)
        (TransitiveModel.powersetIn M₂.carrier (aleph1In M₂.carrier)) := by
      rw [h3Eq, h1Eq]
      exact hasInjectionIn_trans (hSub12 aleph3In_mem) (hSub12
        (TransitiveModel.powersetIn_mem aleph1In_mem))
        (TransitiveModel.powersetIn_mem (hSub12 aleph1In_mem)) ⟨e3, hSub12 he3M, he3Inj⟩
        (hasInjectionIn_of_subset (hSub12 (TransitiveModel.powersetIn_mem aleph1In_mem)) fun X hX =>
          by
          obtain ⟨hXM,
            hXSub⟩ := (TransitiveModel.mem_powersetIn (M := M₁.carrier) aleph1In_mem).mp hX
          exact (TransitiveModel.mem_powersetIn (M :=
            M₂.carrier) (hSub12 aleph1In_mem)).mpr ⟨hSub12 hXM, hXSub⟩)
    have h3To2 : HasInjectionIn M₂.carrier (aleph3In M₂.carrier) (aleph2In M₂.carrier) :=
      hasInjectionIn_trans aleph3In_mem
        (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem h3ToPow1₂
        (hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem)
          (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph2In_mem hEq1 hPowWLe2)
    exact (isCardinalIn_alephNatIn (M := M₂.carrier) 3).2 (aleph2In M₂.carrier)
      (alephNatIn_mem_succ 2) h3To2
  exact ⟨M₂, hST, hNotS1, hNotB1, hC2, hNotPow1, book7b_exists_predicts M₁ hBookM hBookFunc heM
    heSurj (fun α hα2 ↦ ⟨(hBookAll α hα2).1, (hBookAll α hα2).2.2.2⟩) hG₂⟩

/-- Random reals over a model of `ℵ₁ < 𝔟` in which Borel's conjecture fails, with `2^ℵ₁ > 𝔠`. -/
theorem exists_ctm_random_over_large_bounding_large_power_not_borelIn :
    ∃ N : CTM.{u}, RandomProfile N ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ DominatingNumberEqAleph1In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier ∧
      ¬ BorelIn N.carrier := by
  obtain ⟨M, hS, -, hb, hc, hp, hX⟩ := exists_ctm_model7b_predicts.{u}
  obtain ⟨N, hN, hBN, hbN, hdN, hpN⟩ := exists_random_extension_not_borelIn M hc.2 hS
    (BorelIn.not_borelIn_of_exists_predicts hX)
  exact ⟨N, hN, fun h ↦ hb (hbN.mp h),
    fun h ↦ hb (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In (hdN.mp h)),
    fun h ↦ hp ((power_iff_of_continuum hc).mp (hpN.mp h)), hBN⟩

end TopologyByExample.Forcing
