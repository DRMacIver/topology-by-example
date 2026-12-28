/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Closed.Names

/-!
# Common names for countably closed stages

Comparison in the order is recorded by a name in the base model. This
transfers the chain property of the chosen names across all realisations
of the same filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals.Closed

open TransitiveModel PPointLimit PointProduct.Single

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

theorem common {Q : ∀ G (hG : IsGeneric P G), ForcingPoset (M.extend P hG).carrier}
    (h1 : ∀ G (hG : IsGeneric P G), aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (hq : ∀ G (hG : IsGeneric P G), IsCountablyClosedIn (M.extend P hG).carrier (Q G hG))
    (R : ZFSet.{u} → ZFSet.{u} → Prop) : CommonNamesWith P Q R := by
  intro C L θ β K N J g G₀ p _ hn _ _ hL hLv hK hN _ hKN _ _ _ hg h₀ _ hp hpQ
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
  refine bound (hq G hG.generic) hE' he' (hsub hW') hw (hc.in_larger_model hsub) ?_
  have h (x) (hx : x ∈ W) (y) (hy : y ∈ W) :
      (Q G₀ h₀.generic).Le (val G₀ x) (val G₀ y) ↔ (Q G hG.generic).Le (val G x) (val G y) := by
    unfold ForcingPoset.Le
    rw [← hLv, ← hLv]
    exact hK.transfer h₀.generic hG.generic (h₀.agree hG hg) (PureDelta0.pair_mem 0 1 2)
      [x, y, L] (by simp [hw hx, hw hy, hL])
  exact fun x hx y hy ↦ (ht x hx y hy).imp (h x hx y hy).mp (h y hy x hx).mp

end TopologyByExample.Forcing.NoNewReals.Closed
