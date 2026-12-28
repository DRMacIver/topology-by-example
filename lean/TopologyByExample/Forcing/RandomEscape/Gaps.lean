/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FSRandom.Real
public import TopologyByExample.Forcing.Model.FunctionValues
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.Cardinals.Finite
import TopologyByExample.Forcing.CohenSymmetry.Bounds
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.FSRandom.Cichon

/-!
# Column gaps from the first bits of iterated random reals

An injection assigns a distinct stage to each position of each column.
Every column sees a one by density. Two internal selections assemble
the first such positions into a family of functions in the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel CohenSymmetry

/-- The bit `o` at the place `z` of the real with the index `j (a, n, k)` belongs to `p`. -/
@[expose] def hit (κ l j bit z o p a n k : ZFSet.{u}) : Prop :=
  ∃ β ∈ κ, ZFSet.pair (ZFSet.pair a (ZFSet.pair n k)) β ∈ j ∧
    ∃ ξ ∈ l, ZFSet.pair (ZFSet.pair β (ZFSet.pair z o)) ξ ∈ bit ∧
      ZFSet.pair β ξ ∈ p

private theorem triple_pair_mem (a n k b j : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.pair (ZFSet.pair (ρ a) (ZFSet.pair (ρ n) (ρ k))) (ρ b) ∈ ρ j) := by
  refine (PureDelta0.bex_pair_mem j ((PureDelta0.eq 0 (b + 2)).and
    (PureDelta0.bex_pair 1 ((PureDelta0.eq 1 (a + 4)).and
      (PureDelta0.isPair (n + 4) (k + 4) 0))))).of_iff fun ρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨_, _, h, rfl, _, _, rfl, rfl, rfl⟩
    exact h
  exact fun h ↦ ⟨_, _, h, rfl, _, _, rfl, rfl, rfl⟩

theorem hit_delta (κ l j bit z o p a n k : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      hit (ρ κ) (ρ l) (ρ j) (ρ bit) (ρ z) (ρ o) (ρ p) (ρ a) (ρ n) (ρ k)) :=
  PureDelta0.bex κ ((triple_pair_mem (a + 1) (n + 1) (k + 1) 0 (j + 1)).and
    (PureDelta0.bex (l + 1) ((triple_pair_mem 1 (z + 2) (o + 2) 0 (bit + 2)).and
      (PureDelta0.pair_mem 1 0 (p + 2)))))

private def firstHit (κ l j bit p a n k : ZFSet.{u}) : Prop :=
  hit κ l j bit (zfNat 0) (zfNat 1) p a n k ∧
    ∀ i ∈ k, ¬hit κ l j bit (zfNat 0) (zfNat 1) p a n i

