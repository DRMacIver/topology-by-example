/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Proper
public import TopologyByExample.Forcing.PointChains.Chains
public import TopologyByExample.Forcing.NoNewReals.TreeChain

/-!
# Moving along a chain of models for the order on points

A condition in the union of the chain must already be totally generic
for each member omitting it. Given a task, a height and a neighbourhood,
move to a model containing them except possibly the neighbourhood.
Reach all the earlier models, solve the task and raise the height,
adding points only in that neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Chains

open PointProduct.Single (Total masters union_countable)
open FarRelationRows TransitiveModel TreePoset PPointLimit NoNewReals

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k I θ T K W p q r z : ZFSet.{u}}

/-- Every member of the chain omitting `p` has already been reached. -/
def Ready (P L T p : ZFSet.{u}) : Prop :=
  p ∈ P ∧ p ∈ ZFSet.sUnion T ∧ ∀ K ∈ T, p ∈ K ∨ Total P L K p

/-- Handle a member of the chain, or a dense set in the union. -/
def Done (P L T z q : ZFSet.{u}) : Prop :=
  (z ∈ T → Total P L z q) ∧
    ((∀ d ∈ z, d ∈ P) → (∀ x ∈ P, ∃ d ∈ z, ZFSet.pair d x ∈ L) →
      ∃ d ∈ z, d ∈ ZFSet.sUnion T ∧ ZFSet.pair q d ∈ L)

theorem together (hT : IsChain V θ T) (hp : p ∈ ZFSet.sUnion T)
    (hz : z ∈ ZFSet.sUnion T) : ∃ K ∈ T, p ∈ K ∧ z ∈ K := by
  obtain ⟨L, hL, hp⟩ := ZFSet.mem_sUnion.mp hp
  obtain ⟨M, hM, hz⟩ := ZFSet.mem_sUnion.mp hz
  rcases hT.total L hL M hM with h | rfl | h
  exacts [⟨M, hM, hT.subset hL hM h hp, hz⟩, ⟨L, hL, hp, hz⟩,
    ⟨L, hL, hp, hT.subset hM hL h hz⟩]

theorem add_trans
    (h₁ : Adds k r p W) (h₂ : Adds k q r W) : Adds k q p W := by
  intro ξ hξ hn
  by_cases h : ξ ∈ sup r
  exacts [h₁ ξ h hn, h₂ ξ hξ h]

variable (S : PointSetting V R k I)

/-- At a given model, master the preceding models still to be reached. -/
def Cross (S : PointSetting V R k I)
    (T : ZFSet.{u}) : Prop :=
  ∀ K ∈ T, ∀ p ∈ S.poset.P, p ∈ K → ∀ W ∈ realsIn V, Good V R k I (Model.height V K) W →
    ∃ q ∈ K, S.poset.Le q p ∧ Adds k q p W ∧
      ∀ L ∈ T, L ∈ K → p ∈ L → Total S.poset.P S.poset.le L q

/-- Solving each task can be done with any height and neighbourhood. -/
def Advances (S : PointSetting V R k I) (T : ZFSet.{u}) : Prop :=
  ∀ p, Ready S.poset.P S.poset.le T p → ∀ z ∈ ZFSet.sUnion T,
    ∀ α ∈ Model.height V (ZFSet.sUnion T), ∀ W ∈ realsIn V,
      Good V R k I (Model.height V (ZFSet.sUnion T)) W →
        ∃ q, Ready S.poset.P S.poset.le T q ∧ Done S.poset.P S.poset.le T z q ∧
          S.poset.Le q p ∧ Adds k q p W ∧ α ⊆ ht q

include S

/-- In each model, the ordinal of a condition can be raised without
adding any points. -/
theorem raise_in_model (hK : Model V θ K) (hp : p ∈ S.poset.P) (hpK : p ∈ K)
    {α : ZFSet.{u}} (hα : α ∈ Model.height V K) :
    ∃ r ∈ K, S.poset.Le r p ∧ sup r = sup p ∧ α ⊆ ht r := by
  obtain ⟨-, hpar, hs, hh, hf⟩ := PointSetting.pars_mem_model hK hp hpK
  have hβ := union_mem_of_isOrdinal (isOrdinal_aleph1In.mem hK.height_mem) hα
    (ZFSet.mem_inter.mpr ⟨hh, (mem_conds hp).2.1⟩)
  obtain ⟨hbK, hb⟩ := ZFSet.mem_inter.mp hβ
  obtain ⟨hr, hrp⟩ := S.raise hp hb fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  exact ⟨_, hK.pair (hK.pair hs (hK.pair hbK hf)) hpar, S.le_iff.mpr ⟨hr, hp, hrp⟩,
    sup_mk, by simp only [ht, fst_pair, snd_pair]; exact fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩

