/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Ground

/-!
# Reducing the common names criterion to nontrivial stages

The names of the carrier and order supply the correspondence on
them. The set of names constructed on the first side belongs to
the ground model. It suffices to carry out this construction and
obtain a bound when both orders have the specified form.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel TreePoset PPointLimit NoNewReals

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- Prove the criterion on the selected orders, allowing trivial stages. -/
theorem common_of_cases {Q : ∀ G (hG : IsGeneric P G), ForcingPoset (M.extend P hG).carrier}
    (Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop)
    (h1 : ∀ G (hG : IsGeneric P G), aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (hq : ∀ G (hG : IsGeneric P G), Φ (M.extend P hG) (Q G hG) ∨ ∀ p ∈ (Q G hG).P, p = ∅)
    (hw : ∀ {C θ β K N J g G₀ p}, NoNew P → Base P C θ K → Base P C β N → Base P C β J →
      K ∈ N → K ∈ J → N ∈ J → ∀ h₀ : Suits P K N g G₀,
      Model (M.extend P h₀.generic).carrier θ (genericSubmodel P K G₀) →
      (Q G₀ h₀.generic).P ∈ genericSubmodel P K G₀ → Φ (M.extend P h₀.generic) (Q G₀ h₀.generic) →
      p ∈ names P K → val G₀ p ∈ (Q G₀ h₀.generic).P →
      ∃ W ∈ (M.extend P h₀.generic).carrier, W ⊆ names P K ∧ p ∈ W ∧
        (∀ x ∈ W, val G₀ x ∈ (Q G₀ h₀.generic).P) ∧
        (∀ D ∈ genericSubmodel P K G₀, D ⊆ (Q G₀ h₀.generic).P →
          (Q G₀ h₀.generic).IsDense D → ∃ x ∈ W, val G₀ x ∈ D) ∧
        ∀ G (hG : Suits P K N g G), GenFor P J G → W ∈ M.carrier →
          Φ (M.extend P hG.generic) (Q G hG.generic) → Bridge P C θ K G₀ G →
          Link P K G₀ G (Q G₀ h₀.generic).P (Q G hG.generic).P →
          Link P K G₀ G (Q G₀ h₀.generic).le (Q G hG.generic).le →
          ∃ q ∈ (Q G hG.generic).P, ∀ x ∈ W, (Q G hG.generic).Le q (val G x)) :
    CommonNamesWith P Q (· ∈ ·) := by
  intro C L θ β K N J g G₀ p _ hn hC hCv hL hLv hK hN hJ hKN hKJ hNJ _ hg h₀ _ hp hpQ
  have hKn : C ∈ names P K := mem_names.mpr ⟨hK.name_mem, hC⟩
  have hK₀ := lift_model hK h₀.generic h₀.first (h1 G₀ h₀.generic)
  have hB (G) (hG : Suits P K N g G) : Bridge P C θ K G₀ G :=
    ⟨hK, h₀.generic, hG.generic, hK₀, lift_model hK hG.generic hG.first (h1 G hG.generic),
      h₀.agree hG hg⟩
  have hP (G) (hG : Suits P K N g G) :
      Link P K G₀ G (Q G₀ h₀.generic).P (Q G hG.generic).P := by
    rw [← hCv, ← hCv]
    exact Link.of_name _ _ hKn
  have hmem (G) (hG : Suits P K N g G) {c} (hc : c ∈ names P K) :
      val G₀ c ∈ (Q G₀ h₀.generic).P → val G c ∈ (Q G hG.generic).P :=
    ((hB G hG).mem_iff (Link.of_name _ _ hc) (hP G hG)).mp
  rcases hq G₀ h₀.generic with ha | ht
  swap
  · refine ⟨{p}, singleton_mem (hK.model.trans (mem_names.mp hp).1),
      fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hp, ZFSet.mem_singleton.mpr rfl,
      fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hpQ, fun D _ _ hd ↦ ?_, fun G hG _ ↦ ?_⟩
    · obtain ⟨q, hq, hl⟩ := hd _ hpQ
      exact ⟨p, ZFSet.mem_singleton.mpr rfl, (ht q hl.mem_left).trans (ht _ hpQ).symm ▸ hq⟩
    · have hv := hmem G hG hp hpQ
      refine ⟨_, hv, fun x hx ↦ ?_⟩
      obtain rfl := ZFSet.mem_singleton.mp hx
      exact .refl hv
  obtain ⟨W, hW, hw, hpW, hqW, hmeet, hl⟩ := hw hn hK hN hJ hKN hKJ hNJ h₀ hK₀
    ((hB G₀ h₀).mem_left (hP G₀ h₀)) ha hp hpQ
  have hW' := old_subset hn h₀.generic hK.model.elem.1 hK.model.elem.2.1 hW
    fun _ hx ↦ (mem_names.mp (hw hx)).1
  refine ⟨W, hW', hw, hpW, hqW, hmeet, fun G hG hj ↦ ?_⟩
  rcases hq G hG.generic with hD | ht
  swap
  · have hq := hmem G hG hp hpQ
    refine ⟨_, hq, fun x hx ↦ ?_⟩
    rw [(ht _ (hmem G hG (hw hx) (hqW x hx))).trans (ht _ hq).symm]
    exact .refl hq
  have hL' : Link P K G₀ G (Q G₀ h₀.generic).le (Q G hG.generic).le := by
    rw [← hLv, ← hLv]
    exact Link.of_name _ _ hL
  exact hl G hG hj hW' hD (hB G hG) (hP G hG) hL'

end TopologyByExample.Forcing.PointProduct.Single
