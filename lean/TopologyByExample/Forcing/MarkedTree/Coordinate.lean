/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Reflection
public import TopologyByExample.Forcing.ProperIteration.Coordinate
import all TopologyByExample.Forcing.ProperIteration.Coordinate
import TopologyByExample.Forcing.Iteration.Maximum

/-!
# A name for a paired master

Use the maximum principle, adjoining the bounded table condition to the
bounded formula for a master moving the generic filter.

The coordinate argument adapts the paired master theorem written by Claude
(Anthropic's AI model) under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree

open TransitiveModel

open PPointLimit ProperIteration RandomGuess

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {Q : ForcedPosetData M P}
  {θ K₁ K₂ h N q g T δ A : ZFSet.{u}}

/-- A generic set containing a master for a submodel containing the old first
uncountable ordinal preserves that ordinal. -/
theorem master_preserves (hm : Model M.carrier θ N)
    (hpow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ) (hP : Has N P)
    (h₁ : aleph1In M.carrier ∈ N) (hq : IsNGenericIn M.carrier P N q)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hqG : q ∈ G) :
    aleph1In (M.extend P hG).carrier = aleph1In M.carrier := by
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  rcases (isOrdinal_aleph1In (M := (M.extend P hG).carrier)).mem_trichotomous
    (isOrdinal_aleph1In (M := M.carrier)) with h | h | h
  · exact (ZFSet.mem_irrefl _ (aleph1In_subset_of_subset hsub h)).elim
  · exact h
  have hθ := isRegularCardinalIn_of_mem_heredCardLtIn M P hm.mem hm.regular hm.omega
    (hm.elem.2.2.1 hP.carrier) hG
  have hN := elemSubmodel_generic_extension M P hm.mem hm.regular hm.omega hpow hm.elem
    hP.carrier hP.order hq hG hqG
  have he := elemSubmodel_countable_subset (hsub hm.mem) hθ hm.omega hN.2.2
    (sub_extend' hm hP hG h₁) (isCountableIn_of_mem_aleph1In h)
  have hs : aleph1In M.carrier ⊆ N := fun _ hx ↦
    (mem_genericSubmodel_iff_mem hm hpow hP hq hG hqG h₁ hx).mp (he hx)
  exact (not_isCountableIn_aleph1In
    (isCountableIn_of_subset aleph1In_mem hm.elem.1 hs hm.elem.2.1)).elim

private theorem exists_mixed (Q : ForcedPosetData M P) (hn : N ∈ M.carrier) (ht : T ∈ M.carrier)
    (htn : IsName P.P T) (hgm : g ∈ M.carrier) (hgn : IsName P.P g)
    (hδ : δ ∈ M.carrier) (hA : A ∈ M.carrier) (hq : q ∈ P.P)
    (h : ∀ G (hg : IsGeneric P G), q ∈ G → ∃ y,
      Good (Q.eval hg) (genericSubmodel P N G) y (val G T) (val G g) ∧
      Keeps (Q.eval hg) (genericSubmodel P N G) δ A y) :
    ∃ S ∈ Q.B, ForcesMem P q S Q.qP ∧ ∀ G (hg : IsGeneric P G), q ∈ G →
      Good (Q.eval hg) (genericSubmodel P N G) (val G S) (val G T) (val G g) ∧
      Keeps (Q.eval hg) (genericSubmodel P N G) δ A (val G S) := by
  let ψ := fun ρ : ℕ → ZFSet.{u} ↦
    ProperIteration.Raw (ρ 1) (ρ 2) (ρ 3) (ρ 0) (ρ 4) (ρ 5) ∧
    KeepsRaw (ρ 1) (ρ 2) (ρ 3) (ρ 6) (ρ 7) (ρ 0)
  have hψ : PureDelta0 ψ :=
    (ProperIteration.raw_formula.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 0 | n => n)).and
      (keepsRaw_def 1 2 3 6 7 0)
  let ν : ℕ → ZFSet.{u}
    | 0 => Q.qP
    | 1 => Q.qLe
    | 2 => genericSubmodelName P N
    | 3 => T
    | 4 => g
    | 5 => check P.one δ
    | _ => check P.one A
  have hm (i) : ν i ∈ M.carrier := by
    rcases i with _ | _ | _ | _ | _ | _ | _
    exacts [Q.Q_P_mem, Q.Q_le_mem, genericSubmodelName_mem P hn, ht, hgm,
      check_mem P.one_mem hδ, check_mem P.one_mem hA]
  have he (i) : IsName P.P (ν i) := by
    rcases i with _ | _ | _ | _ | _ | _ | _
    exacts [Q.Q_P_name, Q.Q_le_name, isName_genericSubmodelName P N, htn, hgn,
      isName_check P.one_mem_P δ, isName_check P.one_mem_P A]
  have hi {G} (hg : IsGeneric P G) (y) :
      ψ (envCons y (val G ∘ ν)) ↔
      Good (Q.eval hg) (genericSubmodel P N G) y (val G T) (val G g) ∧
        Keeps (Q.eval hg) (genericSubmodel P N G) δ A y := by
    rw [← ProperIteration.raw_iff, keeps_iff]
    simp only [ψ, envCons, Function.comp_apply, ν, genericSubmodel, Q.eval_P,
      Q.eval_le, val_check hg.one_mem]
  obtain ⟨μ, hμ, hμn, hval⟩ := (P.uniform_name_iff hψ.toPureFormula hm he hq).mp
    fun G hg hqg ↦ by
      obtain ⟨y, hy⟩ := h G hg hqg
      exact ⟨y, (M.extend P hg).model.trans (Q.eval hg).P_mem hy.1.1.1, (hi hg _).mpr hy⟩
  have hmem : ForcesMem P q μ Q.qP :=
    (forcesMem_iff_forall_generic M P hq hμ Q.Q_P_mem hμn Q.Q_P_name).mpr fun G hg hqg ↦ by
      rw [← Q.eval_P hg]
      exact ((hi hg _).mp (hval G hg hqg)).1.1.1
  obtain ⟨S, hs, heq⟩ := Q.B_full q hq μ hμ hμn hmem
  have hfinal (G) (hg : IsGeneric P G) (hqg : q ∈ G) :
      Good (Q.eval hg) (genericSubmodel P N G) (val G S) (val G T) (val G g) ∧
        Keeps (Q.eval hg) (genericSubmodel P N G) δ A (val G S) := by
    rw [(truth_eq hg (trans Q.B_mem hs) hμ (Q.B_names _ hs) hμn).mpr ⟨q, hqg, heq⟩]
    exact (hi hg _).mp (hval G hg hqg)
  refine ⟨S, hs, ?_, hfinal⟩
  refine (forcesMem_iff_forall_generic M P hq (trans Q.B_mem hs) Q.Q_P_mem
    (Q.B_names _ hs) Q.Q_P_name).mpr fun G hg hqg ↦ ?_
  rw [← Q.eval_P hg]
  exact (hfinal G hg hqg).1.1.1

