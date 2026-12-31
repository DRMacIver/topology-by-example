/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FlipPoints.Stage
public import TopologyByExample.Forcing.FlipPoints.Hull
public import TopologyByExample.Forcing.FlipPoints.Hits
public import TopologyByExample.Forcing.CoherentNormality.Internal

/-!
# Choosing opposite values at a stationary height

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FlipPoints

open TransitiveModel PPointLimit NoNewReals

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {c b p K θ δ Y R : ZFSet.{u}} {hc : c ∈ κ} {hb : insert c c ∈ insert κ κ}
  {G H J J₁ J₂ : Set ZFSet.{u}}

open RandomGuess (IsLast join)
open LaverHitting.Successor (steps)

variable {E Q A : ZFSet.{u}}

local notation "𝒫" => csIterPoset M S hb
local notation "W" => aleph1In M.carrier

/-- Two readings of three names. At the height in question the
stationary set and the tests agree and the two guesses must differ. -/
structure Opposite (E Q A δ : ZFSet.{u}) (J₁ J₂ : Set ZFSet.{u}) : Prop where
  left : δ ∈ val J₁ E
  right : δ ∈ val J₂ E
  yes : δ ∈ val J₁ A
  no : δ ∉ val J₂ A
  tests : ∀ m ∈ ZFSet.omega, ∀ a ∈ δ, ∀ i ∈ δ,
    CoherentNormality.Rel₄ (val J₁ Q) δ m a i ↔ CoherentNormality.Rel₄ (val J₂ Q) δ m a i

/-- Every successor presents its last-coordinate values by a prefix name. -/
theorem exists_last (S : CSIterSpec M κ) (hc : c ∈ κ) (hb : insert c c ∈ insert κ κ) :
    ∃ Y ∈ M.carrier, IsLast S hc hb Y := by
  have hcM := TransitiveModel.trans S.κ_mem hc
  let P := csIterPoset M S hb
  obtain ⟨θ, N, hN, hl⟩ := TreePoset.exists_model_list (V := M.carrier)
    [c, (steps S hc).P, P.P, (before S hc).one] (by
      simp [hcM, (steps S hc).P_mem, P.P_mem, (before S hc).one_mem])
  obtain ⟨Y, hy, h⟩ := RandomGuess.exists_last (S := S) (hγ := hc) (hs := hb) hN
    (hl _ (by simp)) (hl _ (by simp)) (hl P.P (by simp)) (hl _ (by simp))
  exact ⟨Y, hN.trans hy, h⟩

variable (hG : IsGeneric (before S hc) G)

/-- Pick the elementary models after seeing the stationary set and
force opposite bits with two generics agreeing on all small parameters. -/
theorem choose (hY : IsLast S hc hb Y) (hy : Y ∈ M.carrier)
    (hn : NoNew (before S hc)) (hw : aleph1In (M.extend _ hG).carrier = W)
    (he : IsName (before S hc).P E) (hq : IsName (before S hc).P Q)
    (hr : IsName (before S hc).P R)
    (hs : IsStationaryIn (M.extend _ hG).carrier (val G E))
    (ht : CoinChains.Bits (current hG) (val G R))
    (ha : ∀ J, IsGeneric 𝒫 J →
      val J A ⊆ W ∧ ∀ δ ∈ W, δ ∈ val J A ↔ Hit (val J Y) (val J R) J δ)
    (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ M.carrier)
    (hp : p ∈ (𝒫).P) (hpG : restrict p c ∈ G) :
    ∃ θ K J₁ J₂, Model M.carrier θ K ∧ (∀ x ∈ l, x ∈ K) ∧
      Together 𝒫 K J₁ J₂ ∧ p ∈ J₁ ∧ p ∈ J₂ ∧ Opposite E Q A (Model.height M.carrier K) J₁ J₂ := by
  let B := current hG
  have hv : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hym : val G Y ∈ (M.extend _ hG).carrier := ⟨Y, hy, hY.name, rfl⟩
  obtain ⟨θ, K, θ', N, hK, hN, hk, h, hKN, hu, hd, hδ⟩ := hull hG hn hw hs
    (p :: l) (by
      intro x hx
      rcases List.mem_cons.mp hx with rfl | hx
      exacts [trans (𝒫).P_mem hp, hl _ hx])
    [(𝒫).P, (𝒫).le, B.P, B.le, val G Y, val G R] (by
      simp [hv (𝒫).P_mem, hv (𝒫).le_mem, B.P_mem, B.le_mem, hym, ht.mem])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at h
  obtain ⟨hP, hL, hB, hLB, hY', hR⟩ := h
  obtain ⟨H₁, H₂, -, -, ht', hp₁, hp₂, ha₁, ha₂⟩ := split hG hY hy hK hN hKN hu
    hP hL hB hLB hY' hR ht hp (hk p (by simp)) hpG hd
  have hj {τ} (hτ : IsName (before S hc).P τ) (H : Set ZFSet.{u}) :=
    val_join (hb := hb) hG hτ H
  refine ⟨θ, K, _, _, hK, fun x hx ↦ hk x (List.mem_cons_of_mem _ hx), ht', hp₁, hp₂,
    ?_, ?_, ?_, ?_, ?_⟩
  · rwa [hj he]
  · rwa [hj he]
  · rwa [(ha _ ht'.left).2 _ hK.height_mem, hj hY.name, hj hr]
  · rwa [(ha _ ht'.right).2 _ hK.height_mem, hj hY.name, hj hr]
  · intro m _ a _ i _
    rw [hj hq, hj hq]

end TopologyByExample.Forcing.FlipPoints
