/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Labels
import TopologyByExample.Forcing.ProperIteration.Coordinate
import TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.LaverHitting.Successor

/-!
# The successor coordinate with common labels

Adapted from the proof in `Forcing.ProperIteration.Coordinate`, written by Claude
under the direction of David R. MacIver. We only assume the isomorphism
condition for pairs fixing their common ground labels.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

variable (M : CTM.{u}) (P : ForcingPoset M.carrier) (Q : ForcedPosetData M P)
  {q : ZFSet.{u}}

/-- **The coordinate theorem.** Below a generic condition moving the generic filter, there is a
name for a generic condition of the iterand moving its generic filter. -/
theorem exists_coord_on {θ K₁ K₂ h τ₀ : ZFSet.{u}} (H : IsoPair M.carrier θ K₁ K₂ h)
    {A₀ : ZFSet.{u}} (data : LabelData A₀ K₁ K₂) (hfix : ∀ x ∈ K₁, x ∈ K₂ → apply h x = x)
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
    (hQ : ∀ G (hG : IsGeneric P G), q ∈ G → IsPicOn A₀ (Q.eval hG)) :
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
  obtain ⟨τ, hτ, hτF, hall⟩ := exists_mixed_good M P Q H.left.1 hτ₀M (Q.B_names _ hτ₀) hgM hgn hqP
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
      have hfl := lift_labels M P H data hfix ho hpowP hP hL hhP hhL hg hm hG hqG hg'
      obtain ⟨y, hy, hyg, hym⟩ := hQ G hG hqG θ _ _ g' H' hfl hpowQ hAN hLN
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
