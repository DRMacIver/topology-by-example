/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.Rows

/-!
# Choosing a witness below a prefix master condition

First put both posets, the conditions and a test name into one elementary
submodel. Properness supplies the first master condition. Strengthen it
to select a member of the named family hitting the generic submodel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LaverHitting

open TransitiveModel

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {N p r q τ σ δ β θ : ZFSet.{u}}

/-- Parameters in a common elementary submodel for the two stages. -/
structure Parameters (M : CTM.{u}) (P Q : ForcingPoset M.carrier)
    (β p δ θ N : ZFSet.{u}) : Prop where
  mem : θ ∈ M.carrier
  regular : IsRegularCardinalIn M.carrier θ
  large : aleph1In M.carrier ∈ θ
  elem : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ)
  prefixPower : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ
  power : powersetIn M.carrier Q.P ∈ heredCardLtIn M.carrier θ
  prefixSet : P.P ∈ N
  prefixOrder : P.le ∈ N
  fullSet : Q.P ∈ N
  fullOrder : Q.le ∈ N
  index : β ∈ N
  cond : p ∈ N
  restriction : restrict p β ∈ N
  name : δ ∈ N

/-- Place all parameters in a single countable elementary submodel. -/
theorem exists_parameters (M : CTM.{u}) (P Q : ForcingPoset M.carrier)
    (hb : β ∈ M.carrier) (hp : p ∈ Q.P) (hd : δ ∈ M.carrier) :
    ∃ θ N, Parameters M P Q β p δ θ N := by
  have hm := trans Q.P_mem hp
  have hx := TransitiveModel.pair_mem
    (TransitiveModel.pair_mem (TransitiveModel.pair_mem P.P_mem P.le_mem)
      (TransitiveModel.pair_mem Q.P_mem Q.le_mem))
    (TransitiveModel.pair_mem (TransitiveModel.pair_mem hb hm)
      (TransitiveModel.pair_mem (restrict_mem hm hb) hd))
  have hs := singleton_mem hx
  have hy := insert_mem (powersetIn_mem P.P_mem) (insert_mem (powersetIn_mem Q.P_mem) hs)
  obtain ⟨θ, ht, hr, hl, hh⟩ := exists_regular_uncountable_cardinal_with hy
  have tr := heredCardLtIn_isTransitive ht hr.1
  have hw := tr _ hh (ZFSet.mem_insert _ _)
  have hz := tr _ hh (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  obtain ⟨N, _, hn, he⟩ := exists_countable_elemSubmodel (heredCardLtIn_mem ht) hs
    (fun _ hi ↦ tr _ hh (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hi)))
    (isCountableIn_singleton hx)
  obtain ⟨a, b⟩ := elemSubmodel_pair_proj_mem ht hr he.2.2 (hn (ZFSet.mem_singleton.mpr rfl))
  obtain ⟨a₁, a₂⟩ := elemSubmodel_pair_proj_mem ht hr he.2.2 a
  obtain ⟨b₁, b₂⟩ := elemSubmodel_pair_proj_mem ht hr he.2.2 b
  obtain ⟨hP, hL⟩ := elemSubmodel_pair_proj_mem ht hr he.2.2 a₁
  obtain ⟨hQ, hR⟩ := elemSubmodel_pair_proj_mem ht hr he.2.2 a₂
  obtain ⟨hβ, hc⟩ := elemSubmodel_pair_proj_mem ht hr he.2.2 b₁
  obtain ⟨hf, hδ⟩ := elemSubmodel_pair_proj_mem ht hr he.2.2 b₂
  exact ⟨θ, N, ht, hr, hl, he, hw, hz, hP, hL, hQ, hR, hβ, hc, hf, hδ⟩

/-- Strengthen the restricted condition and choose a name meeting all tests
in the prefix submodel. -/
theorem Parameters.witness (h : Parameters M P Q β p δ θ N)
    (hP : IsProperIn M.carrier P) (hp : restrict p β ∈ P.P)
    (hs : σ ∈ M.carrier) (hn : IsName P.P σ)
    (hh : ∀ K, ∀ hK : IsGeneric P K, restrict p β ∈ K →
      OmegaHittingIn (M.extend P hK).carrier (val K σ)) :
    ∃ τ ∈ M.carrier, IsName P.P τ ∧ ∃ q, P.Le q (restrict p β) ∧
      IsNGenericIn M.carrier P N q ∧ HitAt M P N τ q ∧
      ∀ K, IsGeneric P K → q ∈ K → val K τ ∈ val K σ := by
  obtain ⟨r, hr, hrp, hg⟩ := hP θ h.mem h.regular h.large h.prefixPower N h.elem
    h.prefixSet h.prefixOrder _ hp h.restriction
  obtain ⟨G, hG, hrG⟩ := exists_generic M P hr
  obtain ⟨τ, ht, hnt, t, htG, hval, hit⟩ :=
    local_witness hG hs hn h.elem.1 h.elem.2.1 (hh _ hG (hG.upward hrG hp hrp))
  obtain ⟨q, hq, hqr, hqt⟩ := hG.directed hrG htG
  refine ⟨τ, ht, hnt, q, hqr.trans hrp, ⟨hG.subset hq, ?_⟩, ?_, ?_⟩
  · exact fun D hD hd he s hsq ↦ hg.2 D hD hd he s (hsq.trans hqr)
  · exact fun K hK hk ↦ hit K hK (hK.upward hk (hG.subset htG) hqt)
  exact fun K hK hk ↦ hval K hK (hK.upward hk (hG.subset htG) hqt)

/-- A master condition preserving the hitting property handles every row
of the named array in every generic extension containing it. -/
theorem Parameters.meets (h : Parameters M P Q β p δ θ N) (hd : IsName Q.P δ)
    (hg : IsNGenericIn M.carrier Q N r) (hit : HitAt M Q N τ r)
    {G : Set ZFSet.{u}} (hG : IsGeneric Q G) (hr : r ∈ G)
    (ha : Tests ZFSet.omega (val G δ)) :
    Meets ZFSet.omega (val G δ) (val G τ) := by
  have hw := h.regular.1.1.isTransitive.mem_trans omega_mem_aleph1In h.large
  have he := elemSubmodel_generic_extension M Q h.mem h.regular hw h.power h.elem
    h.fullSet h.fullOrder hg hG hr
  have ht := subset_genericExtension Q hG.one_mem h.mem
  have hreg := isRegularCardinalIn_of_mem_heredCardLtIn M Q h.mem h.regular hw
    (h.elem.2.2.1 h.fullSet) hG
  exact meets_of_elem (V := (M.extend Q hG).carrier) ht hreg hw he.2.2
    ((mem_genericSubmodel_iff Q hG.one_mem).mpr ⟨_, h.name, hd, rfl⟩) ha (hit G hG hr)

end TopologyByExample.Forcing.LaverHitting
