/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tall.Transfer
public import TopologyByExample.Forcing.Constructible.Axioms
public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Examples.CountablyClosedPart1
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.Layer017

/-!
# A model of 𝔱 = 𝔠 = 2^ℵ₂ = ℵ₃

Apply the filter principle to the Cohen order and the Mathias–Prikry order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Tall

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- A directed set on a Cohen order can be required to disagree with any ℵ₂ given reals. -/
theorem Meet.continuum (h : Meet N) : ContinuumGtAleph2In N := by
  intro hsmall
  have hW : aleph2In N ∈ N := aleph2In_mem
  have hw := omega_mem (M := N)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph2In N := omega_subset_alephNatIn 2 ZFSet.omega_zero
  have hz := empty_mem N
  have h₀ := trans hw (zfNat_mem_omega 0)
  have h₁ := trans hw (zfNat_mem_omega 1)
  let Q := cohenPoset N (aleph2In N) hW
  let D (a p : ZFSet.{u}) := ∃ n ∈ ZFSet.omega,
    (n ∈ a ∧ ZFSet.pair (ZFSet.pair ∅ n) (zfNat 0) ∈ p) ∨
    (n ∉ a ∧ ZFSet.pair (ZFSet.pair ∅ n) (zfNat 1) ∈ p)
  have hd : Definable2 N D := by zfdef
  obtain ⟨H, hH, hs, hdir, hmeet⟩ := h Q (cohenPoset_hasCCC hW)
    (hasInjectionIn_cohenPoset_card hW isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
    _ (powersetIn_mem hw) hsmall D hd fun a _ p hp ↦ by
      obtain ⟨hpm, hps, hpf, hpd⟩ := (mem_cohenPoset_P hW).mp hp
      obtain ⟨k, hk, -⟩ := exists_nat_notMem_pair_dom hpd ∅ ∅
      let n := zfNat.{u} k
      let v := ZFSet.pair ∅ n
      have hn : n ∈ ZFSet.omega := zfNat_mem_omega k
      have hu := pair_mem hz (trans hw hn)
      have add (b : ZFSet.{u}) (hb : b ∈ zfNat 2) : insert (ZFSet.pair v b) p ∈ Q.P := by
        have hbN := trans (trans hw (zfNat_mem_omega 2)) hb
        refine (mem_cohenPoset_P hW).mpr ⟨insert_mem (pair_mem hu hbN) hpm,
          fun z h ↦ ?_, isFunction_insert_pair hpf hk, ?_⟩
        · rcases ZFSet.mem_insert_iff.mp h with rfl | h
          · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h0, hn⟩, hb⟩
          exact hps h
        · rw [dom_insert_pair]
          exact isFiniteIn_insert hu (dom_mem hpm) hpd
      by_cases han : n ∈ a
      · have hq := add _ zfNat_zero_mem_two
        exact ⟨_, hq, ⟨n, hn, Or.inl ⟨han, ZFSet.mem_insert _ _⟩⟩,
          (cohenPoset_le_iff hW).mpr ⟨hq, hp, fun _ h ↦ ZFSet.mem_insert_of_mem _ h⟩⟩
      have hq := add _ zfNat_one_mem_two
      exact ⟨_, hq, ⟨n, hn, Or.inr ⟨han, ZFSet.mem_insert _ _⟩⟩,
        (cohenPoset_le_iff hW).mpr ⟨hq, hp, fun _ h ↦ ZFSet.mem_insert_of_mem _ h⟩⟩
  let X := ZFSet.sep (fun n ↦ ∃ p ∈ H, ZFSet.pair (ZFSet.pair ∅ n) (zfNat 1) ∈ p) ZFSet.omega
  have hX : X ∈ N := sep_mem_of_definable (by zfdef) hw
  obtain ⟨p, hp, n, hn, hh⟩ := hmeet X ((mem_powersetIn hw).mpr ⟨hX, ZFSet.sep_subset⟩)
  rcases hh with ⟨hnX, h₀⟩ | ⟨hnX, h₁⟩
  · obtain ⟨-, q, hq, h₁⟩ := ZFSet.mem_sep.mp hnX
    obtain ⟨r, hr, hrp, hrq⟩ := hdir p hp q hq
    exact zfNat_zero_ne_one (((mem_cohenPoset_P hW).mp (hs hr)).2.2.1.2 _ _ _
      (((cohenPoset_le_iff hW).mp hrp).2.2 h₀) (((cohenPoset_le_iff hW).mp hrq).2.2 h₁))
  exact hnX (ZFSet.mem_sep.mpr ⟨hn, p, hp, h₁⟩)

/-- For each pair `(a,n)`, require that the condition list `a` and its stem reach past `n`. -/
theorem MeetFor.pseudo {W : ZFSet.{u}} (h : MeetFor N W (IsSigmaCentredIn N))
    (hW : W ∈ N) (hc : IsCardinalIn N W) (hw2 : ZFSet.omega ⊆ W)
    {𝓕 : ZFSet.{u}} (hf : 𝓕 ∈ N) (hfi : HasInjectionIn N 𝓕 W) (hsf : HasSFIPIn N 𝓕) :
    ∃ X ∈ powersetIn N ZFSet.omega, IsInfiniteSubOmega X ∧ ∀ a ∈ 𝓕, AlmostSubset X a := by
  have hw := omega_mem (M := N)
  have hi := hasInjectionIn_of_subset hw hw2
  have hWW := prod_mem hW hW
  have hp := hasInjectionIn_card_prod_self hW hc hw2
  let Q := b2MathiasPrikryPoset N 𝓕 hf
  have hF := b2FinSubsetsIn_mem hf
  have hs := b2FinSubsetsIn_mem hw
  have hQ : HasInjectionIn N Q.P W :=
    hasInjectionIn_trans Q.P_mem hWW hW (hasInjectionIn_prod_map hs hF hW hW
      (b3_hasInjectionIn_finSubsetsIn hw hW hc hw2 hi)
      (b3_hasInjectionIn_finSubsetsIn hf hW hc hw2 hfi)) hp
  have hA := prod_mem hf hw
  have hAi := hasInjectionIn_trans hA hWW hW (hasInjectionIn_prod_map hf hw hW hW hfi hi) hp
  let D (i p : ZFSet.{u}) := ∃ a ∈ 𝓕, ∃ n ∈ ZFSet.omega, i = ZFSet.pair a n ∧
    ∃ s ∈ b2FinSubsetsIn N ZFSet.omega, ∃ F ∈ b2FinSubsetsIn N 𝓕,
      p = ZFSet.pair s F ∧ a ∈ F ∧ ∃ m ∈ s, n ∈ m
  have hd : Definable2 N D := by zfdef
  obtain ⟨H, hH, hHQ, hdir, hmeet⟩ := h Q (b2MathiasPrikryPoset_isSigmaCentred hf)
    hQ _ hA hAi D hd fun i hi p hp ↦ by
      obtain ⟨a, ha, n, hn, rfl⟩ := ZFSet.mem_prod.mp hi
      obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨hsN, hsw, hsf'⟩ := (mem_b2FinSubsetsIn hw).mp hs
      obtain ⟨hFN, hFf, hFfin⟩ := (mem_b2FinSubsetsIn hf).mp hF
      have hF' : insert a F ∈ b2FinSubsetsIn N 𝓕 := (mem_b2FinSubsetsIn hf).mpr
        ⟨insert_mem (trans hf ha) hFN, fun _ h ↦ (ZFSet.mem_insert_iff.mp h).elim (· ▸ ha)
          (fun h ↦ hFf h), isFiniteIn_insert (trans hf ha) hFN hFfin⟩
      obtain ⟨hF'N, hF'f, hF'fin⟩ := (mem_b2FinSubsetsIn hf).mp hF'
      obtain ⟨m, hm, hnm, hmf⟩ := hsf.2.2 _ hF'N hF'f (fun he ↦
        ZFSet.notMem_empty a (he ▸ ZFSet.mem_insert a F)) hF'fin n hn
      have hs' : insert m s ∈ b2FinSubsetsIn N ZFSet.omega := (mem_b2FinSubsetsIn hw).mpr
        ⟨insert_mem (trans hw hm) hsN, fun _ h ↦ (ZFSet.mem_insert_iff.mp h).elim (· ▸ hm)
          (fun h ↦ hsw h), isFiniteIn_insert (trans hw hm) hsN hsf'⟩
      refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hs', hF'⟩, ⟨a, ha, n, hn, rfl, _, hs', _, hF', rfl,
        ZFSet.mem_insert _ _, m, ZFSet.mem_insert _ _, hnm⟩,
        (b2MathiasPrikryPoset_le_iff hf _ _ _ _).mpr ⟨hs', hF', hs, hF,
          fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun _ h ↦ ZFSet.mem_insert_of_mem _ h, ?_⟩⟩
      intro b hb hbs x hx
      rcases ZFSet.mem_insert_iff.mp hb with rfl | hb
      · exact hmf x (ZFSet.mem_insert_of_mem _ hx)
      exact (hbs hb).elim
  let X := ZFSet.sep (fun n ↦ ∃ s ∈ b2FinSubsetsIn N ZFSet.omega, ∃ F ∈ b2FinSubsetsIn N 𝓕,
    ZFSet.pair s F ∈ H ∧ n ∈ s) ZFSet.omega
  have hX : X ∈ N := sep_mem_of_definable (by zfdef) hw
  refine ⟨X, (mem_powersetIn hw).mpr ⟨hX, ZFSet.sep_subset⟩,
    ⟨ZFSet.sep_subset, fun n hn ↦ ?_⟩, fun a ha ↦ ?_⟩
  · obtain ⟨a, ha⟩ := (ZFSet.eq_empty_or_nonempty 𝓕).resolve_left hsf.2.1
    obtain ⟨p, hp, a', -, n', -, he, s, hs, F, hF, rfl, -, m, hm, hnm⟩ :=
      hmeet _ (ZFSet.pair_mem_prod.mpr ⟨ha, hn⟩)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨m, ZFSet.mem_sep.mpr ⟨((mem_b2FinSubsetsIn hw).mp hs).2.1 hm,
      s, hs, F, hF, hp, hm⟩, hnm⟩
  · obtain ⟨p, hp, a', -, n', -, he, s, hs, F, -, rfl, haf, -⟩ :=
      hmeet _ (ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.omega_zero⟩)
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
    refine ⟨_, b2_sUnion_finSubset_omega_mem hs, fun n hn hsn ↦ ?_⟩
    obtain ⟨-, t, -, G, -, hq, hnt⟩ := ZFSet.mem_sep.mp hn
    obtain ⟨r, hr, hrp, hrq⟩ := hdir _ hp _ hq
    obtain ⟨u, -, B, -, rfl⟩ := ZFSet.mem_prod.mp (hHQ hr)
    have h₁ := (b2MathiasPrikryPoset_le_iff hf _ _ _ _).mp hrp
    have h₂ := (b2MathiasPrikryPoset_le_iff hf _ _ _ _).mp hrq
    exact h₁.2.2.2.2.2.2 n (h₂.2.2.2.2.1 hnt)
      (fun h ↦ ZFSet.mem_irrefl _ (ZFSet.mem_sUnion.mpr ⟨n, h, hsn⟩)) a haf

/-- A tower of length ω₁ would have a pseudointersection. -/
theorem MeetFor.not_tower (h : MeetFor N (aleph1In N) (IsSigmaCentredIn N)) :
    ¬ TowerNumberEqAleph1In N := by
  rintro ⟨T, hT, ht⟩
  have hW := aleph1In_mem (M := N)
  have hF := ran_mem hT
  have hit {α} (ha : α ∈ aleph1In N) : apply T α ∈ ran T :=
    mem_ran.mpr ⟨α, pair_apply_mem (isFunction_of_isFunc ht.2.1)
      ((dom_eq_of_isFunc ht.2.1).symm ▸ ha)⟩
  have hfi : HasInjectionIn N (ran T) (aleph1In N) := by
    refine hasInjectionIn_of_hasSurjectionIn hF hW ⟨T, hT, ⟨fun p hp ↦ ?_, ht.2.1.2⟩,
      fun X hX ↦ ?_⟩
    · obtain ⟨α, hα, X, -, rfl⟩ := ZFSet.mem_prod.mp (ht.2.1.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hp⟩⟩
    obtain ⟨α, hα⟩ := mem_ran.mp hX
    exact ⟨α, (ZFSet.pair_mem_prod.mp (ht.2.1.1 hα)).1, hα⟩
  have hs : HasSFIPIn N (ran T) := by
    refine ⟨fun X hX ↦ ?_, fun he ↦ ZFSet.notMem_empty _
      (he ▸ hit (omega_subset_aleph1In ZFSet.omega_zero)),
      fun F hFN hFs hFn ⟨n, f, hf, hfb⟩ k hk ↦ ?_⟩
    · obtain ⟨α, hα⟩ := mem_ran.mp hX
      exact (ZFSet.pair_mem_prod.mp (ht.2.1.1 hα)).2
    obtain ⟨α, hα, m, hm, hb⟩ := tower_fin_almostBound ht n F f hFN hFs hFn hf hfb
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨x, hx, hgt⟩ := (ht.2.2.1 α hα).2 (zfNat (max i j)) (zfNat_mem_omega _)
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp ((ht.2.2.1 α hα).1 hx)
    have hlt := zfNat_mem_iff.mp hgt
    exact ⟨zfNat l, zfNat_mem_omega l, zfNat_mem_iff.mpr (by omega),
      hb _ hx (zfNat_mem_iff.mpr (by omega))⟩
  obtain ⟨X, hX, hXi, hXa⟩ := h.pseudo hW isCardinalIn_aleph1In omega_subset_aleph1In hF hfi hs
  obtain ⟨α, ha, hn⟩ := ht.2.2.2.2 X hX hXi
  exact hn (hXa _ (hit ha))

assert_standard_axioms MeetFor.not_tower

/-- With the upper bound on the continuum this gives the tower number. -/
theorem Meet.tower (h : Meet N)
    (hp : HasInjectionIn N (powersetIn N (aleph2In N)) (aleph3In N)) :
    TowerNumberEqContinuumIn N := by
  apply pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
  intro κ hκ _ hlt 𝓕 hf hi hsf
  have h₂ := aleph2In_mem (M := N)
  have h₃ := aleph3In_mem (M := N)
  have hw := omega_mem (M := N)
  have hc := hasInjectionIn_trans (powersetIn_mem hw) (powersetIn_mem h₂) h₃
    (hasInjectionIn_powersetIn_of_hasInjectionIn hw h₂
      (hasInjectionIn_of_subset hw (omega_subset_alephNatIn 2))) hp
  have hsmall : HasInjectionIn N κ (aleph2In N) := by
    by_contra hn
    exact hlt (hasInjectionIn_trans (powersetIn_mem hw) h₃ hκ hc
      (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hκ h₂ hn))
  have hsc : MeetFor N (aleph2In N) (IsSigmaCentredIn N) :=
    fun Q hQ ↦ h Q (isSigmaCentredIn_implies_hasCCC Q hQ)
  exact hsc.pseudo h₂ isCardinalIn_aleph2In (omega_subset_alephNatIn 2) hf
    (hasInjectionIn_trans hf hκ h₂ hi hsmall) hsf

end Tall

/-- A countable transitive model with `𝔱 = 𝔠 = 2^ℵ₂ = ℵ₃`. -/
theorem exists_ctm_tower_aleph3 :
    ∃ M : CTM.{u}, TowerNumberEqContinuumIn M.carrier ∧ ContinuumGtAleph2In M.carrier ∧
      HasInjectionIn M.carrier (powersetIn M.carrier (aleph2In M.carrier))
        (aleph3In M.carrier) := by
  obtain ⟨M, -, hGCH, -⟩ := exists_ctm_constructible.{u}
  let I := Tall.frame M.carrier
  obtain ⟨raw, hr, hrf, hhit⟩ := Tall.listing hGCH
  obtain ⟨book, hb, hbf, h⟩ := Tall.exists_book I hr hrf
  let P := I.poset book hb hbf I.L (ZFSet.mem_insert _ _)
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  have hm := (h.rows hhit hG).meet
  have hp := Tall.power hGCH h.ccc Tall.conds_le hG
  exact ⟨M.extend P hG, hm.tower hp, hm.continuum, hp⟩

assert_standard_axioms exists_ctm_tower_aleph3

end TopologyByExample.Forcing