/-- At a pair of isomorphic submodels, require a master preserving the marked
ancestors of the first submodel's height. -/
def Stable {V : Set ZFSet.{u}} [TransitiveModel V] (T : ZFSet.{u}) (Q : ForcingPoset V) : Prop :=
  ∀ θ K₁ K₂ h δ, IsoPair V θ K₁ K₂ h → powersetIn V Q.P ∈ heredCardLtIn V θ →
    Q.P ∈ K₁ → Q.le ∈ K₁ → apply h Q.P = Q.P → apply h Q.le = Q.le →
    aleph1In V ∈ K₁ → K₁ ∩ aleph1In V = δ → T ∈ K₁ → Reflects K₁ δ (ancestors T δ) →
    ∀ p ∈ Q.P, p ∈ K₁ → ∃ q, Q.Le q p ∧ IsNGenericIn V Q K₁ q ∧
      Moves Q K₁ h q ∧ Keeps Q K₁ δ (ancestors T δ) q

/-- In each extension containing the given master one may choose the next
master. A single name makes these choices simultaneously. -/
theorem exists_coord (Q : ForcedPosetData M P) {τ₀ : ZFSet.{u}} (H : IsoPair M.carrier θ K₁ K₂ h)
    (ho : P.one = ∅)
    (hpow : powersetIn M.carrier (twoStepP M P Q) ∈ heredCardLtIn M.carrier θ)
    (hP : P.P ∈ K₁) (hL : P.le ∈ K₁) (hhP : apply h P.P = P.P) (hhL : apply h P.le = P.le)
    (h2 : twoStepP M P Q ∈ K₁) (h2L : twoStepLe M P Q ∈ K₁)
    (hh2 : apply h (twoStepP M P Q) = twoStepP M P Q)
    (hh2L : apply h (twoStepLe M P Q) = twoStepLe M P Q)
    (hg : IsNGenericIn M.carrier P K₁ q) (hm : Moves P K₁ h q)
    (h₁ : aleph1In M.carrier ∈ K₁) (hδ : δ ∈ aleph1In M.carrier)
    (hd : K₁ ∩ aleph1In M.carrier = δ) (hT : T ∈ K₁)
    (hkeep : Keeps P K₁ δ (ancestors T δ) q)
    (hτ₀ : τ₀ ∈ Q.B)
    (hτ₀N : ∀ G, IsGeneric P G → q ∈ G → val G τ₀ ∈ genericSubmodel P K₁ G)
    (hqτ₀ : ForcesMem P q τ₀ Q.qP)
    (hQ : ∀ G (hG : IsGeneric P G), aleph1In (M.extend _ hG).carrier = aleph1In M.carrier →
      Stable T (Q.eval hG)) :
    ∃ τ ∈ Q.B, ForcesMem P q τ Q.qP ∧
      ForcesMem P q (opairName P.one τ τ₀) Q.qLe ∧
      IsNGenericIn M.carrier (twoStepPoset M P Q) K₁ (ZFSet.pair q τ) ∧
      (∀ G (hG : IsGeneric P G), (Q.eval hG).P ∈ genericSubmodel P K₁ G) ∧
      (∀ G (hG : IsGeneric P G), q ∈ G →
        Keeps (Q.eval hG) (genericSubmodel P K₁ G) δ (ancestors T δ) (val G τ)) ∧
      ∀ G (hG : IsGeneric P G), q ∈ G → ∀ σ ∈ K₁, IsName P.P σ →
        val G σ ∈ (Q.eval hG).P → ∀ v, (Q.eval hG).Le v (val G τ) →
          (Q.eval hG).Le v (val G σ) → (Q.eval hG).Le v (val G (apply h σ)) := by
  have hqP := hg.1
  have hpowP := twoStep_powerset_P_mem_heredCardLtIn M P Q H.mem H.regular H.omega
    (H.left.2.2.1 hP) hpow
  obtain ⟨⟨B, hBK, hBn, hBi, hhB, hBm, hBv⟩, L, hLK, hLn, hhL', hLv⟩ :=
    iterand_names M P Q H ho h2 h2L hh2 hh2L
  obtain ⟨g, hgM, hgn, hgv⟩ := lift_name M P H hP hhP
  have hτ₀M : τ₀ ∈ M.carrier := trans Q.B_mem hτ₀
  have hK : Model M.carrier θ K₁ := ⟨H.mem, H.regular, H.large, H.left⟩
  have hP₀ : Has K₁ P := ⟨hP, hL⟩
  have hδM := trans aleph1In_mem hδ
  have hA := ancestors_mem (hK.trans hT) hδM
  have hoN : P.one ∈ K₁ := by
    rw [ho]
    exact elemSubmodel_empty_mem H.mem H.regular H.omega H.left.2.2 ⟨_, hP⟩
  obtain ⟨τ, hτ, hτF, hall⟩ := exists_mixed Q H.left.1 hτ₀M (Q.B_names _ hτ₀)
    hgM hgn hδM hA hqP fun G hG hqG ↦ by
      have hcard := master_preserves hK hpowP hP₀ h₁ hg hG hqG
      have h1 : aleph1In (M.extend P hG).carrier ∈ θ := hcard.symm ▸ H.large
      obtain ⟨g', H', hg'⟩ := H.lift M P hpowP hP hL hhP hhL hg hm hG hqG h1
      have hAN : (Q.eval hG).P ∈ genericSubmodel P K₁ G :=
        (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨B, hBK, hBn, hBv G hG⟩
      have hLN : (Q.eval hG).le ∈ genericSubmodel P K₁ G :=
        (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨L, hLK, hLn, hLv G hG⟩
      have hpowQ := twoStep_powerset_Q_mem_heredCardLtIn M P Q H.mem H.regular H.omega hpow
        (hK.trans hBK) hBn hBi hBm hG H'.regular (H'.left.2.2.1 hAN) (hBv G hG)
      have hτ₀P : val G τ₀ ∈ (Q.eval hG).P := by
        rw [Q.eval_P hG]
        exact (truth_mem hG hτ₀M Q.Q_P_mem (Q.B_names τ₀ hτ₀) Q.Q_P_name).mpr ⟨q, hqG, hqτ₀⟩
      have hheight : genericSubmodel P K₁ G ∩ aleph1In (M.extend P hG).carrier = δ := by
        rw [hcard, ← hd]
        ext z
        rw [ZFSet.mem_inter, ZFSet.mem_inter]
        exact and_congr_left fun hz ↦ mem_genericSubmodel_iff_mem hK hpowP hP₀ hg hG hqG h₁ hz
      obtain ⟨y, hy, hyg, hym, hyk⟩ := hQ G hG hcard _ _ _ _ _ H' hpowQ hAN hLN
        (by rw [← hBv G hG, hg' B hBK hBn, hhB]) (by rw [← hLv G hG, hg' L hLK hLn, hhL'])
        (hcard.symm ▸ sub_extend' hK hP₀ hG h₁) hheight (sub_extend' hK hP₀ hG hT)
        (hkeep.reflects hK hpowP hP₀ hoN h₁ hδ hA hG hqG) _ hτ₀P (hτ₀N G hG hqG)
      refine ⟨y, ⟨hyg, hy, fun a b hab haP v _ hvy hva ↦ ?_⟩, hyk⟩
      obtain ⟨σ, hσ, hσn, rfl, rfl⟩ := (hgv G hG _ _).mp hab
      rw [← hg' σ hσ hσn]
      exact hym _ ((mem_genericSubmodel_iff P hG.one_mem).mpr ⟨σ, hσ, hσn, rfl⟩) haP v hvy hva
  refine ⟨τ, hτ, hτF, ?_, ?_, fun G hG ↦
    (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨B, hBK, hBn, hBv G hG⟩,
    fun G hG hqG ↦ (hall G hG hqG).2, fun G hG hqG σ hσ hσn hσP v hvτ hvσ ↦
      (hall G hG hqG).1.2.2 _ _ ((hgv G hG _ _).mpr ⟨σ, hσ, hσn, rfl, rfl⟩)
      hσP v hvτ.mem_left hvτ hvσ⟩
  · refine (forcesMem_iff_forall_generic M P hqP (opairName_mem P.one_mem (trans Q.B_mem hτ) hτ₀M)
      Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names τ hτ) (Q.B_names τ₀ hτ₀))
      Q.Q_le_name).mpr fun G hG hqG ↦ ?_
    rw [val_opairName hG.one_mem, ← Q.eval_le hG]
    exact (hall G hG hqG).1.2.1
  · exact twoStep_isNGeneric_of_forced M P Q H.mem H.regular H.omega hpow H.left hP hL
      (mem_twoStepP.mpr ⟨hqP, hτ, hτF⟩) hg fun G hG hqG ↦ (hall G hG hqG).1.1

end TopologyByExample.Forcing.MarkedTree
