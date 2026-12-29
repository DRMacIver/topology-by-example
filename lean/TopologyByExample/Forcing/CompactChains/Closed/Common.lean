/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Closed.Names

/-!
# Common names for chains meeting dense sets

Comparison in the order and density of a set are bounded formulas
in names from the base model. Thus both the chain property and the
meeting of dense sets transfer across realisations of the same filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals.Closed

open TransitiveModel PPointLimit PointProduct.Single

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- It suffices to bound chains meeting the dense sets of the lifted model. -/
theorem commonOfBounds {Q : ∀ G (hG : IsGeneric P G), ForcingPoset (M.extend P hG).carrier}
    {B : ZFSet.{u} → Prop}
    (h1 : ∀ G (hG : IsGeneric P G), aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (hq : ∀ {C θ K}, B K → Base P C θ K → ∀ G (hG : IsGeneric P G), GenFor P K G →
      (Q G hG).P ∈ genericSubmodel P K G → (Q G hG).le ∈ genericSubmodel P K G →
        BoundsAt (Q G hG) (genericSubmodel P K G))
    (R : ZFSet.{u} → ZFSet.{u} → Prop) : CommonNamesWith P Q R B := by
  intro C L θ β K N J g G₀ p hB hn hCn hCv hL hLv hK hN _ hKN _ _ _ hg h₀ _ hp hpQ
  have hK₀ := lift_model hK h₀.generic h₀.first (h1 G₀ h₀.generic)
  obtain ⟨E, hE, he⟩ := represents hN hKN h₀.generic
  have hL₀ : (Q G₀ h₀.generic).le ∈ genericSubmodel P K G₀ := by
    rw [← hLv, ← he L hL]
    exact hE.sub L hL
  obtain ⟨W, hW, hw, hpW, hqW, hmeet, ht⟩ := representatives hK₀ hL₀ hE he hp hpQ
  have hs : W ⊆ K := fun _ hx ↦ (mem_names.mp (hw hx)).1
  have hW' := old_subset hn h₀.generic hK.model.elem.1 hK.model.elem.2.1 hW hs
  have hc := isCountableIn_of_subset hW' hK.model.elem.1 hs hK.model.elem.2.1
  refine ⟨W, hW', hw, hpW, hqW, hmeet, fun G hG _ ↦ ?_⟩
  have hsub : M.carrier ⊆ (M.extend P hG.generic).carrier :=
    subset_genericExtension P hG.generic.one_mem
  obtain ⟨E', hE', he'⟩ := represents hN hKN hG.generic
  have hC : C ∈ names P K := mem_names.mpr ⟨hK.name_mem, hCn⟩
  have hm (x) (hx : x ∈ names P K) : val G x ∈ genericSubmodel P K G := by
    rw [← he' x hx]
    exact hE'.sub x hx
  have hq' := hq hB hK G hG.generic hG.first (hCv G hG.generic ▸ hm C hC)
    (hLv G hG.generic ▸ hm L hL)
  have h (x) (hx : x ∈ W) (y) (hy : y ∈ W) :
      (Q G₀ h₀.generic).Le (val G₀ x) (val G₀ y) ↔ (Q G hG.generic).Le (val G x) (val G y) := by
    unfold ForcingPoset.Le
    rw [← hLv, ← hLv]
    exact hK.transfer h₀.generic hG.generic (h₀.agree hG hg) (PureDelta0.pair_mem 0 1 2)
      [x, y, L] (by simp [hw hx, hw hy, hL])
  refine boundBy hE' he' (hsub hW') hw (hc.in_larger_model hsub)
    (fun x hx y hy ↦ (ht x hx y hy).imp (h x hx y hy).mp (h y hy x hx).mp)
    fun U hU hn hs ht hv ↦ hq' U hU hn hs ht fun D hD hd hden ↦ ?_
  obtain ⟨d, hdK, heD⟩ := hE'.onto D hD
  obtain rfl : D = val G d := heD.symm.trans (he' d hdK)
  have hit : val G₀ d ⊆ (Q G₀ h₀.generic).P ∧ (Q G₀ h₀.generic).IsDense (val G₀ d) ↔
      val G d ⊆ (Q G hG.generic).P ∧ (Q G hG.generic).IsDense (val G d) := by
    unfold ForcingPoset.IsDense ForcingPoset.Le
    rw [← hCv, ← hCv, ← hLv, ← hLv]
    exact hK.transfer h₀.generic hG.generic (h₀.agree hG hg)
      ((PureDelta0.subset 0 1).and (.ball 1 (.bex 1 (PureDelta0.pair_mem 0 1 4))))
      [d, C, L] (by simp [hdK, hC, hL])
  obtain ⟨hsd, hdd⟩ := hit.mpr ⟨hd, hden⟩
  obtain ⟨x, hx, hxd⟩ := hmeet _ (he d hdK ▸ hE.sub d hdK) hsd hdd
  exact ⟨_, hv x hx, (hK.transfer h₀.generic hG.generic (h₀.agree hG hg)
    (PureDelta0.mem 0 1) [x, d] (by simp [hw hx, hdK])).mp hxd⟩

theorem common {Q : ∀ G (hG : IsGeneric P G), ForcingPoset (M.extend P hG).carrier}
    (h1 : ∀ G (hG : IsGeneric P G), aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (hq : ∀ G (hG : IsGeneric P G), IsCountablyClosedIn (M.extend P hG).carrier (Q G hG))
    (R : ZFSet.{u} → ZFSet.{u} → Prop) : CommonNamesWith P Q R :=
  commonOfBounds (B := fun _ ↦ True) h1
    (fun _ _ G hG _ _ _ ↦ boundsAt_of_closed (hq G hG)) R

end TopologyByExample.Forcing.NoNewReals.Closed