private theorem firstHit_definable {E : Set ZFSet.{u}} [TransitiveModel E]
    {κ l j bit p : ZFSet.{u}} (hκ : κ ∈ E) (hl : l ∈ E) (hj : j ∈ E)
    (hb : bit ∈ E) (hp : p ∈ E) : Definable3 E (firstHit κ l j bit p) := by
  have hz : zfNat.{u} 0 ∈ E := trans omega_mem (zfNat_mem_omega 0)
  have ho : zfNat.{u} 1 ∈ E := trans omega_mem (zfNat_mem_omega 1)
  have d := ((hit_delta 3 4 5 6 7 8 9 0 1 2).and
    (PureDelta0.ball 2 (hit_delta 4 5 6 7 8 9 10 1 2 0).not)).toDefinable3
      (M := E) [κ, l, j, bit, zfNat 0, zfNat 1, p] (fun x hx ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
  exact d.of_iff fun _ _ ↦ by
    simp only [firstHit, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ]

private theorem gaps_of_hits {E : Set ZFSet.{u}} [TransitiveModel E]
    {κ l j bit p : ZFSet.{u}} (hκ : κ ∈ E) (hl : l ∈ E) (hj : j ∈ E)
    (hb : bit ∈ E) (hp : p ∈ E)
    (hh : ∀ a ∈ l, ∀ n ∈ ZFSet.omega,
      ∃ k ∈ ZFSet.omega, hit κ l j bit (zfNat 0) (zfNat 1) p a n k) :
    ∃ g ∈ funsIn E l (omegaFunsIn E),
      ∀ a ∈ l, ∀ n ∈ ZFSet.omega, firstHit κ l j bit p a n (apply (apply g a) n) := by
  classical
  have hd := firstHit_definable hκ hl hj hb hp
  let R (a f : ZFSet.{u}) := ∀ n ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega,
    ZFSet.pair n k ∈ f → firstHit κ l j bit p a n k
  have hr : Definable2 E R := by
    refine (DefinablePred.ball_const trans omega_mem (DefinablePred.ball_const trans omega_mem
      ((Delta0Pred.pair_mem trans nonempty 1 0 3).toDefinable.imp
        (hd.reindex (fun | 0 => 2 | 1 => 1 | _ => 0))))).of_iff fun _ _ ↦ ?_
    simp only [R, Function.comp_apply, envCons_zero, envCons_succ]
  have hex : ∀ a ∈ l, ∃ f ∈ omegaFunsIn E, R a f := by
    intro a ha
    have hda : Definable2 E (firstHit κ l j bit p a) := hd.spec (trans hl ha)
    have hmin : ∀ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, firstHit κ l j bit p a n k := by
      intro n hn
      obtain ⟨k, hk, hhit⟩ := hh a ha n hn
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hk
      have ex : ∃ m : ℕ, hit κ l j bit (zfNat 0) (zfNat 1) p a n (zfNat m) := ⟨i, hhit⟩
      refine ⟨_, zfNat_mem_omega (Nat.find ex), Nat.find_spec ex, ?_⟩
      intro r hr'
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hr')
      exact Nat.find_min ex (zfNat_mem_iff.mp hr')
    obtain ⟨f, hf, hff, hfm⟩ := exists_selector_of_definable omega_mem omega_mem hda hmin
    refine ⟨f, mem_omegaFunsIn.mpr ⟨hf, hff⟩, fun n hn k _ hnk ↦ ?_⟩
    rw [← apply_eq_of_mem (isFunction_of_isFunc hff) hnk]
    exact hfm n hn
  obtain ⟨g, hg, hgf, hgr⟩ := exists_selector_of_definable hl omegaFunsIn_mem hr hex
  refine ⟨g, (mem_funsIn hl omegaFunsIn_mem).mpr ⟨hg, hgf⟩, fun a ha n hn ↦ ?_⟩
  have hf := (mem_omegaFunsIn.mp (apply_mem_codomain hgf ha)).2
  exact hgr a ha n hn _ (apply_mem_codomain hf hn) (pair_apply_mem_of_isFunc hf hn)

private theorem fresh_position {M : Set ZFSet.{u}} [TransitiveModel M]
    {p j a n : ZFSet.{u}} (hp : p ∈ fsDomain M (aleph2In M))
    (hi : IsInjection (ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega ZFSet.omega))
      (aleph2In M) j) (ha : a ∈ aleph1In M) (hn : n ∈ ZFSet.omega) :
    ∃ k ∈ ZFSet.omega, apply j (ZFSet.pair a (ZFSet.pair n k)) ∉ dom p := by
  let f (m : ℕ) := apply j (ZFSet.pair a (ZFSet.pair n (zfNat m)))
  have hinj : Function.Injective f := by
    intro i k h
    have he := hi.apply_inj
      (ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.pair_mem_prod.mpr ⟨hn, zfNat_mem_omega i⟩⟩)
      (ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.pair_mem_prod.mpr ⟨hn, zfNat_mem_omega k⟩⟩) h
    exact zfNat_injective (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).2).2
  have hf := IsFiniteIn.finite ((mem_fsDomain aleph2In_mem).mp hp).2.2.2
  obtain ⟨m, hm⟩ := (hf.preimage hinj.injOn).bddAbove
  exact ⟨_, zfNat_mem_omega (m + 1), fun h ↦ Nat.not_succ_le_self m
    (hm (show m + 1 ∈ f ⁻¹' {x | x ∈ dom p} from h))⟩

private theorem column_hit (M : CTM.{u}) {book bit j a n : ZFSet.{u}}
    (hbm : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hgood : ∀ β ∈ aleph2In M.carrier,
      FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β))
    (hb : bit ∈ M.carrier)
    (hbit : ZFSet.IsFunc
      (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega (zfNat 2)))
      (aleph1In M.carrier) bit)
    (hj : j ∈ M.carrier)
    (hi : IsInjection
      (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega))
      (aleph2In M.carrier) j)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hbm hbf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G)
    (ha : a ∈ aleph1In M.carrier) (hn : n ∈ ZFSet.omega) :
    let P := fsIterPoset M.carrier book hbm hbf (aleph2In M.carrier) (ZFSet.mem_insert _ _)
    ∃ k ∈ ZFSet.omega, hit (aleph2In M.carrier) (aleph1In M.carrier) j bit (zfNat 0)
      (zfNat 1) (ZFSet.sUnion (genericSet P G)) a n k := by
  let P := fsIterPoset M.carrier book hbm hbf (aleph2In M.carrier) (ZFSet.mem_insert _ _)
  let H (p : ZFSet.{u}) := ∃ k ∈ ZFSet.omega,
    hit (aleph2In M.carrier) (aleph1In M.carrier) j bit (zfNat 0) (zfNat 1) p a n k
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h₁ : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h₂ : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hz : zfNat.{u} 0 ∈ M.carrier := trans hω (zfNat_mem_omega 0)
  have ho : zfNat.{u} 1 ∈ M.carrier := trans hω (zfNat_mem_omega 1)
  have ham := trans h₁ ha
  have hnm := trans hω hn
  have hd : Definable1 M.carrier H := by
    have d := (PureDelta0.bex 1 (hit_delta 3 4 5 6 7 8 1 9 10 0)).toDefinable1
      (M := M.carrier) [ZFSet.omega, aleph2In M.carrier, aleph1In M.carrier, j, bit,
        zfNat 0, zfNat 1, a, n] (fun x hx ↦ by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
          rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact d.of_iff fun _ _ ↦ by
      simp only [H, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  have dense : P.IsDense (ZFSet.sep H P.P) := by
    intro p hp
    obtain ⟨k, hk, hfree⟩ := fresh_position hp hi ha hn
    have hdj := ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩⟩
    have hβ := apply_mem_codomain hi.1 hdj
    have hdb := ZFSet.pair_mem_prod.mpr ⟨hβ, ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_omega 0, zfNat_mem_iff.mpr (show 1 < 2 from by decide)⟩⟩
    have hξ := apply_mem_codomain hbit hdb
    obtain ⟨hq, hqp, _⟩ := fsIter_insert_fresh_le M hbm hbf hgood hp hβ hξ hfree
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hq, k, hk, _, hβ, pair_apply_mem_of_isFunc hi.1 hdj, _, hξ,
      pair_apply_mem_of_isFunc hbit hdb, ZFSet.mem_insert _ _⟩, hqp⟩
  obtain ⟨p, hpg, hps⟩ := hG.meets_dense _ (sep_mem_of_definable hd P.P_mem) dense
  obtain ⟨k, hk, β, hβ, hβj, ξ, hξ, hξb, hh⟩ := (ZFSet.mem_sep.mp hps).2
  exact ⟨k, hk, β, hβ, hβj, ξ, hξ, hξb,
    ZFSet.mem_sUnion.mpr ⟨p, (mem_genericSet hG.subset).mpr hpg, hh⟩⟩

/-- In the iterated random extension, the initial zeros in each column give a strict
lower bound on the corresponding gap. All columns use a single ground injection. -/
theorem gap_sequence (M : CTM.{u}) {book eBook bitIdx j : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookFunc : ZFSet.IsFunc (aleph2In M.carrier)
      (funsIn M.carrier (aleph1In M.carrier)
        (fsRndTreeNames M.carrier (aleph2In M.carrier))) eBook)
    (hAllStageWith : ∀ γ ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier γ (fsIterLe M.carrier book γ) (apply book γ) (apply eBook γ))
    (hAllGood : ∀ γ ∈ aleph2In M.carrier,
      FSStageGood M.carrier γ (fsIterLe M.carrier book γ) (apply book γ))
    (hBitM : bitIdx ∈ M.carrier)
    (hBitFunc : ZFSet.IsFunc
      (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega (zfNat 2)))
      (aleph1In M.carrier) bitIdx)
    (hBitSpec : ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega, ∀ b ∈ zfNat 2,
      let ξ := apply bitIdx (ZFSet.pair γ (ZFSet.pair n b))
      ξ ∈ aleph1In M.carrier ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (fsRndBitTree n b)) ∈ apply eBook γ)
    (hj : j ∈ M.carrier)
    (hi : IsInjection
      (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega))
      (aleph2In M.carrier) j)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let P := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)
    let E := (M.extend P hG).carrier
    ∃ g ∈ funsIn E (aleph1In M.carrier) (omegaFunsIn E), ∀ a ∈ aleph1In M.carrier,
      ∀ n ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, (∀ i ∈ insert k k,
        ZFSet.pair (zfNat 0) (zfNat 0) ∈ fsRndReal bitIdx (genericSet P G)
          (apply j (ZFSet.pair a (ZFSet.pair n i)))) → k ∈ apply (apply g a) n := by
  let P := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)
  let E := (M.extend P hG).carrier
  have : TransitiveModel E := (M.extend P hG).model
  have hsub : M.carrier ⊆ E := subset_genericExtension P hG.one_mem
  have h₁ : aleph1In M.carrier ∈ E := hsub aleph1In_mem
  obtain ⟨g, hg, hfirst⟩ := gaps_of_hits (hsub aleph2In_mem) h₁ (hsub hj) (hsub hBitM)
    (sUnion_mem (genericSet_mem_genericExtension P hG.toIsFilter))
    (fun _ ha _ hn ↦ column_hit M hBookM hBookFunc hAllGood hBitM hBitFunc hj hi hG ha hn)
  refine ⟨g, hg, ?_⟩
  intro a ha n hn k hk hzero
  have hgf := (mem_funsIn h₁ omegaFunsIn_mem).mp hg |>.2
  have hm := apply_mem_codomain (mem_omegaFunsIn.mp (apply_mem_codomain hgf ha)).2 hn
  by_contra hle
  have hmk := ((isOrdinal_omega.mem hm).subset_iff_eq_or_mem (isOrdinal_omega.mem hk)).mp
    (((isOrdinal_omega.mem hk).notMem_iff_subset (isOrdinal_omega.mem hm)).mp hle)
  have h0 := hzero _ (ZFSet.mem_insert_iff.mpr hmk)
  obtain ⟨β, hβ, hβj, ξ, _, hξ, hh⟩ := (hfirst a ha n hn).1
  rw [apply_eq_of_mem (isFunction_of_isFunc hi.1) hβj] at h0
  obtain ⟨p, hp, hpx⟩ := ZFSet.mem_sUnion.mp hh
  have h1 : ZFSet.pair (zfNat 0) (zfNat 1) ∈ fsRndReal bitIdx (genericSet P G) β := by
    have ho := zfNat_mem_iff.{u}.mpr (show 1 < 2 from by decide)
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0, ho⟩,
      _, zfNat_mem_omega 0, _, ho, rfl, p, hp, ?_⟩
    rwa [apply_eq_of_mem (isFunction_of_isFunc hBitFunc) hξ]
  have hreal := (fsRndReal_mem_cantorRealsIn M hBookM hBookFunc heBookFunc
    hAllStageWith hAllGood hBitM hBitFunc hBitSpec hβ hG).1
  have hf := isFunction_of_isFunc (mem_cantorRealsIn.mp hreal).2
  exact Nat.zero_ne_one (zfNat_injective (hf.2 _ _ _ h0 h1))

end TopologyByExample.Forcing.RandomEscape
