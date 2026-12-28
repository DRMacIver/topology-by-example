/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Descent.Transfer
public import TopologyByExample.Forcing.CompactChains.Descent.Lower
public import TopologyByExample.Forcing.PointChains.CommonNames

/-!
# Common names for a single compact point order

At a successor stage the order can vary across generic extensions,
provided each choice is a coded compact point order or is trivial.
Using the two auxiliary models, a single ground set of names suffices
for the common names criterion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open TransitiveModel TreePoset PPointLimit NoNewReals RowHitting ProperIteration
open PointProduct.Single (common_of_cases represents Link)

variable {M N : CTM.{u}} {P : ForcingPoset M.carrier}

/-- A coded compact point order or the trivial order. -/
@[expose] def Eligible (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  Nonempty (Presentation Q) ∨ ∀ p ∈ Q.P, p = ∅

theorem Eligible.chainMasters {Q : ForcingPoset N.carrier} (h : Eligible N Q) :
    ChainMasters Q := h.elim (fun h ↦ (Classical.choice h).chainMasters)
      (fun h ↦ (trivial_stage h).1)

theorem Eligible.proper {Q : ForcingPoset N.carrier} (h : Eligible N Q) :
    IsPicIn N.carrier Q ∧ TotallyProper N.carrier Q :=
  h.elim (fun h ↦ (Classical.choice h).proper) (fun h ↦ (trivial_stage h).2)

/-- **Common names for the coded compact point order.** -/
theorem common {Q : ∀ G (hG : IsGeneric P G), ForcingPoset (M.extend P hG).carrier}
    (h1 : ∀ G (hG : IsGeneric P G), aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (hq : ∀ G (hG : IsGeneric P G), Eligible (M.extend P hG) (Q G hG)) :
    CommonNamesWith P Q (· ∈ ·) := by
  refine common_of_cases (fun _ R ↦ Nonempty (Presentation R)) h1 hq ?_
  intro C θ β K N J g G₀ p hn hK hN hJ hKN hKJ hNJ h₀ hK₀ hP₀ hu hp hpQ
  obtain ⟨U⟩ := hu
  have hsub : M.carrier ⊆ (M.extend P h₀.generic).carrier :=
    subset_genericExtension P h₀.generic.one_mem
  have hδ : Model.height (M.extend P h₀.generic).carrier (genericSubmodel P K G₀) ∈ N := by
    rw [lift_height hK h₀.generic h₀.first (h1 _ _)]
    exact Params.height_mem_model hN.model hKN
  obtain ⟨E, hE, he⟩ := represents hN hKN h₀.generic
  have hc := isCountableIn_of_subset (hN.model.trans (names_mem hN hKN)) hK.model.elem.1
    (fun _ h ↦ (mem_names.mp h).1) hK.model.elem.2.1
  obtain ⟨W, hW, hw, hpW, hqW, hmeet, r, hr, h⟩ := U.descend hK₀ hP₀ hE
    (HasInjectionIn.in_larger_model hc hsub) (hsub hN.model.elem.1) hδ (hsub hJ.model.elem.1)
    (HasInjectionIn.in_larger_model hJ.model.elem.2.1 hsub) hNJ hp ((he _ hp).symm ▸ hpQ)
  refine ⟨W, hW, hw, hpW, fun x hx ↦ he x (hw hx) ▸ hqW x hx, ?_,
    fun G hG hj hW' hd B hP hL ↦ ?_⟩
  · intro D hD hs hd
    obtain ⟨x, hx, h⟩ := hmeet D hD hs hd
    exact ⟨x, hx, he x (hw hx) ▸ h⟩
  · obtain ⟨D⟩ := hd
    have hF := Across.of_orders (B := B) U D hP hL (h1 G₀ h₀.generic)
      (h1 G hG.generic) h₀.first hG.first
    refine Presentation.lower hn hK hN hJ hKN hKJ hNJ hG.generic hG.first hG.second hj
      (h1 G hG.generic) D (B.mem_right hP) hW' hw hr (hF.descent ?_ h)
    intro x hx
    rw [he x hx]
    exact Link.of_name G₀ G hx

end TopologyByExample.Forcing.CompactPoints.Cells