theorem advances (hT : IsChain V θ T) (hCH : CHIn V)
    (hL : ∀ K ∈ T, S.poset.le ∈ K) (hc : Cross S T) : Advances S T := by
  intro p hp z hz α hα W hW hg
  obtain ⟨K, hK, hpK, hzK⟩ := together hT hp.2.1 hz
  obtain ⟨hαU, hα1⟩ := ZFSet.mem_inter.mp hα
  obtain ⟨L, hLt, hαL⟩ := ZFSet.mem_sUnion.mp hαU
  obtain ⟨N, hN, hpN, hzN, hαN⟩ : ∃ N ∈ T, p ∈ N ∧ z ∈ N ∧ α ∈ N := by
    rcases hT.total K hK L hLt with h | rfl | h
    exacts [⟨L, hLt, hT.subset hK hLt h hpK, hT.subset hK hLt h hzK, hαL⟩,
      ⟨K, hK, hpK, hzK, hαL⟩, ⟨K, hK, hpK, hzK, hT.subset hLt hK h hαL⟩]
  have hm := hT.model N hN
  have h0 : ∅ ∈ Model.height V N := ZFSet.mem_inter.mpr
    ⟨elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨p, hpN⟩,
      omega_subset_aleph1In ZFSet.omega_zero⟩
  have hgn : Good V R k I (Model.height V N) W := by
    obtain ⟨Y, hY, hWY, h⟩ := hg
    exact ⟨Y, hY, hWY, fun β hβ ↦ h β (ZFSet.mem_inter.mpr
      ⟨ZFSet.mem_sUnion.mpr ⟨N, hN, (ZFSet.mem_inter.mp hβ).1⟩, (ZFSet.mem_inter.mp hβ).2⟩)⟩
  obtain ⟨a, haN, ha, haW, hprior⟩ := hc N hN p hp.1 hpN W hW hgn
  let dense := (∀ d ∈ z, d ∈ S.poset.P) ∧ (∀ x ∈ S.poset.P, ∃ d ∈ z, ZFSet.pair d x ∈ S.poset.le)
  obtain ⟨d, hdN, hd, hdW, hdz⟩ : ∃ d ∈ N, S.poset.Le d a ∧ Adds k d a W ∧ (dense → d ∈ z) := by
    by_cases h : dense
    · obtain ⟨d, hdz, hdN, hda, hdW⟩ := S.exists_dense_step hCH hm (hL N hN) ha.mem_left haN
        hzN (fun _ h' ↦ h.1 _ h') (fun q hq ↦ by
          obtain ⟨d, hdz, h⟩ := h.2 q hq
          exact ⟨d, hdz, (S.le_iff.mp h).2.2⟩) h0 hW hgn
      exact ⟨d, hdN, S.le_iff.mpr ⟨h.1 d hdz, ha.mem_left, hda⟩, hdW, fun _ ↦ hdz⟩
    · exact ⟨a, haN, .refl ha.mem_left, fun _ h h' ↦ (h' h).elim, fun h' ↦ (h h').elim⟩
  obtain ⟨q, hqN, hqd, hsq, hαq⟩ := raise_in_model S hm hd.mem_left hdN
    (ZFSet.mem_inter.mpr ⟨hαN, hα1⟩)
  have hqp := hqd.trans (hd.trans ha)
  have hbefore (M) (hM : M ∈ T) (hMN : M ∈ N) : Total S.poset.P S.poset.le M q := by
    rcases hp.2.2 M hM with h | h
    exacts [(hprior M hM hMN h).mono (hqd.trans hd), h.mono hqp]
  refine ⟨q, ⟨hqd.mem_left, ZFSet.mem_sUnion.mpr ⟨N, hN, hqN⟩, fun M hM ↦ ?_⟩,
    ⟨fun h ↦ hbefore z h hzN, fun hs h ↦ ⟨d, hdz ⟨hs, h⟩, ZFSet.mem_sUnion.mpr
      ⟨N, hN, hdN⟩, hqd⟩⟩, hqp, ?_, hαq⟩
  · rcases hT.total M hM N hN with h | rfl | h
    exacts [.inr (hbefore M hM h), .inl hqN, .inl (hT.subset hN hM h hqN)]
  · unfold Adds
    rw [hsq]
    exact add_trans haW hdW

end TopologyByExample.Forcing.CompactPoints.Chains
