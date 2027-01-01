/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitChoice.Basic
import TopologyByExample.Forcing.HereditaryRows.FreeReduction

/-!
# Choosing the factors in a smaller model

Suppose the smaller model satisfies CH and the models have the same first
uncountable ordinal and the same countable subsets of sets of size at most ℵ₁.
Each of the four orders with parameters in the smaller model admits a presentation
there which is still a presentation of the required kind in the larger model.
For the free set order this uses thinness in the larger model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitChoice

open TransitiveModel Hechler

/-- The hypotheses for passing from the orbit extension to the full extension. -/
structure Extension (V V' : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel V'] : Prop where
  sub : V ⊆ V'
  one : aleph1In V' = aleph1In V
  small : ∀ X ∈ V, HasInjectionIn V X (aleph1In V) → ∀ Y ∈ V', Y ⊆ X →
    IsCountableIn V' Y → Y ∈ V ∧ IsCountableIn V Y
  ch : CHIn V

namespace Extension

variable {V V' : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel V']
  {X Y S R U : ZFSet.{u}} (h : Extension V V')

include h

/-- In particular the two models agree on power sets of countable sets. -/
theorem powerset (hx : X ∈ V) (hc : IsCountableIn V X) :
    powersetIn V' X = powersetIn V X := by
  have hi := hasInjectionIn_trans hx omega_mem aleph1In_mem hc
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  obtain ⟨f, hf, hf'⟩ := hc
  ext Y
  rw [mem_powersetIn (h.sub hx), mem_powersetIn hx]
  exact ⟨fun ⟨hy, hs⟩ ↦ ⟨(h.small X hx hi Y hy hs
    (isCountableIn_of_subset hy (h.sub hx) hs ⟨f, h.sub hf, hf'⟩)).1, hs⟩,
    fun ⟨hy, hs⟩ ↦ ⟨h.sub hy, hs⟩⟩

theorem funs (hx : X ∈ V) (hy : Y ∈ V) (hc : IsCountableIn V X) (hd : IsCountableIn V Y) :
    funsIn V' X Y = funsIn V X Y := by
  unfold funsIn
  rw [h.powerset (prod_mem hx hy) (isCountableIn_prod hx hy hc hd)]

theorem cantor : cantorRealsIn V' = cantorRealsIn V :=
  h.funs omega_mem (zfNat_mem 2) isCountableIn_omega
    (isCountableIn_of_mem_aleph1In (omega_subset_aleph1In (zfNat_mem_omega 2)))

theorem hechler (x : ZFSet.{u}) :
    ∃ R ∈ V, R ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧ Kind V' ∅ x R := by
  obtain ⟨R, hr, hs, e, he, hc⟩ := Hechler.exists_isCopy h.ch
  refine ⟨R, hr, hs, h.sub hr, h.one.symm ▸ hs, .inl ⟨rfl, e, h.sub he, ?_⟩⟩
  rw [h.one]
  have hf := h.funs natSeqs_mem omega_mem isCountableIn_finSeqs_omega isCountableIn_omega
  constructor <;> rw [hf]
  exacts [hc.total, hc.surj, hc.zero, hc.le_iff]

private theorem good (hg : Tower.Good V (ZFSet.prod (aleph1In V) ZFSet.omega) (aleph1In V) U) :
    Tower.Good V' (ZFSet.prod (aleph1In V) ZFSet.omega) (aleph1In V) U := by
  refine ⟨hg.nonempty, hg.infinite, hg.directed, fun X hx ↦ ?_, fun f hf hf' ↦ ?_⟩
  · have ht : X ∩ ZFSet.omega ∈ powersetIn V' ZFSet.omega :=
      (mem_powersetIn omega_mem).mpr ⟨inter_mem hx omega_mem, fun _ hz ↦ (ZFSet.mem_inter.mp hz).2⟩
    rw [h.powerset omega_mem isCountableIn_omega] at ht
    obtain ⟨D, hd, hd'⟩ := hg.decides _ ((mem_powersetIn omega_mem).mp ht).1
    exact ⟨D, hd, hd'.imp (fun t k hk ↦ (ZFSet.mem_inter.mp (t k hk)).1)
      fun t k hk hX ↦ t k hk (ZFSet.mem_inter.mpr ⟨hX, (hg.infinite D hd).1 hk⟩)⟩
  have hm : f ∈ funsIn V' ZFSet.omega ZFSet.omega :=
    (mem_funsIn omega_mem omega_mem).mpr ⟨hf, hf'⟩
  rw [h.funs omega_mem omega_mem isCountableIn_omega isCountableIn_omega] at hm
  exact hg.tame f ((mem_funsIn omega_mem omega_mem).mp hm).1 hf'

theorem prikry (x : ZFSet.{u}) :
    ∃ R ∈ V, R ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧ Kind V' (zfNat 1) x R := by
  have hn : Tower.Narrow V (ZFSet.prod (aleph1In V) ZFSet.omega) (aleph1In V) :=
    fun _ _ ho ↦ ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun _ hη _ ↦
      ho.mono fun _ hj hj' ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hη, hj⟩, hj'⟩⟩
  obtain ⟨U, hu, hg⟩ := Tower.exists_good h.ch (prod_mem aleph1In_mem omega_mem) hn
  obtain ⟨R, hr, hs, e, he, hc⟩ := Tower.exists_isCopy h.ch (Tower.dual_mem hu)
    ZFSet.sep_subset (Tower.empty_dual hg.nonempty)
  refine ⟨R, hr, hs, h.sub hr, h.one.symm ▸ hs,
    .inr (.inl ⟨rfl, U, h.sub hu, ?_, e, h.sub he, ?_⟩)⟩
  · rw [h.one]
    exact h.good hg
  unfold Tower.dual
  rw [h.one, h.powerset (prod_mem natSeqs_mem omega_mem)
    (isCountableIn_prod natSeqs_mem omega_mem isCountableIn_finSeqs_omega isCountableIn_omega)]
  exact hc

theorem separation (hy : Y ∈ V) (hs : Y ⊆ cantorRealsIn V') :
    ∃ R ∈ V, R ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧ Kind V' (zfNat 2) Y R := by
  obtain ⟨R, hr, hr', e, he, hc⟩ := FreeQSet.exists_copy h.ch hy (h.cantor ▸ hs)
  refine ⟨R, hr, hr', h.sub hr, h.one.symm ▸ hr',
    .inr (.inr (.inl ⟨rfl, h.sub hy, hs, e, h.sub he, ?_⟩))⟩
  have ha : sepA V' = sepA V := finSubsetsIn_eq_of_subset h.sub (prod_mem omega_mem rndBinSeqs_mem)
  have hb : sepB V' Y = sepB V Y := finSubsetsIn_eq_of_subset h.sub (prod_mem omega_mem hy)
  have hp : sepP V' Y = sepP V Y := by unfold sepP; rw [ha, hb]
  refine ⟨?_, hc.top, ?_, ?_⟩
  · rw [hp, h.one]
    exact hc.func
  · rw [hp, h.one]
    exact hc.onto
  rw [ha, hb, h.one]
  exact hc.le

open FreePoset

/-- Thinness bounds the size of each possible member of a promise. -/
theorem boundedSets_eq (ht : Thin V' S) : boundedSets V' S = boundedSets V S := by
  ext A
  constructor
  · intro ha
    obtain ⟨hm, hs, hb⟩ := mem_boundedSets.mp ha
    have hc := ht.bounded A hm hs (ZFSet.mem_sep.mp ha).2
    rw [h.one] at hs hb
    exact mem_boundedSets.mpr
      ⟨(h.small _ aleph1In_mem (hasInjectionIn_refl aleph1In_mem) A hm hs hc).1, hs,
        fun c hC ↦ hb c (h.sub hC)⟩
  intro ha
  obtain ⟨hm, hs, hb⟩ := mem_boundedSets.mp ha
  rw [mem_boundedSets, h.one]
  refine ⟨h.sub hm, hs, fun c hc hsub hf ↦ hb c ?_ hsub hf⟩
  exact (mem_finSubsetsIn hm).mp (finSubset_mem_ground hm hc hsub
    (isFiniteIn_of_finite hc hf)) |>.1

theorem free (hs : S ∈ V) (ht : Thin V' S) :
    ∃ R ∈ V, R ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧ Kind V' (zfNat 3) S R := by
  obtain ⟨R, hr, hr', e, he, hc⟩ := (ht.anti h.sub h.one hs).exists_isCopy h.ch
  refine ⟨R, hr, hr', h.sub hr, h.one.symm ▸ hr',
    .inr (.inr (.inr ⟨rfl, ht, e, h.sub he, ?_⟩))⟩
  unfold freeParts promises
  rw [h.one, h.boundedSets_eq ht, finSubsetsIn_eq_of_subset h.sub aleph1In_mem,
    finSubsetsIn_eq_of_subset h.sub (boundedSets_mem hs)]
  exact hc

end Extension

end TopologyByExample.Forcing.OrbitChoice
