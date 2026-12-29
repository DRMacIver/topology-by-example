/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FlipPoints.Tail
public import TopologyByExample.Forcing.FlipPoints.Predictor

/-!
# Failure of prediction after uniform extension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FlipPoints

open TransitiveModel PPointLimit NoNewReals

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {b o θ K p q r E Q A δ : ZFSet.{u}} {hb : b ∈ insert κ κ}
  {G H J₁ J₂ : Set ZFSet.{u}}

local notation "𝒫" => csIterPoset M S hb

open CoherentNormality TreePoset

local notation "W" => aleph1In M.carrier

/-- It suffices to have the two outcomes at some bounded stage:
uniform extension then rules out a correct prediction in the last model. -/
theorem unpredictable (h : ChainIter S o)
    (he : ∀ θ K c (hc : c ∈ κ), ExtendsAt S o θ K hc)
    (hG : IsGeneric (full S) G) (hn : Names 𝒫 E Q A) (ha : val G A ⊆ W)
    (choose : ∀ p ∈ G, ∀ l : List ZFSet.{u}, (∀ x ∈ l, x ∈ M.carrier) →
      ∃ θ K J₁ J₂, Model M.carrier θ K ∧ (∀ x ∈ l, x ∈ K) ∧
        Together 𝒫 K J₁ J₂ ∧ restrict p b ∈ J₁ ∧ restrict p b ∈ J₂ ∧
        Opposite E Q A (Model.height M.carrier K) J₁ J₂) :
    HasUnpredictableSet (M.extend _ hG).carrier W ZFSet.omega (val G E) (val G Q) := by
  have hs : (𝒫).P ⊆ (full S).P := fun _ h ↦ ((mem_stage hb).mp h).1
  have hn' : Names (full S) E Q A :=
    ⟨hn.em, isName_of_subset hs hn.en, hn.qm, isName_of_subset hs hn.qn, hn.am,
      isName_of_subset hs hn.an⟩
  refine ⟨val G A, ⟨_, hn.am, hn'.an, rfl⟩, ha, ?_⟩
  rintro _ ⟨ρ, hρ, hrn, rfl⟩ hr _ ⟨η, hη, hhn, rfl⟩ hh
  by_contra hx
  have hf := h.fusion_of_steps fun c hc θ K ↦ he θ K c hc
  have hm : HasMasters (full S) := hasMasters_of_step hf (ZFSet.mem_insert κ κ)
    fun θ₀ θ K X n hC haK h0 ↦ hf.step κ (ZFSet.mem_insert κ κ) θ₀ θ K X n hC haK ∅ h0
      (empty_stage S) (ZFSet.empty_subset _)
  obtain ⟨p, hp, hp'⟩ := prediction hm hG hn' hρ hrn hη hhn ⟨hr, hh, hx⟩
  obtain ⟨l, hl, read⟩ := CoinChains.exists_read (full S) hρ hrn hη hhn
  have hpM := trans (full S).P_mem (hG.subset hp)
  have hpow := powersetIn_mem (M := M.carrier) (full S).P_mem
  obtain ⟨θ, K, J₁, J₂, hK, hk, ht, h₁, h₂, hop⟩ := choose p hp
    ((full S).P :: (full S).le :: powersetIn M.carrier (full S).P :: o ::
      binPairs M.carrier :: κ :: b :: p :: l) (by
        simp only [List.mem_cons, forall_eq_or_imp]
        exact ⟨(full S).P_mem, (full S).le_mem, hpow, h.top.mem, binPairs_mem, S.κ_mem,
          csIter_mem_M S hb, hpM, hl⟩)
  simp only [List.mem_cons, forall_eq_or_imp] at hk
  obtain ⟨hP, hL, hv, ho, hB, hκ, hbK, hpK, hlK⟩ := hk
  have hbase : Params S o θ K := ⟨hK, hP, hL, hK.hered hv, ho, hB⟩
  obtain ⟨G₁, G₂, hg, ha₁, ha₂, hh'⟩ :=
    extend h he hbase hκ hbK hn (hG.subset hp) hpK ht h₁ h₂ hop
  obtain ⟨hr₁, hh₁, hc₁⟩ := hp' G₁ hg.left ha₁
  obtain ⟨hr₂, hh₂, hc₂⟩ := hp' G₂ hg.right ha₂
  have hf' := read hK hlK hg.left hg.right hg.meets hr₁ hh₁ hr₂ hh₂
  exact (hf'.fails hK.height_mem hh'.left hh'.right hh'.yes hh'.no hh'.tests).elim hc₁ hc₂

end TopologyByExample.Forcing.FlipPoints
