/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Coordinate
public import TopologyByExample.Forcing.TreePoset.Model
import all TopologyByExample.Forcing.ProperIteration.Coordinate
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# The isomorphism condition at some heights only

The isomorphism condition for one pair of submodels, and its restriction to submodels whose height
lies outside a given set `E` of countable ordinals and which contain a given parameter. The
coordinate theorem of the proper iteration needs the condition for the lifted pair only.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

/-- The conclusion of the isomorphism condition for a single isomorphism `h` with domain `K`. -/
def PicFor {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) (θ K h : ZFSet.{u}) :
    Prop :=
  powersetIn V Q.P ∈ heredCardLtIn V θ → Q.P ∈ K → Q.le ∈ K → apply h Q.P = Q.P →
    apply h Q.le = Q.le → ∀ p ∈ Q.P, p ∈ K → ∃ q, Q.Le q p ∧ IsNGenericIn V Q K q ∧ Moves Q K h q

/-- The isomorphism condition for the submodels which contain `x` and whose height is not in `E`,
and for the isomorphisms fixing `x`. -/
def IsPicOff (V : Set ZFSet.{u}) [TransitiveModel V] (E x : ZFSet.{u}) (Q : ForcingPoset V) :
    Prop :=
  ∀ θ K₁ K₂ h, IsoPair V θ K₁ K₂ h → x ∈ K₁ → apply h x = x →
    PPointLimit.Model.height V K₁ ∉ E → PicFor Q θ K₁ h

