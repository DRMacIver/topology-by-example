/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Limit

/-!
# Uniform extensions subject to a condition on the filter

The table T lists the traces on the first submodel that are
allowed. At a limit, take a run of the usual construction in which
each intermediate filter and the generated filter belong to T.
There are only countably many states available.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel CSIter PPointLimit TreePoset

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {θ θ₀ K X T n a b c g o p q x : ZFSet.{u}}

/-- Restrict the states to the allowed filters. -/
def statesWith (S : CSIterSpec M κ) (K n a T : ZFSet.{u}) : ZFSet.{u} :=
  states S K n a ∩ ZFSet.prod (ZFSet.prod K K) T

/-- A run through all tasks that produces an allowed filter. -/
def LimitRun (S : CSIterSpec M κ) (K n a T : ZFSet.{u}) : Prop :=
  ∀ b p g, GoodWith S K n a b p g T →
    ∃ F ∈ M.carrier, ∃ r v : ℕ → ZFSet.{u},
      (∀ z, z ∈ F ↔ ∃ i, z = ZFSet.pair (zfNat i) (r i)) ∧
      (∀ i, r i ∈ statesWith S K n a T) ∧ r 0 = ZFSet.pair (ZFSet.pair b p) g ∧
      (∀ i, NextState S n a (v i) (r i) (r (i + 1))) ∧
      (∀ w ∈ K, ∀ N, ∃ i > N, v i = w) ∧
      ∀ gl ∈ M.carrier, Generated S K a r gl → gl ∈ T

theorem stateWith_cases (hx : x ∈ statesWith S K n a T) :
    ∃ c p g, x = ZFSet.pair (ZFSet.pair c p) g :=
  state_cases (ZFSet.mem_inter.mp hx).1

namespace CtxWith

variable (h : CtxWith S o θ₀ θ K X n T)

include h

theorem mem_statesWith (ha : a ∈ insert κ κ) :
    ZFSet.pair (ZFSet.pair c p) g ∈ statesWith S K n a T ↔ GoodWith S K n a c p g T := by
  rw [statesWith, ZFSet.mem_inter, h.mem_states ha, ZFSet.pair_mem_prod,
    ZFSet.pair_mem_prod, GoodWith]
  exact ⟨fun ⟨hg, _, ht⟩ ↦ ⟨hg, ht⟩, fun ⟨hg, ht⟩ ↦ ⟨hg, ⟨hg.1, hg.2.2.1⟩, ht⟩⟩

theorem statesWith_mem (ha : a ∈ insert κ κ) (haK : a ∈ K) :
    statesWith S K n a T ∈ M.carrier := by
  have hm := h.base.model.elem.1
  obtain ⟨N, hN⟩ := h.tower.exists_model haK ha
  have hT := (h.params hN).model.trans (h.tower.sub _ _ hN h.allowed)
  exact inter_mem (states_mem hm h.tower.mem (csIter_mem_M S ha)) (prod_mem (prod_mem hm hm) hT)

theorem statesWith_count (ha : a ∈ insert κ κ) (haK : a ∈ K) :
    IsCountableIn M.carrier (statesWith S K n a T) := by
  have hm := h.base.model.elem.1
  have hc := h.base.model.elem.2.1
  obtain ⟨N, hN⟩ := h.tower.exists_model haK ha
  have hn := (h.params hN).model.elem
  refine isCountableIn_of_subset (h.statesWith_mem ha haK) (prod_mem (prod_mem hm hm) hn.1) ?_
    (isCountableIn_prod (prod_mem hm hm) hn.1 (isCountableIn_prod hm hm hc hc) hn.2.1)
  intro x hx
  obtain ⟨c, p, g, rfl⟩ := stateWith_cases hx
  obtain ⟨⟨hck, hca, hpk, _, _, _, hgt, _⟩, _⟩ := (h.mem_statesWith ha).mp hx
  have hcκ := ZFSet.mem_insert_of_mem κ (stage_subset S ha hca)
  have hsub := (csIter_isOrdinal S ha).subset_of_mem hca
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hck, hpk⟩,
    h.inTower_mono hck hcκ hsub hgt _ hN⟩

theorem step_limit (ha : a ∈ insert κ κ) (hr : LimitRun S K n a T) (hb : b ∈ K)
    (hba : b ∈ a) : StepWith S K n b a T := by
  intro g hg hgt hgT p hpK hp hpa hpg ⟨q, hq⟩
  obtain ⟨F, hF, r, v, hFm, hrA, hr0, hrR, hv, hgl⟩ := hr b p g
    ⟨⟨hb, hba, hpK, hp, hpa, hg, hgt, hpg, q, hq.1, hq⟩, hgT⟩
  obtain ⟨gl, hm, hgen, hres⟩ := h.finish_run ha hF hFm
    (fun i ↦ (ZFSet.mem_inter.mp (hrA i)).1) hr0 hrR hv
  exact ⟨gl, hm, hgl _ hm hgen, hres⟩

theorem step_self (ha : a ∈ K) (haκ : a ∈ insert κ κ) : StepWith S K n a a T := by
  intro g hg hgt hgT p _ hp hpa hpg _
  obtain ⟨N, hN⟩ := h.tower.exists_model ha haκ
  rw [restrict_self (spec_of hp).2.1 hpa] at hpg
  exact ⟨g, (h.params hN).model.trans (hgt N hN), hgT, hg, hpg, fun q hq hs ↦
    ⟨q, hq, hs.2.1, restrict_self (spec_of hq).2.1 hs.2.1, hs.2.2.1⟩⟩

/-- Use one or two auxiliary models for the successor stage. -/
theorem step_succ (hc : c ∈ κ) (hcK : c ∈ K) (hnn : NoNew (before S hc))
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hf : ExtendsFiltersKeeping S o θ₀ K hc R T)
    (hp : ∃ N J, ZFSet.pair c N ∈ n ∧ ZFSet.pair c J ∈ n ∧ R N J) :
    StepWith S K n c (insert c c) T := by
  obtain ⟨N, J, hN, hJ, hNJ⟩ := hp
  intro g hg hgt hgT p hpK hp hpa hpg ⟨q, hq⟩
  have hgen {N q} (hN : ZFSet.pair c N ∈ n) (hq : Suit S n c (insert c c) g q) :
      GenAt S c N q :=
    hq.2.2.2 c N hN (fun _ h ↦ h) (ZFSet.mem_insert _ _)
  have hs := h.tower.sub _ _ hN
  obtain ⟨g', h₁, h₂, h₃, h₄, h₅⟩ := hf hnn h.base (h.params hN) (h.params hJ) (hs h.K_mem)
    (h.tower.sub _ _ hJ h.K_mem) hNJ hcK (hs h.codes_mem)
    ((h.params hN).model.trans (hgt N hN)) hg hgT hp hpK hpa hpg
    ⟨q, hq.1, hq.2.1, hq.2.2.1, hgen hN hq, hgen hJ hq⟩
  exact ⟨g', h₁, h₂, h₃, h₄,
    fun q hqP hq ↦ h₅ q hqP hq.2.1 hq.2.2.1 (hgen hN hq) (hgen hJ hq)⟩

end CtxWith

end TopologyByExample.Forcing.NoNewReals
