/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Induct
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Two lower bounds for one extended filter

Choose the auxiliary tower to contain the given lower bounds. Chain
properness strengthens each one to be generic for all models in the
remaining interval of the tower. A single uniform extension then lets
us use both, obtaining two conditions that meet each dense set of the
first model through one and the same element.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoinChains

open TransitiveModel CSIter PPointLimit NoNewReals

variable {M : CTM.{u}} {κ : ZFSet.{u}} {A : CSIterSpec M κ}
  {o θ K b p g q q₁ q₂ : ZFSet.{u}}

private theorem prepare {θ' X n : ZFSet.{u}} (h : Ctx A o θ θ' K X n)
    (hb : b ∈ insert κ κ) (hbK : b ∈ K) (hq : q ∈ (full A).P)
    (hd : dom q ⊆ b) (hl : LB A q g)
    (hm : ∀ ξ N, ZFSet.pair ξ N ∈ n → q ∈ N) :
    ∃ t, (full A).Le t q ∧ Suit A n b κ g t := by
  have ht := h.tower.isChain hbK hb (ZFSet.mem_insert κ κ)
  have h0 : ∅ ∈ insert b b := ZFSet.mem_insert_iff.mpr
    ((ZFSet.isOrdinal_empty.subset_iff_eq_or_mem (csIter_isOrdinal A hb)).mp
      (ZFSet.empty_subset b))
  have hk := h.base.model
  have h0K := elemSubmodel_empty_mem hk.mem hk.regular hk.omega hk.elem.2.2 ⟨_, hbK⟩
  obtain ⟨-, -, -, -, -, -, hg⟩ := h.initial h0K κ
  obtain ⟨t, htq, -, htd, htg⟩ := h.iter.extends h.P_mem h.le_mem h.pow_mem h.top_mem hb h0 ht
    (fun N hN ↦ by
      obtain ⟨ξ, -, -, hξ⟩ := Tower.mem_seg.mp hN
      exact ⟨h.tower.sub _ _ hξ, h.K_sub hξ hbK, h.K_sub hξ h0K⟩)
    q (fun N hN ↦ by
      obtain ⟨ξ, -, -, hξ⟩ := Tower.mem_seg.mp hN
      have hqN := hm ξ N hξ
      have hs := dom_subset_model (ht.model N hN) hq hqN
      exact ⟨hq, hd, fun _ hx ↦ ZFSet.mem_union.mpr (.inr (hs hx)),
        fun v hv hvd ↦ ⟨v, .refl hv.mem_left, hvd, q, hqN, hq, hd, hv,
          fun _ h _ ↦ h, fun _ h _ _ ↦ h⟩⟩) hq hd fun N hN ↦ by
      obtain ⟨ξ, hξκ, -, hξ⟩ := Tower.mem_seg.mp hN
      rw [restrict_empty_right]
      exact hg ξ N hξ (ZFSet.empty_subset _) hξκ
  exact ⟨t, htq, htq.mem_left, htd, fun _ hx ↦ htq.trans (hl _ hx),
    fun ξ N hξ hsub hξκ ↦ htg N (Tower.mem_seg.mpr ⟨ξ, hξκ, hsub, hξ⟩)⟩

/-- Two lower bounds of an initial filter lift to two full conditions
meeting all the dense sets of the model through common witnesses. -/
theorem join (h : ChainIter A o)
    (hExt : ∀ θ K c (hc : c ∈ κ), ExtendsAt A o θ K hc)
    (hBase : Params A o θ K) (hκ : κ ∈ K) (hb : b ∈ insert κ κ) (hbK : b ∈ K)
    (hp : p ∈ (full A).P) (hpK : p ∈ K) (hg : g ∈ M.carrier)
    (hf : Filt A K b g) (hpg : restrict p b ∈ g)
    (h₁ : q₁ ∈ (full A).P) (hd₁ : dom q₁ ⊆ b) (hl₁ : LB A q₁ g)
    (h₂ : q₂ ∈ (full A).P) (hd₂ : dom q₂ ⊆ b) (hl₂ : LB A q₂ g) :
    ∃ r₁ r₂, (full A).Le r₁ p ∧ (full A).Le r₁ q₁ ∧
      (full A).Le r₂ p ∧ (full A).Le r₂ q₂ ∧
      ∀ D ∈ K, D ⊆ (full A).P → (full A).IsDense D →
        ∃ u ∈ D, u ∈ K ∧ (full A).Le r₁ u ∧ (full A).Le r₂ u := by
  obtain ⟨θ', X, n, hc⟩ := tower_with h hBase (hExt θ K)
    (pair_mem hg (pair_mem (spec_of h₁).1 (spec_of h₂).1))
  have hm (ξ N) (hξ : ZFSet.pair ξ N ∈ n) : g ∈ N ∧ q₁ ∈ N ∧ q₂ ∈ N := by
    have hN := hc.tower.model _ _ hξ
    obtain ⟨hg', hq⟩ := hN.unpair (hc.tower.sub _ _ hξ hc.allowed)
    exact ⟨hg', hN.unpair hq⟩
  obtain ⟨t₁, ht₁, hs₁⟩ := prepare hc.toCtx hb hbK h₁ hd₁ hl₁ fun ξ N hξ ↦ (hm ξ N hξ).2.1
  obtain ⟨t₂, ht₂, hs₂⟩ := prepare hc.toCtx hb hbK h₂ hd₂ hl₂ fun ξ N hξ ↦ (hm ξ N hξ).2.2
  have hF := h.fusion_of_steps fun c hc θ K ↦ hExt θ K c hc
  obtain ⟨G, -, hG, hpG, hu⟩ := hF.step κ (ZFSet.mem_insert κ κ) θ θ' K X n hc.toCtx hκ
    b hbK hb (stage_subset A hb) g hf (fun N hN ↦ (hm b N hN).1) p hpK hp
    (spec_of hp).2.2.1 hpg ⟨t₁, hs₁⟩
  obtain ⟨r₁, hr₁, -, he₁, hL₁⟩ := hu t₁ ht₁.mem_left hs₁
  obtain ⟨r₂, hr₂, -, he₂, hL₂⟩ := hu t₂ ht₂.mem_left hs₂
  refine ⟨r₁, r₂, hL₁ p hpG, (le_restrict hb hr₁).trans (he₁.symm ▸ ht₁), hL₂ p hpG,
    (le_restrict hb hr₂).trans (he₂.symm ▸ ht₂), ?_⟩
  intro D hD hs hd
  obtain ⟨u, hu, hg⟩ := hG.meets D hD
    (fun _ hx ↦ ⟨hs hx, (spec_of (hs hx)).2.2.1⟩) fun x hx _ ↦ hd x hx
  exact ⟨u, hu, (hG.sub _ hg).1, hL₁ _ hg, hL₂ _ hg⟩

assert_standard_axioms join

end TopologyByExample.Forcing.CoinChains
