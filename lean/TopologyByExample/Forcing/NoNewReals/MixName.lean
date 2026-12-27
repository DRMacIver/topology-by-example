/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily
import TopologyByExample.Forcing.LaverHitting.Names
import TopologyByExample.Forcing.QSetIteration.Truth

/-!
# Names for elements with a bounded property

If every generic extension containing a condition has an element of the iterand with a bounded
property, there is one name which is forced to have the property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {q : ZFSet.{u}}

private theorem envOfList_property {R : ZFSet.{u} → Prop} {l : List ZFSet.{u}}
    (hl : ∀ x ∈ l, R x) (h0 : R ∅) (i : ℕ) : R (envOfList l i) := by
  unfold envOfList
  by_cases hi : i < l.length
  · simp only [List.getD, hi, getElem?_pos, Option.getD_some, hl _ (List.getElem_mem hi)]
  · simpa only [List.getD, List.getElem?_eq_none (Nat.le_of_not_lt hi), Option.getD_none] using h0

/-- **Mixing.** A name for an element of the iterand with a bounded property. -/
theorem exists_mix_name (Q : ForcedPosetData M P) {R : (ℕ → ZFSet.{u}) → Prop}
    (hR : PureDelta0 R) (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ M.carrier)
    (hln : ∀ x ∈ l, IsName P.P x) (hq : q ∈ P.P)
    (h : ∀ G (hG : IsGeneric P G), q ∈ G → ∃ y ∈ (Q.eval hG).P,
      R (envCons y (envOfList (l.map (val G))))) :
    ∃ σ ∈ Q.B, ForcesMem P q σ Q.qP ∧ ∀ G (_ : IsGeneric P G), q ∈ G →
      R (envCons (val G σ) (envOfList (l.map (val G)))) := by
  obtain ⟨φ, -, hφ⟩ := hR
  have hlM (i) : envOfList l i ∈ M.carrier := envOfList_property hl (empty_mem _) i
  have hlN (i) : IsName P.P (envOfList l i) := envOfList_property hln (isName_empty _) i
  have key {σ G} (hσ : σ ∈ M.carrier) (hσn : IsName P.P σ) (hG : IsGeneric P G) :
      R (envCons (val G σ) (envOfList (l.map (val G)))) ↔
        ∃ r ∈ G, Forces P φ r (envCons σ (envOfList l)) := by
    have h₁ (i) : envCons σ (envOfList l) i ∈ M.carrier := by
      cases i <;> [exact hσ; exact hlM _]
    have h₂ (i) : IsName P.P (envCons σ (envOfList l) i) := by
      cases i <;> [exact hσn; exact hlN _]
    rw [← truth_lemma hG φ h₁ h₂, hφ (genericExtension M.carrier P.P G)
      (M.extend P hG).model.trans (val G ∘ _) (fun i ↦ ⟨_, h₁ i, h₂ i, rfl⟩), ← val_comp_envOfList]
    refine iff_of_eq (congrArg R ?_)
    funext i
    cases i <;> rfl
  let Φ r σ := σ ∈ M.carrier ∧ ForcesMem P r σ Q.qP ∧ Forces P φ r (envCons σ (envOfList l))
  have hΦ : Definable2 M.carrier Φ := by
    have h₁ : Definable2 M.carrier fun r σ ↦ ForcesMem P r σ Q.qP :=
      ((definable3_forcesMem P).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec Q.Q_P_mem
    exact (h₁.and (definable_forces_cons M P φ hlM)).of_iff fun ρ hρ ↦
      ⟨fun h ↦ ⟨hρ 1, h⟩, fun h ↦ h.2⟩
  have hB {σ} (hσ : σ ∈ Q.B) := TransitiveModel.trans Q.B_mem hσ
  obtain ⟨A, μ, hA, hAa, hspec, hpred, hμ, hμn⟩ :=
    mixName_exists M P hq Q.B_mem Q.B_names hΦ fun r hr hrq ↦ by
      obtain ⟨G, hG, hrG⟩ := exists_generic M P hr
      obtain ⟨y, hy, hyR⟩ := h G hG (hG.upward hrG hq hrq)
      obtain ⟨σ, hσ, hσn, rfl⟩ := (M.extend P hG).model.trans (Q.eval hG).P_mem hy
      rw [Q.eval_P hG] at hy
      obtain ⟨a, ha, haf⟩ := (truth_mem hG hσ Q.Q_P_mem hσn Q.Q_P_name).mp hy
      obtain ⟨τ, hτ, he⟩ := Q.B_full a (hG.subset ha) σ hσ hσn haf
      have hv := (truth_eq hG (hB hτ) hσ (Q.B_names _ hτ) hσn).mpr ⟨a, ha, he⟩
      rw [← hv] at hyR hy
      obtain ⟨b, hb, hbf⟩ := (key (hB hτ) (Q.B_names _ hτ) hG).mp hyR
      obtain ⟨c, hc, hcf⟩ := (truth_mem hG (hB hτ) Q.Q_P_mem (Q.B_names _ hτ) Q.Q_P_name).mp hy
      obtain ⟨v, hv, hvr, hvb⟩ := hG.directed hrG hb
      obtain ⟨w, hw, hwv, hwc⟩ := hG.directed hv hc
      exact ⟨w, hG.subset hw, hwv.trans hvr, τ, hτ, hB hτ, ForcesMem.mono hcf hwc,
        Forces.mono hbf (hwv.trans hvb)⟩
  have hall {G} (hG : IsGeneric P G) (hqG : q ∈ G) : val G μ ∈ val G Q.qP ∧
      R (envCons (val G μ) (envOfList (l.map (val G)))) := by
    obtain ⟨a, haG, haA⟩ := LaverHitting.generic_meets hG hqG hA hAa.1 hpred
    obtain ⟨-, σ, hσ, ⟨-, hf, hf'⟩, he⟩ := hspec a haA
    rw [(truth_eq hG hμ (hB hσ) hμn (Q.B_names _ hσ)).mpr ⟨a, haG, he⟩]
    exact ⟨(truth_mem hG (hB hσ) Q.Q_P_mem (Q.B_names _ hσ) Q.Q_P_name).mpr ⟨a, haG, hf⟩,
      (key (hB hσ) (Q.B_names _ hσ) hG).mpr ⟨a, haG, hf'⟩⟩
  obtain ⟨σ, hσ, he⟩ := Q.B_full q hq μ hμ hμn
    ((forcesMem_iff_forall_generic M P hq hμ Q.Q_P_mem hμn Q.Q_P_name).mpr fun G hG hqG ↦
      (hall hG hqG).1)
  have hv {G} (hG : IsGeneric P G) (hqG : q ∈ G) : val G σ = val G μ :=
    (truth_eq hG (hB hσ) hμ (Q.B_names _ hσ) hμn).mpr ⟨q, hqG, he⟩
  refine ⟨σ, hσ, (forcesMem_iff_forall_generic M P hq (hB hσ) Q.Q_P_mem (Q.B_names _ hσ)
    Q.Q_P_name).mpr fun G hG hqG ↦ ?_, fun G hG hqG ↦ ?_⟩
  · rw [hv hG hqG]
    exact (hall hG hqG).1
  · rw [hv hG hqG]
    exact (hall hG hqG).2

end TopologyByExample.Forcing.NoNewReals