/-- The isomorphism condition implies its restriction. -/
theorem IsPicIn.off {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    (hQ : IsPicIn V Q) (E x : ZFSet.{u}) : IsPicOff V E x Q :=
  fun θ K₁ K₂ h H _ _ _ ↦ hQ θ K₁ K₂ h H

variable (M : CTM.{u}) (P : ForcingPoset M.carrier) (Q : ForcedPosetData M P)

/-- **The coordinate theorem.** Below a generic condition moving the generic filter, there is a
name for a generic condition of the iterand moving its generic filter. It suffices that the
iterand satisfies the isomorphism condition for the lifted isomorphisms. -/
theorem exists_coord_of_lift {q θ K₁ K₂ h τ₀ : ZFSet.{u}} (H : IsoPair M.carrier θ K₁ K₂ h)
    (ho : P.one = ∅)
    (hpow : powersetIn M.carrier (twoStepP M P Q) ∈ heredCardLtIn M.carrier θ)
    (hP : P.P ∈ K₁) (hL : P.le ∈ K₁) (hhP : apply h P.P = P.P) (hhL : apply h P.le = P.le)
    (h2 : twoStepP M P Q ∈ K₁) (h2L : twoStepLe M P Q ∈ K₁)
    (hh2 : apply h (twoStepP M P Q) = twoStepP M P Q)
    (hh2L : apply h (twoStepLe M P Q) = twoStepLe M P Q)
    (hpr : IsProperIn M.carrier P) (hg : IsNGenericIn M.carrier P K₁ q) (hm : Moves P K₁ h q)
    (hτ₀ : τ₀ ∈ Q.B)
    (hτ₀N : ∀ G, IsGeneric P G → q ∈ G → val G τ₀ ∈ genericSubmodel P K₁ G)
    (hqτ₀ : ForcesMem P q τ₀ Q.qP)
    (hQ : ∀ G (hG : IsGeneric P G), q ∈ G → ∀ g', IsoPair (M.extend P hG).carrier θ
      (genericSubmodel P K₁ G) (genericSubmodel P K₂ G) g' →
      (∀ σ ∈ K₁, IsName P.P σ → apply g' (val G σ) = val G (apply h σ)) →
      PicFor (Q.eval hG) θ (genericSubmodel P K₁ G) g') :
    ∃ τ ∈ Q.B, ForcesMem P q τ Q.qP ∧
      ForcesMem P q (opairName P.one τ τ₀) Q.qLe ∧
      IsNGenericIn M.carrier (twoStepPoset M P Q) K₁ (ZFSet.pair q τ) ∧
      ∀ G (hG : IsGeneric P G), q ∈ G → ∀ σ ∈ K₁, IsName P.P σ →
        val G σ ∈ (Q.eval hG).P → ∀ v, (Q.eval hG).Le v (val G τ) →
          (Q.eval hG).Le v (val G σ) → (Q.eval hG).Le v (val G (apply h σ)) := by
  have := M.model
  have hθM := H.mem
  have hqP := hg.1
  have hpowP := twoStep_powerset_P_mem_heredCardLtIn M P Q H.mem H.regular H.omega
    (H.left.2.2.1 hP) hpow
  obtain ⟨⟨A, hAK, hAn, hAi, hhA, hAm, hAv⟩, L, hLK, hLn, hhL', hLv⟩ :=
    iterand_names M P Q H ho h2 h2L hh2 hh2L
  obtain ⟨g, hgM, hgn, hgv⟩ := lift_name M P H hP hhP
  have hτ₀M : τ₀ ∈ M.carrier := trans Q.B_mem hτ₀
  have hAM := ((mem_heredCardLtIn H.mem H.regular.1).mp (H.left.2.2.1 hAK)).1
  obtain ⟨τ, hτ, hτF, hall⟩ := mix M P Q H.left.1 hτ₀M (Q.B_names _ hτ₀) hgM hgn hqP
    fun G hG hqG ↦ by
      let N := (M.extend P hG).carrier
      have : TransitiveModel N := (M.extend P hG).model
      have h1 : aleph1In N ∈ θ := by
        rw [proper_preserves_aleph1 M P hpr hG]; exact H.large
      obtain ⟨g', H', hg'⟩ := H.lift M P hpowP hP hL hhP hhL hg hm hG hqG h1
      have hAN : (Q.eval hG).P ∈ genericSubmodel P K₁ G :=
        (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨A, hAK, hAn, hAv G hG⟩
      have hLN : (Q.eval hG).le ∈ genericSubmodel P K₁ G :=
        (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨L, hLK, hLn, hLv G hG⟩
      have hpowQ := twoStep_powerset_Q_mem_heredCardLtIn M P Q H.mem H.regular H.omega hpow
        hAM hAn hAi hAm hG H'.regular (H'.left.2.2.1 hAN) (hAv G hG)
      have hτ₀P : val G τ₀ ∈ (Q.eval hG).P := by
        rw [Q.eval_P hG]
        exact (truth_mem hG hτ₀M Q.Q_P_mem (Q.B_names τ₀ hτ₀) Q.Q_P_name).mpr ⟨q, hqG, hqτ₀⟩
      obtain ⟨y, hy, hyg, hym⟩ := hQ G hG hqG g' H' hg' hpowQ hAN hLN
        (by rw [← hAv G hG, hg' A hAK hAn, hhA]) (by rw [← hLv G hG, hg' L hLK hLn, hhL'])
        _ hτ₀P (hτ₀N G hG hqG)
      refine ⟨y, hyg, hy, fun a b hab haP v _ hvy hva ↦ ?_⟩
      obtain ⟨σ, hσ, hσn, rfl, rfl⟩ := (hgv G hG _ _).mp hab
      rw [← hg' σ hσ hσn]
      exact hym _ ((mem_genericSubmodel_iff P hG.one_mem).mpr ⟨σ, hσ, hσn, rfl⟩) haP v hvy hva
  refine ⟨τ, hτ, hτF, ?_, ?_, fun G hG hqG σ hσ hσn hσP v hvτ hvσ ↦
    (hall G hG hqG).2.2 _ _ ((hgv G hG _ _).mpr ⟨σ, hσ, hσn, rfl, rfl⟩) hσP v hvτ.mem_left
      hvτ hvσ⟩
  · refine (forcesMem_iff_forall_generic M P hqP (opairName_mem P.one_mem (trans Q.B_mem hτ) hτ₀M)
      Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names τ hτ) (Q.B_names τ₀ hτ₀))
      Q.Q_le_name).mpr fun G hG hqG ↦ ?_
    rw [val_opairName hG.one_mem, ← Q.eval_le hG]
    exact (hall G hG hqG).2.1
  · exact twoStep_isNGeneric_of_forced M P Q H.mem H.regular H.omega hpow H.left hP hL
      (mem_twoStepP.mpr ⟨hqP, hτ, hτF⟩) hg fun G hG hqG ↦ (hall G hG hqG).1

end TopologyByExample.Forcing.ProperIteration
