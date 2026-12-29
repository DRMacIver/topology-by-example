/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.CommonNames
public import TopologyByExample.Forcing.PointChains.Lower

/-!
# Common names for the single-family order

Over a forcing adding no countable subsets of ground sets, one family
of names meets the dense sets for one chosen generic and has a lower
bound for every suitable generic. This applies to orders chosen by a
name, allowing a trivial stage when no family needs attention.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel TreePoset PPointLimit NoNewReals

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- **Common names with a trace condition.** It suffices to meet the condition
in one extension when taking the descent, before constructing common bounds. -/
theorem common_keeping {Q : ∀ G (hG : IsGeneric P G), ForcingPoset (M.extend P hG).carrier}
    {K T : ZFSet.{u}} {Y : ∀ G, IsGeneric P G → ZFSet.{u} → Prop}
    (h1 : ∀ G (hG : IsGeneric P G), aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (hq : ∀ G (hG : IsGeneric P G), Eligible (M.extend P hG) (Q G hG))
    (hskip : ∀ {C θ N g G₀ p}, g ∈ T → NoNew P → Base P C θ K → MeetsDense P K g →
      ∀ h₀ : Suits P K N g G₀, (∀ q ∈ (Q G₀ h₀.generic).P, q = ∅) →
        p ∈ names P K → val G₀ p ∈ (Q G₀ h₀.generic).P → Y G₀ h₀.generic {p})
    (hd : ∀ {C θ N g G p E σ b L}, g ∈ T → NoNew P → Base P C θ K → MeetsDense P K g →
      ∀ h : Suits P K N g G,
      let V := (M.extend P h.generic).carrier
      let U := genericSubmodel P K G
      let R := Q G h.generic
      ∀ A : Diagram R, Model V θ U → R.P ∈ U → R.le ∈ U → Represents V U (names P K) E →
        (∀ c ∈ names P K, apply E c = val G c) → N ∈ V → IsCountableIn V N → K ∈ N →
        Sample V A.points A.J U σ → IsInfiniteSubOmega b → L ∈ V → L ⊆ N →
        (∀ t ∈ L, Converges σ b t) → p ∈ names P K → val G p ∈ R.P →
        ∃ W ∈ V, W ⊆ names P K ∧ p ∈ W ∧ Y G h.generic W ∧ (∀ x ∈ W, val G x ∈ R.P) ∧
          (∀ D ∈ U, D ⊆ R.P → R.IsDense D → ∃ x ∈ W, val G x ∈ D) ∧
          ∃ r : ℕ → ZFSet.{u}, (∀ x, x ∈ W ↔ ∃ n, x = r n) ∧ Descent A N L (val G) r) :
    CommonNamesKeeping P Q (· ∈ ·) K T Y := by
  refine common_of_cases_keeping (R := (· ∈ ·)) (fun _ R ↦ Nonempty (Diagram R)) h1 hq hskip ?_
  intro C θ β N J g G₀ p ht hn hK hN hJ hKN _ hNJ hg h₀ hK₀ hP₀ hL₀ ha hp hpQ
  obtain ⟨A⟩ := ha
  obtain ⟨σ, hσ, hs⟩ := sample_ground hn hK hN hKN h₀.generic h₀.first h₀.second
    (h1 G₀ h₀.generic) A hP₀
  obtain ⟨b, hb, hdiag⟩ := exists_diagonal hN.model.elem.1 (hN.model.omega_mem hKN)
    hJ.model.elem.1 hJ.model.elem.2.1 hNJ
  have hsub : M.carrier ⊆ (M.extend P h₀.generic).carrier :=
    subset_genericExtension P h₀.generic.one_mem
  have hN₀ := hsub hN.model.elem.1
  obtain ⟨E, hE, he⟩ := represents hN hKN h₀.generic
  obtain ⟨W, hW, hw, hpW, hY, hqW, hmeet, r, hr, h⟩ :=
    hd ht hn hK hg h₀ A hK₀ hP₀ hL₀ hE he hN₀
      (HasInjectionIn.in_larger_model hN.model.elem.2.1 hsub) hKN hs hdiag.infinite
      (candidates_mem hN₀ (hsub (hN.model.trans hσ)) (hsub hb)) ZFSet.sep_subset
      (fun _ h ↦ (ZFSet.mem_sep.mp h).2) hp hpQ
  refine ⟨W, hW, hw, hpW, hY, hqW, hmeet, fun G hG hj hW' hD B hP hL' ↦ ?_⟩
  obtain ⟨D⟩ := hD
  have hP' := B.mem_right hP
  have hs' := B.sample A D hP hs
  obtain ⟨t, htN, ht, hc⟩ := diagonal_limit hn hK hN hJ hKN hNJ hG.generic hG.first
    hG.second hj (h1 G hG.generic) D hP' hσ hs' hdiag
  obtain ⟨y, hy, hyt⟩ := D.avoids hs' hdiag.infinite ht hc
  have h' := B.descent A D hP hL' (fun n ↦ hw ((hr _).mpr ⟨n, rfl⟩)) h
  exact common_bound hn hK hN hKN hG.generic hG.first hG.second (h1 G hG.generic) D
    hP' htN (ZFSet.mem_sep.mpr ⟨htN, hc⟩) ht hy hyt hW' hw hr h'

/-- **Common names with two auxiliary models.** -/
theorem common {Q : ∀ G (hG : IsGeneric P G), ForcingPoset (M.extend P hG).carrier}
    (h1 : ∀ G (hG : IsGeneric P G), aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (hq : ∀ G (hG : IsGeneric P G), Eligible (M.extend P hG) (Q G hG)) :
    CommonNamesWith P Q (· ∈ ·) := by
  refine common_of_every_trace fun K T ↦ common_keeping (K := K) (T := T)
    (Y := fun _ _ _ ↦ True) h1 hq (by intros; trivial) ?_
  intro C θ N g G p E σ b L _ _ _ _ h V U R A hK hP _ hE he hN hn ha hs hi hT hTN hc hp hpQ
  obtain ⟨W, hW, hw, hpW, h⟩ := A.descend hK hP hE he hN hn ha hs hi hT hTN hc hp hpQ
  exact ⟨W, hW, hw, hpW, trivial, h⟩

end TopologyByExample.Forcing.PointProduct.Single
