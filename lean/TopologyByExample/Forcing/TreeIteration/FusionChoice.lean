/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Uniform names for lower bounds at an iteration stage

Given an internal set of names for potential conditions, choose one allowed name which
evaluates to a lower bound whenever the values admit a common extension. The assertion
that an element works is first-order in the extension, so it is possible to make this
choice before fixing a generic filter or a condition that forces compatibility.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

private theorem lowerBound_formula :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 0 ∈ ρ 1 ∧
      ((∃ v ∈ ρ 1, ∀ t ∈ ρ 3, ZFSet.pair v t ∈ ρ 2) →
        ∀ t ∈ ρ 3, ZFSet.pair (ρ 0) t ∈ ρ 2)) :=
  (PureDelta0.mem 0 1).and
    ((PureDelta0.bex 1 (PureDelta0.ball 4 (PureDelta0.pair_mem 1 0 4))).imp
      (PureDelta0.ball 3 (PureDelta0.pair_mem 1 0 3)))

/-- One allowed name for a condition below a given set of names, whenever possible.
The names in `A` may fail to evaluate to conditions in some extensions. -/
theorem ForcedPosetData.lowerBound_name (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (Q : ForcedPosetData M P) {A : ZFSet.{u}} (hAM : A ∈ M.carrier) (hAB : A ⊆ Q.B) :
    ∃ τ ∈ Q.B, ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      val G τ ∈ (Q.eval hG).P ∧
        ((∃ v ∈ (Q.eval hG).P, ∀ σ ∈ A, (Q.eval hG).Le v (val G σ)) →
          ∀ σ ∈ A, (Q.eval hG).Le (val G τ) (val G σ)) := by
  classical
  have hTrans := M.model.trans
  let Ω := ZFSet.prod A {P.one}
  have hΩM : Ω ∈ M.carrier :=
    TransitiveModel.prod_mem hAM (TransitiveModel.singleton_mem P.one_mem)
  have hΩN : IsName P.P Ω := isName_iff.mpr fun z hz => by
    obtain ⟨σ, hσ, p, hp, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain rfl := ZFSet.mem_singleton.mp hp
    exact ⟨σ, _, rfl, P.one_mem_P, Q.B_names σ (hAB hσ)⟩
  obtain ⟨φ, _, hφ⟩ := lowerBound_formula.{u}.exists_formula
  let ρ (σ : ZFSet.{u}) : ℕ → ZFSet.{u} := fun
    | 0 => σ
    | 1 => Q.qP
    | 2 => Q.qLe
    | _ => Ω
  have hρM (σ) (hσ : σ ∈ Q.B) (i) : ρ σ i ∈ M.carrier := by
    rcases i with _ | _ | _ | _ <;>
      [exact hTrans Q.B_mem hσ; exact Q.Q_P_mem; exact Q.Q_le_mem; exact hΩM]
  have hρN (σ) (hσ : σ ∈ Q.B) (i) : IsName P.P (ρ σ i) := by
    rcases i with _ | _ | _ | _ <;>
      [exact Q.B_names σ hσ; exact Q.Q_P_name; exact Q.Q_le_name; exact hΩN]
  have hReal (G) (hG : IsGeneric P G) (σ) (hσ : σ ∈ Q.B) :
      Realize (M.extend P hG).carrier φ (val G ∘ ρ σ) ↔
      val G σ ∈ (Q.eval hG).P ∧
        ((∃ v ∈ (Q.eval hG).P, ∀ η ∈ A, (Q.eval hG).Le v (val G η)) →
          ∀ η ∈ A, (Q.eval hG).Le (val G σ) (val G η)) := by
    have hval (v) : (∀ t ∈ val G Ω, ZFSet.pair v t ∈ (Q.eval hG).le) ↔
        ∀ η ∈ A, (Q.eval hG).Le v (val G η) := by
      refine ⟨fun h η hη => h _ (mem_val.mpr ⟨η, P.one,
        ZFSet.pair_mem_prod.mpr ⟨hη, ZFSet.mem_singleton.mpr rfl⟩, hG.one_mem, rfl⟩), ?_⟩
      intro h t ht
      obtain ⟨η, p, hp, _, rfl⟩ := mem_val.mp ht
      exact h η (ZFSet.pair_mem_prod.mp hp).1
    rw [hφ _ (M.extend P hG).model.trans (val G ∘ ρ σ) fun i =>
      ⟨ρ σ i, hρM σ hσ i, hρN σ hσ i, rfl⟩]
    simp only [Function.comp_apply, ρ, ← Q.eval_P hG, ← Q.eval_le hG, hval]
  let Φ (r σ : ZFSet.{u}) := Forces P φ r (ρ σ)
  have hDef : Definable2 M.carrier Φ := by
    have h := ((((definable_forces P φ).reindex
      (fun | 0 => 3 | 1 => 4 | 2 => 0 | 3 => 1 | _ => 2)).spec Q.Q_P_mem).spec
        Q.Q_le_mem).spec hΩM
    refine h.of_iff fun ζ _ => ?_
    change Forces P φ (ζ 0) _ ↔ Forces P φ (ζ 0) (ρ (ζ 1))
    exact iff_of_eq (congrArg (Forces P φ (ζ 0)) (by
      funext i
      rcases i with _ | _ | _ | _ <;> rfl))
  have hDense : ∀ r ∈ P.P, P.Le r P.one →
      ∃ s ∈ P.P, P.Le s r ∧ ∃ σ ∈ Q.B, Φ s σ := by
    intro r hr _
    obtain ⟨G, hG, hrG⟩ := exists_generic M P hr
    let R := Q.eval hG
    have hex : ∃ v ∈ R.P, ((∃ u ∈ R.P, ∀ η ∈ A, R.Le u (val G η)) →
        ∀ η ∈ A, R.Le v (val G η)) := by
      by_cases h : ∃ u ∈ R.P, ∀ η ∈ A, R.Le u (val G η)
      · obtain ⟨v, hv, hle⟩ := h
        exact ⟨v, hv, fun _ => hle⟩
      exact ⟨R.one, R.one_mem_P, fun he => (h he).elim⟩
    obtain ⟨v, hv, hle⟩ := hex
    obtain ⟨μ, hμM, hμN, hμv⟩ := (M.extend P hG).model.trans R.P_mem hv
    obtain ⟨t, htG, ht⟩ := (truth_mem hG hμM Q.Q_P_mem hμN Q.Q_P_name).mp
      (by rw [← Q.eval_P hG, hμv]; exact hv)
    obtain ⟨σ, hσ, heq⟩ := Q.B_full t (hG.subset htG) μ hμM hμN ht
    have hσv := ((truth_eq hG (hTrans Q.B_mem hσ) hμM (Q.B_names σ hσ) hμN).mpr
      ⟨t, htG, heq⟩).trans hμv
    obtain ⟨a, haG, ha⟩ := (truth_lemma hG φ (hρM σ hσ) (hρN σ hσ)).mp
      ((hReal G hG σ hσ).mpr (by rw [hσv]; exact ⟨hv, hle⟩))
    obtain ⟨s, hsG, hsr, hsa⟩ := hG.directed hrG haG
    exact ⟨s, hG.subset hsG, hsr, σ, hσ, ha.mono hsa⟩
  obtain ⟨D, μ, hDM, hD, hspec, hpred, hμM, hμN⟩ :=
    mixName_exists M P P.one_mem_P Q.B_mem Q.B_names hDef hDense
  have hmixed (G) (hG : IsGeneric P G) :
      val G μ ∈ (Q.eval hG).P ∧
        ((∃ v ∈ (Q.eval hG).P, ∀ η ∈ A, (Q.eval hG).Le v (val G η)) →
          ∀ η ∈ A, (Q.eval hG).Le (val G μ) (val G η)) := by
    let E := ZFSet.sep (fun w => ∃ a ∈ D, P.Le w a) P.P
    have hEM : E ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((Delta0Pred.bex_const hTrans hDM (P.delta0_le 1 0)).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) P.P_mem
    have hed : P.IsDenseBelow P.one E := fun u _ hu => by
      obtain ⟨a, ha, w, hw, hwu, hwa⟩ := hpred u hu
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, a, ha, hwa⟩, hwu⟩
    obtain ⟨w, hwG, hwE, _⟩ := hG.meets_denseBelow hG.one_mem hEM hed
    obtain ⟨_, a, ha, hwa⟩ := ZFSet.mem_sep.mp hwE
    have haG := hG.upward hwG (hD.1 ha) hwa
    obtain ⟨_, σ, hσ, hΦ, heq⟩ := hspec a ha
    rw [(truth_eq hG hμM (hTrans Q.B_mem hσ) hμN (Q.B_names σ hσ)).mpr ⟨a, haG, heq⟩]
    exact (hReal G hG σ hσ).mp
      ((truth_lemma hG φ (hρM σ hσ) (hρN σ hσ)).mpr ⟨a, haG, hΦ⟩)
  have hmem : ForcesMem P P.one μ Q.qP := by
    rw [forcesMem_iff_forall_generic M P P.one_mem_P hμM Q.Q_P_mem hμN Q.Q_P_name]
    intro G hG _
    rw [← Q.eval_P hG]
    exact (hmixed G hG).1
  obtain ⟨τ, hτ, heq⟩ := Q.B_full P.one P.one_mem_P μ hμM hμN hmem
  refine ⟨τ, hτ, fun G hG => ?_⟩
  rw [(truth_eq hG (hTrans Q.B_mem hτ) hμM (Q.B_names τ hτ) hμN).mpr
    ⟨P.one, hG.one_mem, heq⟩]
  exact hmixed G hG

end TopologyByExample.Forcing
